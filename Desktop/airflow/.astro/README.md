# Weather ETL Pipeline using Apache Airflow

## Project Overview
This project is an ETL pipeline built using Apache Airflow. It extracts current weather data from the Open-Meteo API, transforms it and loads it into PostgreSQL.

## Technologies Used
- Python
- Apache Airflow
- Open-Meteo API
- PostgreSQL
- pgAdmin
- Astro CLI
- Git and GitHub

## ETL Workflow

### 1. Extract
- Connects to Open-Meteo API using HttpHook.
- Fetches current weather data.
- Extracts temperature, wind speed, wind direction and weather code.

### 2. Transform
- Processes the extracted JSON response.
- Selects required weather fields.
- Prepares structured data for loading.

### 3. Load
- Uses PostgresHook.
- Creates the `weather_data` table if it does not exist.
- Inserts transformed weather records into PostgreSQL.

## Current Progress
- [x] Airflow environment setup
- [x] DAG creation
- [x] API connection
- [x] Extract task working
- [x] Transform task working
- [ ] PostgreSQL connectivity from Airflow
- [ ] Successful data loading
- [ ] End-to-end pipeline verification

## Current Issue
The Extract and Transform tasks are successful. The Load task is currently failing because Airflow cannot connect to PostgreSQL running on the Windows host. This issue is pending resolution.