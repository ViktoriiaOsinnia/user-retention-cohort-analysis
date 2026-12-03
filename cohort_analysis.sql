-- Extract user registration dates and email click-through dates for cohort retention analysis
SELECT
    a.id AS account_id,
    s.date AS account_created_date,
    DATE_ADD(s.date, INTERVAL ev.visit_date DAY) AS visit_date
FROM `data-analytics-mate.DA.account` a
JOIN `data-analytics-mate.DA.account_session` acs
    ON a.id = acs.account_id
JOIN `data-analytics-mate.DA.session` s
    ON acs.ga_session_id = s.ga_session_id
LEFT JOIN `data-analytics-mate.DA.email_visit` ev
    ON a.id = ev.id_account
ORDER BY account_created_date;
