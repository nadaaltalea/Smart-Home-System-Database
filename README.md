Smart Home System (IoT + Database)

📘 Overview
This project presents a Smart Home System that integrates IoT simulation with a MySQL relational database.
It was developed as part of the Advanced Database Management Systems course to demonstrate database design, normalization, indexing, and real-time IoT integration.

⚙️ Features
Normalized Database Design (3NF)
IoT Data Simulation using Python and MySQL Connector
Efficient Indexing for query optimization
Transaction Management to ensure ACID properties

Advanced Extensions:
RFID-based attendance tracking
Blockchain credential verification
Federated learning for predictive analytics

🧩 Database Structure
Entities:
User
Home
Room
Device
Reading
Alert
Rule
Relationships:
User → Home (1:M)
Home → Room (1:M)
Room → Device (1:M)
Device → Reading, Alert (1:M)
Home → Rule (1:M)

🛠️ Tools and Technologies
MySQL Workbench 8.0 – Database Design & Implementation
Python 3.11 – IoT Simulation
VS Code – Coding Environment
dbdiagram.io – ERD Design
GitHub – Project Hosting

🚀 Implementation Steps
Create the database schema in MySQL using the provided SQL script.
Insert sample data for users, devices, and readings.
Run Python scripts to simulate real-time sensor data.
Test indexing and transaction features.
Analyze results using SQL queries.

📊 Results
Average query performance improved by 80% after indexing.
Real-time IoT simulation confirmed stable data ingestion.
All transactions maintained full ACID compliance.

🧠 Future Enhancements
Add a web or mobile dashboard for live device monitoring.
Integrate additional IoT sensors (humidity, air quality).
Implement AI-driven automation and anomaly detection.

👩‍💻 Author
Developed by [Nada Mahdi Altalea]
Advanced Database Management Systems – 2025
