#!/bin/bash
# Define your Docker container name
CONTAINER_NAME="devops-postgres"

# Create the output directory on your host if it doesn't exist
mkdir -p output

echo "Ensuring database exists..."
docker exec -i $CONTAINER_NAME psql -U postgres -tc "SELECT 1 FROM pg_database WHERE datname = 'devops_db'" | grep -q 1 || \
docker exec -i $CONTAINER_NAME psql -U postgres -c "CREATE DATABASE devops_db;"

echo "Applying schema to devops_db..."
docker exec -i $CONTAINER_NAME psql -U postgres -d devops_db < V1__init_schema.sql

echo "Inserting seed data..."
docker exec -i $CONTAINER_NAME psql -U postgres -d devops_db < seed_users.sql

echo "Running validation query..."
docker exec -i $CONTAINER_NAME psql -U postgres -d devops_db -c "SELECT * FROM users;" > output/query_result.txt

echo "Build complete! Check output/query_result.txt for results."