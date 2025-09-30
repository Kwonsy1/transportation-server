-- MySQL Schema for Transportation Database
-- Note: Database should be created manually before running the application
-- CREATE DATABASE IF NOT EXISTS transportation_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Drop existing table if exists
DROP TABLE IF EXISTS subway_stations;

-- Create subway_stations table
CREATE TABLE subway_stations (
    id BIGINT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    line_number VARCHAR(50),
    station_code VARCHAR(20),
    latitude DOUBLE,
    longitude DOUBLE,
    address VARCHAR(255),
    external_id VARCHAR(50),
    subway_station_id VARCHAR(50),
    region VARCHAR(50),
    city VARCHAR(50),
    full_name VARCHAR(200),
    aliases TEXT,
    data_source VARCHAR(50),
    has_coordinates BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    INDEX idx_name (name),
    INDEX idx_line_number (line_number),
    INDEX idx_station_code (station_code),
    INDEX idx_external_id (external_id),
    INDEX idx_coordinates (latitude, longitude),
    INDEX idx_subway_station_id (subway_station_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Add spatial index for location-based queries
-- Note: For better performance with location queries, consider using POINT data type
-- ALTER TABLE subway_stations ADD location POINT;
-- CREATE SPATIAL INDEX idx_location ON subway_stations(location);