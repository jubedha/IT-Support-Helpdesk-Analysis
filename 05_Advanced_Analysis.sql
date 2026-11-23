--1. Monthly incident trends
SELECT
    YEAR(STR_TO_DATE(Open_Date, '%d-%m-%Y')) AS Incident_Year,
    MONTH(STR_TO_DATE(Open_Date, '%d-%m-%Y')) AS Incident_Month,
    COUNT(*) AS Total_Incidents
FROM Incidents
GROUP BY
    Incident_Year,
    Incident_Month
ORDER BY
    Incident_Year,
    Incident_Month;
    
--2. Daily incident trends
SELECT
    DATE(STR_TO_DATE(Open_Date, '%d-%m-%Y %H:%i')) AS Incident_Date,
    COUNT(*) AS Total_Incidents
FROM Incidents
GROUP BY
    DATE(STR_TO_DATE(Open_Date, '%d-%m-%Y %H:%i'))
ORDER BY
    Incident_Date;
    
--3. Classify team performance
SELECT
    Assigned_Team,
    AVG(Resolution_Hours) AS Avg_Resolution,
    CASE
        WHEN AVG(Resolution_Hours) < 4
        THEN 'Fast'
        WHEN AVG(Resolution_Hours) <= 8
        THEN 'Moderate'
        ELSE 'Slow'
    END AS Performance
FROM Incidents
WHERE Resolution_Hours IS NOT NULL
GROUP BY Assigned_Team;

--4. Rank teams
SELECT
    Assigned_Team,
    AVG(Resolution_Hours) AS Avg_Resolution,
    RANK() OVER (
        ORDER BY AVG(Resolution_Hours)
    ) AS Team_Rank
FROM Incidents
WHERE Resolution_Hours IS NOT NULL
GROUP BY Assigned_Team;

--5. Rank agents
SELECT
    Assigned_Agent,
    COUNT(*) AS Total_Resolved,
    DENSE_RANK() OVER (
        ORDER BY COUNT(*) DESC
    ) AS Agent_Rank
FROM Incidents
WHERE Status IN ('Resolved', 'Closed')
AND Assigned_Agent IS NOT NULL
GROUP BY Assigned_Agent;

--6. Top five applications
SELECT
    Application,
    COUNT(*) AS Total_Incidents
FROM Incidents
GROUP BY Application
ORDER BY Total_Incidents DESC
LIMIT 5;

--7. Identify recurring incident patterns
SELECT
    Application,
    Category,
    COUNT(*) AS Incident_Count
FROM Incidents
GROUP BY Application, Category
HAVING COUNT(*) > 1
ORDER BY Incident_Count DESC;

--8. Compare teams with overall average
SELECT
    Assigned_Team,
    AVG(Resolution_Hours) AS Team_Average,
    (
        SELECT AVG(Resolution_Hours)
        FROM Incidents
    ) AS Overall_Average
FROM Incidents
WHERE Resolution_Hours IS NOT NULL
GROUP BY Assigned_Team;

