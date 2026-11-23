/*
PROJECT: IT Service Desk & Incident Management Analysis

MODULE 1: DATA EXPLORATION

OBJECTIVE:
To understand the incident dataset,
check the total number of records,
identify columns and inspect data quality.

DATABASE: Incident_Analysis
TABLE: incidents
*/

--1. Select the database
USE Incident_Analysis;

--2. Understand table structure
Describe incidents;

--3. Count total record
SELECT COUNT(*) AS Total_Incidents
FROM Incidents;

--4. Identify unique values by application and assigned_team
select distinct Application
from incidents;

select distinct assigned_team
from incidents;

--5. Analyising missing values
SELECT
    COUNT(*) AS Total_Records,
    SUM(Incident_ID IS NULL) AS Missing_Incident_ID,
    SUM(Open_Date IS NULL) AS Missing_Open_Date,
    SUM(Close_Date IS NULL) AS Missing_Close_Date,
    SUM(Application IS NULL) AS Missing_Application,
    SUM(Category IS NULL) AS Missing_Category,
    SUM(Priority IS NULL) AS Missing_Priority,
    SUM(Status IS NULL) AS Missing_Status,
    SUM(Assigned_Team IS NULL) AS Missing_Team,
    SUM(Assigned_Agent IS NULL) AS Missing_Agent,
    SUM(Resolution_Hours IS NULL) AS Missing_Resolution,
    SUM(SLA_Hours IS NULL) AS Missing_SLA,
    SUM(Customer_Satisfaction IS NULL) AS Missing_Satisfaction
FROM Incidents;

--6. Analyising incident status
SELECT
    Status,
    COUNT(*) AS Total_Incidents
FROM Incidents
GROUP BY Status
ORDER BY Total_Incidents DESC;
