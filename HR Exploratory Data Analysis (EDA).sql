-- QUESTIONS 

-- 1. What is the gender breakdown of employees in the company?
SELECT gender,
	COUNT(*) AS count
FROM hr
WHERE age >= 18 
GROUP BY gender;

-- 2. What is the race/ethnicity breakdown of employees in the company?
SELECT race,
	COUNT(*) AS count
FROM hr
WHERE age >= 18
GROUP BY race
ORDER BY count DESC;

-- 3. What is the age distribution of employees in the company?
SELECT
	MIN(age) AS youngest,
    MAX(age) AS oldest
FROM hr
WHERE age >= 18;

SELECT FLOOR(age/10)*10 AS age_group, 
	COUNT(*) AS count
FROM hr
WHERE age >= 18
GROUP BY age_group;

SELECT
	CASE
		WHEN age >= 18 AND age <= 24 THEN '18-24'
		WHEN age >= 25 AND age <= 34 THEN '25-35'
		WHEN age >= 35 AND age <= 44 THEN '36-46'
		WHEN age >= 45 AND age <= 54 THEN '45-54'
		WHEN age >= 55 AND age <= 64 THEN '55-64'
		ELSE '65+'
   END AS age_group,
   COUNT(*) AS count
FROM hr
WHERE age >= 18
GROUP BY age_group
ORDER BY age_group;

SELECT
	CASE
		WHEN age >= 18 AND age <= 24 THEN '18-24'
		WHEN age >= 25 AND age <= 34 THEN '25-35'
		WHEN age >= 35 AND age <= 44 THEN '36-46'
		WHEN age >= 45 AND age <= 54 THEN '45-54'
		WHEN age >= 55 AND age <= 64 THEN '55-64'
		ELSE '65+'
   END AS age_group, gender,
   COUNT(*) AS count
FROM hr
WHERE age >= 18
GROUP BY age_group, gender
ORDER BY age_group, gender;

-- 4. How many employees work at headquarters versus remote locations?
SELECT location,
	COUNT(*) AS count
FROM hr
WHERE age >= 18
GROUP BY location;

-- 5. What is the average length of employment for employees who have been terminated?
SELECT 
    ROUND(AVG(DATEDIFF(termdate, hire_date)) / 365, 0) AS avg_length_of_employment
FROM hr
WHERE termdate IS NOT NULL AND termdate <= CURDATE() AND age >= 18;

-- 6. How does the gender distribution vary across departments?
SELECT 
	department, 
    gender,
    COUNT(*) AS count
FROM hr
WHERE age >= 18
GROUP BY department, gender
ORDER BY department, gender;

-- 7. What is the distribution of job titles across the company?
SELECT 
	jobtitle,
    COUNT(*) AS count
FROM hr
WHERE age >= 18
GROUP BY jobtitle
ORDER BY jobtitle DESC;

-- 8. Which department has the highest turnover rate?
SELECT department,
	total_count,
    terminated_count,
    terminated_count/total_count AS termination_rate
FROM (
	SELECT department, COUNT(*) AS total_count,
		SUM(CASE WHEN termdate <= CURDATE() AND termdate IS NOT NULL THEN 1 ELSE 0 END) AS terminated_count
	FROM hr
	WHERE age >= 18
	GROUP BY department	
    ) AS subquery
ORDER BY termination_rate DESC;

-- 9. What is the distribution of employees across locations by city and state?
SELECT 
	location_city,
    location_state,
    COUNT(*) AS count
FROM hr
WHERE age >= 18
GROUP BY location_city, location_state
ORDER BY count DESC;

-- 10. How has the company's employee count changed over time based on hire and term dates?
SELECT 
	YEAR(hire_date) AS year,
    COUNT(*) AS hires
FROM hr
WHERE age >= 18
GROUP BY YEAR(hire_date)
ORDER BY year;

SELECT 
	YEAR(hire_date) AS year,
    COUNT(*) AS hires,
    SUM(CASE WHEN termdate IS NOT NULL AND termdate <= CURDATE() THEN 1 ELSE 0 END) AS terminations,
    COUNT(*) - SUM(CASE WHEN termdate IS NOT NULL AND termdate <= CURDATE() THEN 1 ELSE 0 END) AS net_change,
    ROUND(((COUNT(*) - SUM(CASE WHEN termdate IS NOT NULL AND termdate <= CURDATE() THEN 1 ELSE 0 END)) 
		 / COUNT(*) * 100), 2) AS net_change_percent
FROM hr
WHERE age >= 18
GROUP BY YEAR(hire_date)
ORDER BY year ASC;
    
-- 11. What is the tenure distribution for each department?
SELECT
	department,
	ROUND(AVG(DATEDIFF(CURDATE(), termdate)/365),0) AS avg_tenure
FROM hr
WHERE termdate <= CURDATE() AND termdate IS NOT NULL AND age >= 18
GROUP BY department;
