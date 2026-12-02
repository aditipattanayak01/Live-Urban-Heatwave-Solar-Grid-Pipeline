-- ========================================================================================
-- PROJECT: Live Urban Heatwave Stress & Solar Grid-Load Forecasting Pipeline
-- FILE: 01_live_heatwave_solar_schema.sql
-- AUTHOR: Aditi Pattanayak
-- ========================================================================================

CREATE DATABASE IF NOT EXISTS energy_weather_db;
USE energy_weather_db;

DROP TABLE IF EXISTS live_urban_heatwave_solar_logs;

CREATE TABLE live_urban_heatwave_solar_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    recorded_timestamp DATETIME NOT NULL,
    city VARCHAR(50) NOT NULL,
    temperature_c DECIMAL(5, 2) NOT NULL,
    feels_like_temp_c DECIMAL(5, 2) NOT NULL,
    relative_humidity_pct DECIMAL(5, 2) NOT NULL,
    precipitation_mm DECIMAL(5, 2) NOT NULL,
    cloud_cover_pct DECIMAL(5, 2) NOT NULL,
    wind_speed_kmh DECIMAL(5, 2) NOT NULL,
    solar_radiation_wm2 DECIMAL(7, 2) NOT NULL,
    rooftop_solar_kw_output DECIMAL(6, 2) NOT NULL,
    cooling_degree_hours DECIMAL(5, 2) NOT NULL,
    grid_stress_index DECIMAL(5, 1) NOT NULL,
    grid_load_status VARCHAR(60) NOT NULL,
    recommended_utility_action VARCHAR(100) NOT NULL
);

CREATE INDEX idx_weather_ts ON live_urban_heatwave_solar_logs(recorded_timestamp);
CREATE INDEX idx_grid_stress ON live_urban_heatwave_solar_logs(grid_stress_index);
CREATE INDEX idx_solar_rad ON live_urban_heatwave_solar_logs(solar_radiation_wm2);
