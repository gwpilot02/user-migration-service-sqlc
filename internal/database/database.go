package database

import (
	"database/sql"
	"fmt"
	"log"
	"sync"
	"time"
	"user-migration-service/internal/config"

	_ "github.com/go-sql-driver/mysql"
)

type Database struct {
	DB   *sql.DB
	Name string
}

type Manager struct {
	databases map[string]*Database
	mu        sync.RWMutex
}

// NewManager creates a new database manager for multiple databases
func NewManager(configs map[string]config.DatabaseConfig) (*Manager, error) {
	manager := &Manager{
		databases: make(map[string]*Database),
	}

	for name, dbConfig := range configs {
		db, err := NewDatabase(dbConfig)
		if err != nil {
			return nil, fmt.Errorf("failed to create database %s: %v", name, err)
		}
		manager.databases[name] = db
	}

	return manager, nil
}

// GetDatabase returns a database connection by name
func (m *Manager) GetDatabase(name string) (*Database, error) {
	m.mu.RLock()
	defer m.mu.RUnlock()

	db, exists := m.databases[name]
	if !exists {
		return nil, fmt.Errorf("database %s not found", name)
	}
	return db, nil
}

// GetPrimary returns the primary database connection
func (m *Manager) GetPrimary() (*Database, error) {
	return m.GetDatabase("primary")
}

// ListDatabases returns all available database names
func (m *Manager) ListDatabases() []string {
	m.mu.RLock()
	defer m.mu.RUnlock()

	names := make([]string, 0, len(m.databases))
	for name := range m.databases {
		names = append(names, name)
	}
	return names
}

// CloseAll closes all database connections
func (m *Manager) CloseAll() error {
	m.mu.Lock()
	defer m.mu.Unlock()

	var lastErr error
	for name, db := range m.databases {
		if err := db.Close(); err != nil {
			log.Printf("Error closing database %s: %v", name, err)
			lastErr = err
		}
	}
	return lastErr
}

// NewDatabase creates a new database connection with optimized pool settings
func NewDatabase(dbConfig config.DatabaseConfig) (*Database, error) {
	dsn := fmt.Sprintf("%s:%s@tcp(%s:%d)/%s?parseTime=true&loc=Asia%%2FBangkok",
		dbConfig.User,
		dbConfig.Password,
		dbConfig.Host,
		dbConfig.Port,
		dbConfig.Database,
	)

	db, err := sql.Open("mysql", dsn)
	if err != nil {
		return nil, fmt.Errorf("error opening database: %v", err)
	}

	// Configure connection pool
	db.SetMaxOpenConns(25)                 // Maximum number of open connections
	db.SetMaxIdleConns(25)                 // Maximum number of idle connections
	db.SetConnMaxLifetime(5 * time.Minute) // Maximum connection lifetime
	db.SetConnMaxIdleTime(1 * time.Minute) // Maximum idle time

	// Test the connection
	if err := db.Ping(); err != nil {
		return nil, fmt.Errorf("error pinging database: %v", err)
	}

	log.Printf("Database connection '%s' established successfully", dbConfig.Name)

	return &Database{
		DB:   db,
		Name: dbConfig.Name,
	}, nil
}

// Connected checks if database connection is alive
func (db *Database) Connected() bool {
	if db.DB == nil {
		return false
	}

	err := db.DB.Ping()
	return err == nil
}

// Close closes the database connection
func (db *Database) Close() error {
	if db.DB != nil {
		return db.DB.Close()
	}
	return nil
}

// GetStats returns database connection pool statistics
func (db *Database) GetStats() sql.DBStats {
	return db.DB.Stats()
}
