create database TelecomAnalysis;
use telecomanalysis;

show tables;
select count(*) from telco_churn;

select * from telco_churn where churn = "Yes";

select churn, avg(totalcharges) from telco_churn group by churn; 

select count(*) from telco_churn where tenure < 12;

SELECT CASE WHEN tenure <= 12 THEN '0-12 months'
            WHEN tenure <= 24 THEN '13-24 months'
            WHEN tenure <= 48 THEN '25-48 months'
            ELSE '49+ months' END AS tenure_group,
       COUNT(*) AS customers,
       ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS churn_rate_pct
FROM telco_churn
GROUP BY tenure_group;

select InternetService, round(sum(monthlycharges)) as charges from telco_churn where churn = "yes" group by InternetService order by charges DESC;

select max(totalcharges), min(totalcharges), avg(totalcharges) from telco_churn;

SELECT Contract, InternetService,
       COUNT(*) AS customers,
       ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / count(*), 2) AS churn_rate_pct
FROM telco_churn
GROUP BY Contract, InternetService
ORDER BY churn_rate_pct DESC;