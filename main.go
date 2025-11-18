package main

import (
	"context"
	"fmt"
	"log"
	"user-migration-service/internal/config"
	"user-migration-service/internal/database"
	"user-migration-service/internal/sqlcdb"
)

func main() {
	ctx := context.Background()

	// Load configuration from .env file
	cfg := config.Load()

	// Create database manager with multiple connections
	dbManager, err := database.NewManager(cfg.Databases)
	if err != nil {
		log.Fatal("Failed to create database manager:", err)
	}
	defer dbManager.CloseAll()

	// Get primary database
	primaryDB, err := dbManager.GetPrimary()
	if err != nil {
		log.Fatal("Failed to get primary database:", err)
	}

	// Check primary connection
	if !primaryDB.Connected() {
		log.Fatal("Primary database connection failed")
	}

	// Print available databases
	fmt.Printf("Available databases: %v\n", dbManager.ListDatabases())

	// Print connection pool stats for primary database
	stats := primaryDB.GetStats()
	fmt.Printf("Primary DB Pool Stats - Open: %d, InUse: %d, Idle: %d\n",
		stats.OpenConnections, stats.InUse, stats.Idle)

	// Example: Using primary database
	fmt.Println("\n=== Using Primary Database ===")
	q := sqlcdb.New(primaryDB.DB)

	user, err := q.GetUserByID(ctx, 1)
	if err != nil {
		log.Fatal("Error GetUserByID:", err)
	}

	fmt.Printf("User from Primary DB: %+v\n", user.Name.String)

	userListWithSchool, err := q.GetUserWithSchool(ctx, 2)
	if err != nil {
		log.Fatal("Error GetUserWithSchool:", err)
	}

	for _, u := range userListWithSchool {
		fmt.Printf("UserWithSchool: %+v, SchoolName: %+v\n", u.Name.String, u.SchoolName.String)
	}

	// Example: Try to use secondary database if available
	if secondaryDB, err := dbManager.GetDatabase("secondary"); err == nil {
		fmt.Println("\n=== Using Secondary Database ===")
		fmt.Printf("Secondary DB connected: %v\n", secondaryDB.Connected())

		// You can create another SQLC instance for secondary DB
		// qSecondary := sqlcdb.New(secondaryDB.DB)
		// ... use qSecondary for secondary database operations
	} else {
		fmt.Println("\n=== Secondary Database Not Configured ===")
		fmt.Println("To use secondary database, uncomment DB_SECONDARY_* variables in .env")
	}

	// Show all database connection stats
	fmt.Println("\n=== All Database Stats ===")
	for _, dbName := range dbManager.ListDatabases() {
		if db, err := dbManager.GetDatabase(dbName); err == nil {
			stats := db.GetStats()
			fmt.Printf("%s DB - Open: %d, InUse: %d, Idle: %d\n",
				dbName, stats.OpenConnections, stats.InUse, stats.Idle)
		}
	}

}
