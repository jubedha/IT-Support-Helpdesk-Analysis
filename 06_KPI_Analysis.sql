
-- 1. TOTAL INCIDENTS
-- Objective: Count all incidents in the dataset.

SELECT
    COUNT(*) AS Total_Incidents
FROM Incidents;


-- 2. RESOLVED INCIDENTS
-- Objective: Count incidents with Resolved or Closed status.

SELECT
    COUNT(*) AS Resolved_Incidents
FROM Incidents
WHERE Status IN ('Resolved', 'Closed');


-- 3. OPEN INCIDENTS
-- Objective: Count incidents that are not Resolved or Closed.

SELECT
    COUNT(*) AS Open_Incidents
FROM Incidents
WHERE Status NOT IN ('Resolved', 'Closed');


-- 4. RESOLUTION RATE
-- Objective: Calculate the percentage of resolved and closed incidents.

SELECT
    COUNT(CASE
        WHEN Status IN ('Resolved', 'Closed') THEN 1
    END) AS Resolved_Incidents,
    COUNT(*) AS Total_Incidents,
    ROUND(
        COUNT(CASE
            WHEN Status IN ('Resolved', 'Closed') THEN 1
        END) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS Resolution_Rate_Percentage
FROM Incidents;


-- 5. AVERAGE RESOLUTION TIME
-- Objective: Calculate average resolution time in hours
-- for completed incidents.

SELECT
    ROUND(AVG(Resolution_Hours), 2)
        AS Average_Resolution_Hours
FROM Incidents
WHERE Status IN ('Resolved', 'Closed')
AND Resolution_Hours IS NOT NULL
AND Resolution_Hours >= 0;


-- 6. SLA COMPLIANCE
-- Objective: Calculate the percentage of eligible completed
-- incidents resolved within their SLA target.

SELECT
    COUNT(*) AS Total_Eligible_Incidents,
    SUM(CASE
        WHEN Resolution_Hours <= SLA_Hours THEN 1
        ELSE 0
    END) AS SLA_Compliant_Incidents,
    SUM(CASE
        WHEN Resolution_Hours > SLA_Hours THEN 1
        ELSE 0
    END) AS SLA_Breached_Incidents,
    ROUND(
        SUM(CASE
            WHEN Resolution_Hours <= SLA_Hours THEN 1
            ELSE 0
        END) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS SLA_Compliance_Percentage
FROM Incidents
WHERE Status IN ('Resolved', 'Closed')
AND Resolution_Hours IS NOT NULL
AND SLA_Hours IS NOT NULL
AND SLA_Hours > 0;


-- 7. CUSTOMER SATISFACTION
-- Objective: Calculate the average customer satisfaction score.

SELECT
    ROUND(AVG(Customer_Satisfaction), 2)
        AS Average_Customer_Satisfaction
FROM Incidents
WHERE Customer_Satisfaction IS NOT NULL;


-- 8. SLA BREACH COUNT
-- Objective: Count completed incidents that exceeded
-- their SLA resolution time.

SELECT
    COUNT(*) AS SLA_Breach_Count
FROM Incidents
WHERE Status IN ('Resolved', 'Closed')
AND Resolution_Hours IS NOT NULL
AND SLA_Hours IS NOT NULL
AND SLA_Hours > 0
AND Resolution_Hours > SLA_Hours;



