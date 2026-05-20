USE healthcare;

-- 1. Total Patients
SELECT COUNT(*) AS total_patients FROM healthcare_dataset;

-- 2. Average Billing
SELECT ROUND(AVG(`Billing Amount`), 2) AS avg_billing FROM healthcare_dataset;

-- 3. Medical Condition wise Average Billing
SELECT `Medical Condition`, ROUND(AVG(`Billing Amount`), 2) AS avg_billing
FROM healthcare_dataset
GROUP BY `Medical Condition`
ORDER BY avg_billing DESC;

-- 4. Insurance Provider wise Patient Count
SELECT `Insurance Provider`, COUNT(*) AS total
FROM healthcare_dataset
GROUP BY `Insurance Provider`
ORDER BY total DESC;

-- 5. Admission Type wise Average Length of Stay
SELECT `Admission Type`, ROUND(AVG(`Length of Stay`), 2) AS avg_days
FROM healthcare_dataset
GROUP BY `Admission Type`
ORDER BY avg_days DESC;

-- 6. Top 5 Medical Conditions
SELECT `Medical Condition`, COUNT(*) AS total
FROM healthcare_dataset
GROUP BY `Medical Condition`
ORDER BY total DESC
LIMIT 5;

-- 7. Gender wise Average Billing
SELECT Gender, ROUND(AVG(`Billing Amount`), 2) AS avg_billing
FROM healthcare_dataset
GROUP BY Gender;

-- 8. Hospital wise Total Revenue Top 10
SELECT `Hospital`, ROUND(SUM(`Billing Amount`), 2) AS total_revenue
FROM healthcare_dataset
GROUP BY `Hospital`
ORDER BY total_revenue DESC
LIMIT 10;

-- 9. Test Result wise Patient Count
SELECT `Test Results`, COUNT(*) AS total
FROM healthcare_dataset
GROUP BY `Test Results`;

-- 10. Name Cleaning
SET SQL_SAFE_UPDATES = 0;
UPDATE healthcare_dataset
SET Name = CONCAT(
    UPPER(LEFT(Name, 1)),
    LOWER(SUBSTRING(Name, 2, LOCATE(' ', Name) - 2)),
    ' ',
    UPPER(SUBSTRING(Name, LOCATE(' ', Name) + 1, 1)),
    LOWER(SUBSTRING(Name, LOCATE(' ', Name) + 2))
);
SET SQL_SAFE_UPDATES = 1;