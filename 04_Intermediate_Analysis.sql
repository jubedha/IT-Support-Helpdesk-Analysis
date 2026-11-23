-- Objective: To answer more specific business questions.

--1. Identify unresolved incidents
SELECT *
FROM Incidents
WHERE Status IN ('Open', 'In Progress');

--2.Find high-priority incidents
SELECT *
FROM Incidents
WHERE Priority = 'Critical' 
AND Status = "Open";

--3. Analyze incidents by date
SELECT *
FROM Incidents
WHERE Open_Date BETWEEN '01-01-2026' AND '31-12-2026';

--4. Team-wise average resolution time
SELECT
    Assigned_Team,
    AVG(Resolution_Hours) AS Avg_Resolution_Hours
FROM Incidents
GROUP BY Assigned_Team
ORDER BY Avg_Resolution_Hours;

--5. Agent-wise resolved incidents
SELECT
    Assigned_Agent,
    COUNT(*) AS Resolved_Incidents
FROM Incidents
WHERE Status IN ('Resolved', 'Closed')
GROUP BY Assigned_Agent
ORDER BY Resolved_Incidents DESC;

--6.Application-wise resolution time
SELECT
    Application,
    AVG(Resolution_Hours) AS Avg_Resolution_Hours,
    MAX(Resolution_Hours) AS Max_Resolution_Hours
FROM Incidents
GROUP BY Application;

--7.Identify SLA breaches
SELECT
    Incident_ID,
    Resolution_Hours,
    SLA_Hours,
    CASE
        WHEN Resolution_Hours > SLA_Hours
        THEN 'SLA Breached'
        ELSE 'Within SLA'
    END AS SLA_Status
FROM Incidents
WHERE Resolution_Hours IS NOT NULL
AND SLA_Hours IS NOT NULL;

--8.Calculate SLA compliance percentage
SELECT
    COUNT(*) AS Total_Valid_Incidents,
    SUM(
        CASE
            WHEN Resolution_Hours <= SLA_Hours
            THEN 1
            ELSE 0
        END
    ) AS SLA_Met,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN Resolution_Hours <= SLA_Hours
                THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS SLA_Compliance_Percentage
FROM Incidents
WHERE Resolution_Hours IS NOT NULL
AND SLA_Hours IS NOT NULL;