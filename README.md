This program was the test of an API

 Requirement:
 1. Node>=14
 2. PostgreSQL

 How to run:
 1. cp .env.example .env and edit
 2. npm install
 3. Create DB and run SQL schema: psql -f schema.sql -d librarydb
 4. Load sample data: psql -f sample_data.sql -d librarydb
 5. npm run dev
 
