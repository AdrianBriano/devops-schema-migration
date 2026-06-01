#!/bin/bash
# Apply schema
psql -U postgres -f V1__init_schema.sql
# Insert seed data
psql -U postgres -d devops_db -f seed_users.sql
# Run validation query and store result
psql -U postgres -d devops_db -c "SELECT * FROM users;" > output/query_result.txt
