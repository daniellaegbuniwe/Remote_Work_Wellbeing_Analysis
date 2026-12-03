USE remote_work_db;

-- Data Import and Validation
-- Confirm total employee records
SELECT COUNT(*) AS total_records FROM employee_data;
-- Preview the dataset
SELECT * FROM employee_data
LIMIT 5;
-- Check unique employee IDs
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT Employee_ID) AS unique_ids
FROM employee_data;
-- Understand work arrangements distribution
SELECT
    Work_Location,
    COUNT(*) AS employee_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM employee_data), 1) AS percentage
FROM employee_data
GROUP BY Work_Location
ORDER BY employee_count DESC;

-- Research queries/questions
-- Mental Health Analysis
-- 1. How are work arrangements associated with reported mental health conditions?
SELECT
    Work_Location,
    Mental_Health_Condition,
    COUNT(*) AS employee_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY Work_Location), 1) AS percentage
FROM employee_data
GROUP BY Work_Location, Mental_Health_Condition
ORDER BY Work_Location, employee_count DESC;

-- Well-Being Analysis
-- 2 . How do stress, social isolation and work-life balance differ across work arrangements?
-- Stress levels by work arrangement
SELECT
    Work_Location,
    Stress_Level,
    COUNT(*) AS employee_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY Work_Location), 1) AS percentage
FROM employee_data
GROUP BY Work_Location, Stress_Level
ORDER BY Work_Location, Stress_Level;
-- Work-life balance ratings by work arrangement
SELECT
    Work_Location,
    Work_Life_Balance_Rating,
    COUNT(*) AS employee_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY Work_Location), 1) AS percentage
FROM employee_data
GROUP BY Work_Location, Work_Life_Balance_Rating
ORDER BY Work_Location, Work_Life_Balance_Rating;
-- Social isolation ratings by work arrangement
SELECT
    Work_Location,
    Social_Isolation_Rating,
    COUNT(*) AS employee_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY Work_Location), 1) AS percentage
FROM employee_data
GROUP BY Work_Location, Social_Isolation_Rating
ORDER BY Work_Location, Social_Isolation_Rating;
 
-- Productivity Analysis
-- 3. How does productivity change relate to employee well-being and mental health support?
-- Comparing productivity with work arrangement
SELECT
    Work_Location,
    Productivity_Change,
    COUNT(*) AS employee_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY Work_Location), 1) AS percentage
FROM employee_data
GROUP BY Work_Location, Productivity_Change
ORDER BY Work_Location, Productivity_Change;
-- Comparing productivity with stress
SELECT
    Stress_Level,
    Productivity_Change,
    COUNT(*) AS employee_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY Stress_Level), 1) AS percentage
FROM employee_data
GROUP BY Stress_Level, Productivity_Change
ORDER BY Stress_Level, Productivity_Change;
-- Investigating access to mental health resources by productivity
SELECT
    Access_to_Mental_Health_Resources,
    Productivity_Change,
    COUNT(*) AS employee_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY Access_to_Mental_Health_Resources), 1) AS percentage
FROM employee_data
GROUP BY Access_to_Mental_Health_Resources, Productivity_Change
ORDER BY Access_to_Mental_Health_Resources, Productivity_Change;

-- Recommendations objective
-- 4. What role might mental health resources and company support play in employee well-being?
-- Productivity patterns by company support rating
SELECT
    Company_Support_for_Remote_Work,
    Productivity_Change,
    COUNT(*) AS employee_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY Company_Support_for_Remote_Work), 1) AS percentage
FROM employee_data
GROUP BY Company_Support_for_Remote_Work, Productivity_Change
ORDER BY Company_Support_for_Remote_Work, Productivity_Change;
-- Stress levels by access to mental health resources
SELECT
    Access_to_Mental_Health_Resources,
    Stress_Level,
    COUNT(*) AS employee_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY Access_to_Mental_Health_Resources), 1) AS percentage
FROM employee_data
GROUP BY Access_to_Mental_Health_Resources, Stress_Level
ORDER BY Access_to_Mental_Health_Resources, Stress_Level;
-- Work-life balance by company support rating
SELECT
    Company_Support_for_Remote_Work,
    Work_Life_Balance_Rating,
    COUNT(*) AS employee_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY Company_Support_for_Remote_Work), 1) AS percentage
FROM employee_data
GROUP BY Company_Support_for_Remote_Work, Work_Life_Balance_Rating
ORDER BY Company_Support_for_Remote_Work, Work_Life_Balance_Rating;