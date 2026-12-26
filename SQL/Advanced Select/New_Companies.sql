-- Option 1
SELECT
    c.company_code,
    c.founder,
    COALESCE(lm.total_lm, 0) AS lead_managers,
    COALESCE(sm.total_sm, 0) AS senior_managers,
    COALESCE(ma.total_ma, 0) AS managers,
    COALESCE(em.total_em, 0) AS employees
FROM Company AS c
LEFT JOIN (
    SELECT
        company_code,
        COUNT(DISTINCT lead_manager_code) AS total_lm
    FROM Lead_Manager
    GROUP BY company_code
) AS lm
    ON lm.company_code = c.company_code
LEFT JOIN (
    SELECT
        company_code,
        COUNT(DISTINCT senior_manager_code) AS total_sm
    FROM Senior_Manager
    GROUP BY company_code
) AS sm
    ON sm.company_code = c.company_code
LEFT JOIN (
    SELECT
        company_code,
        COUNT(DISTINCT manager_code) AS total_ma
    FROM Manager
    GROUP BY company_code
) AS ma
    ON ma.company_code = c.company_code
LEFT JOIN (
    SELECT
        company_code,
        COUNT(DISTINCT employee_code) AS total_em
    FROM Employee
    GROUP BY company_code
) AS em
    ON em.company_code = c.company_code
ORDER BY c.company_code ASC;

---- Option 2

SELECT
    c.company_code,
    c.founder,
    COUNT(DISTINCT lm.lead_manager_code),
    COUNT(DISTINCT sm.senior_manager_code),
    COUNT(DISTINCT ma.manager_code),
    COUNT(DISTINCT em.employee_code)
FROM Company AS c
JOIN Lead_Manager AS lm ON lm.company_code = c.company_code
JOIN Senior_Manager AS sm ON sm.company_code = c.company_code
JOIN Manager AS ma ON ma.company_code = c.company_code
JOIN Employee AS em ON em.company_code = c.company_code
GROUP BY c.company_code, c.founder
ORDER BY c.company_code ASC;
