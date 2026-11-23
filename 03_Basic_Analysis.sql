-- Objective: Start answering real business questions.

--1. Total incidents
SELECT COUNT(*) AS Total_Incidents
FROM Incidents;

--2. Incident status distribution
SELECT
    Status,
    COUNT(*) AS Total_Incidents
FROM Incidents
GROUP BY Status;

--3. Priority distribution
SELECT
    Priority,
    COUNT(*) AS Total_Incidents
FROM Incidents
GROUP BY Priority
ORDER BY Total_Incidents DESC;

--4. Application-wise incident volume.
SELECT
    Application,
    COUNT(*) AS Total_Incidents
FROM Incidents
GROUP BY Application
ORDER BY Total_Incidents DESC;

--5. Category-wise incident analysis
SELECT
    Category,
    COUNT(*) AS Total_Incidents
FROM Incidents
GROUP BY Category
ORDER BY Total_Incidents DESC;

--6. Team-wise incident analysis
SELECT
    Assigned_Team,
    COUNT(*) AS Total_Incidents
FROM Incidents
GROUP BY Assigned_Team
ORDER BY Total_Incidents DESC;

--7. Agent-wise incident analysis
SELECT
    Assigned_Agent,
    COUNT(*) AS Total_Incidents
FROM Incidents
GROUP BY Assigned_Agent
ORDER BY Total_Incidents DESC;

--8. Average resolution time
SELECT
    AVG(Resolution_Hours) AS Average_Resolution_Hours
FROM Incidents;
