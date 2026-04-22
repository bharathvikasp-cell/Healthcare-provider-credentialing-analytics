SELECT payer,
       COUNT(*) AS total_cases,
       ROUND(AVG(turnaround_days),2) AS avg_tat,
       ROUND(100.0 * AVG(rework_flag),2) AS rework_rate
FROM provider_credentialing_cases
GROUP BY payer
ORDER BY avg_tat DESC;
