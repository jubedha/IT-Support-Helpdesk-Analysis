-- Objective: Ensure the data is accurate and consistent.
--1. Identify duplicate incidents
SELECT
    Incident_ID,
    COUNT(*) AS Duplicate_Count
FROM Incidents
GROUP BY Incident_ID
HAVING COUNT(*) > 1;

--2. Check duplicate records
SELECT
    Incident_ID,
    COUNT(*) AS Record_Count
FROM Incidents
GROUP BY Incident_ID
HAVING COUNT(*) > 1
ORDER BY Record_Count DESC;

--3. Investigate missing values
SELECT *
FROM Incidents
WHERE Close_Date IS NULL;

--4. Check invalid dates
SELECT *
FROM Incidents
WHERE Close_Date < Open_Date;

--5. Check invalid resolution hours
SELECT *
FROM Incidents
WHERE Resolution_Hours < 0;

--6. Identify inconsistent application names
SELECT DISTINCT Application
FROM Incidents
ORDER BY Application;

--7. Validate SLA and resolution values
SELECT *
FROM Incidents
WHERE SLA_Hours <= 0;

SELECT *
FROM Incidents
WHERE Resolution_Hours < 0;

--8. Verify total and unique incident records
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Incident_ID) AS Unique_Incidents
FROM Incidents;