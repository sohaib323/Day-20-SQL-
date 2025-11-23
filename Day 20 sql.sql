Day 20 (26/11) : Window Functions - Aggregate Window Functions
### Daily Challenge:

**Question:** Create a trend analysis showing for each service and week:
week number, patients_admitted, running total of patients admitted (cumulative),
3-week moving average of patient satisfaction (current week and 2 prior weeks),
and the difference between current week admissions and the service average. Filter for weeks 10-20 only.


SELECT
    service,
    week,
    SUM(patients_admitted) OVER (PARTITION BY service ORDER BY week) AS service_wise_cumulative,

    AVG(patient_satisfaction) OVER (
        PARTITION BY service
        ORDER BY week
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS satisfaction_3_week_avg,
    patients_admitted - AVG(patients_admitted) OVER (PARTITION BY service) AS difference_from_service_avg
FROM
services_weekly
WHERE
week BETWEEN 10 AND 20

ORDER BY
    service,
    week;
