Airlines Operations Data Management System
 Project Overview:

This project focuses on designing and implementing a structured data management system for airline flight operations using a real-world dataset
The goal of the project is not analysis, but to demonstrate Data Management practices including:

-Data Profiling

-Data Cleaning Decisions

-Data Mapping

-Database Normalization

-Entity Relationship Design (ERD)
-SQL Table Creation

-Data Population using relational keys

-Data Quality Validation

--------------------------------------------------------
Dataset

The dataset contains airline flight records including:

-Airline name

-Flight number

-Source & destination cities

-Departure & arrival times

-Number of stops

-Flight duration

-Ticket class

-Days left before flight

-Ticket price

The raw data was stored in a single CSV file and then transformed into a structured relational database

-----------------------------------------------------------
Data Management Process
1️) Data Profiling

Initial inspection of the dataset to identify:

Missing values

Invalid values (e.g., flight number = 0)

Text fields needing standardization

Redundant data

2️) Data Mapping

Mapping each column in the raw dataset to the appropriate database table and field before writing any SQL code.

3️)Entity Relationship Design (ERD)

The database was designed using normalization principles to reduce redundancy and ensure data integrity.

📎 See: diagrams/ERD.png

4️) Database Normalization

The single CSV file was decomposed into six relational tables:

Airlines

Cities

Routes

Flights

Ticket_Class

Pricing

5️)SQL Implementation

Tables were created using SQL and populated from the raw dataset using joins and foreign keys.

6️) Data Quality Checks

Validation queries were executed to ensure:

No orphan records

Proper relational integrity

Correct table population

Tools Used:

Excel (Data Profiling & Mapping)

Draw.io (ERD Design)

SQLite (Database Implementation)

SQL

---------------------------------------------------------
Outcome:

The project successfully transformed unstructured airline data into a clean, normalized, and reliable relational database ready for analytics

This demonstrates practical knowledge of Data Management, Database Design, and Data Governance principles