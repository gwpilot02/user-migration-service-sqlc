package config

import (
	"log"
	"os"
	"strconv"

	"github.com/joho/godotenv"
)

type Config struct {
	Databases map[string]DatabaseConfig
	Server    ServerConfig
}

type DatabaseConfig struct {
	Host     string
	Port     int
	User     string
	Password string
	Database string
	Name     string // Database instance name for identification
}

type ServerConfig struct {
	Port string
	Host string
}

// Load loads configuration from .env file and environment variables
func Load() *Config {
	// Try to load .env file (optional)
	if err := godotenv.Load(); err != nil {
		log.Println("No .env file found, using environment variables")
	}

	databases := make(map[string]DatabaseConfig)

	// Primary database (main)
	mainPort, err := strconv.Atoi(getEnv("DB_PRIMARY_PORT", "3306"))
	if err != nil {
		log.Fatal("Invalid DB_PRIMARY_PORT value:", err)
	}

	databases["primary"] = DatabaseConfig{
		Name:     "primary",
		Host:     getEnv("DB_PRIMARY_HOST", "localhost"),
		Port:     mainPort,
		User:     getEnv("DB_PRIMARY_USER", "root"),
		Password: getEnv("DB_PRIMARY_PASSWORD", ""),
		Database: getEnv("DB_PRIMARY_DATABASE", "test"),
	}

	// Secondary database (if configured)
	if getEnv("DB_SECONDARY_HOST", "") != "" {
		secondaryPort, err := strconv.Atoi(getEnv("DB_SECONDARY_PORT", "3306"))
		if err != nil {
			log.Fatal("Invalid DB_SECONDARY_PORT value:", err)
		}

		databases["secondary"] = DatabaseConfig{
			Name:     "secondary",
			Host:     getEnv("DB_SECONDARY_HOST", ""),
			Port:     secondaryPort,
			User:     getEnv("DB_SECONDARY_USER", "root"),
			Password: getEnv("DB_SECONDARY_PASSWORD", ""),
			Database: getEnv("DB_SECONDARY_DATABASE", "test"),
		}
	}

	// Analytics database (if configured)
	if getEnv("DB_ANALYTICS_HOST", "") != "" {
		analyticsPort, err := strconv.Atoi(getEnv("DB_ANALYTICS_PORT", "3306"))
		if err != nil {
			log.Fatal("Invalid DB_ANALYTICS_PORT value:", err)
		}

		databases["analytics"] = DatabaseConfig{
			Name:     "analytics",
			Host:     getEnv("DB_ANALYTICS_HOST", ""),
			Port:     analyticsPort,
			User:     getEnv("DB_ANALYTICS_USER", "root"),
			Password: getEnv("DB_ANALYTICS_PASSWORD", ""),
			Database: getEnv("DB_ANALYTICS_DATABASE", "test"),
		}
	}

	return &Config{
		Databases: databases,
		Server: ServerConfig{
			Port: getEnv("SERVER_PORT", "8080"),
			Host: getEnv("SERVER_HOST", "localhost"),
		},
	}
}

// getEnv gets environment variable with default value
func getEnv(key, defaultValue string) string {
	if value := os.Getenv(key); value != "" {
		return value
	}
	return defaultValue
}
