CREATE DATABASE churn_analysis;

USE churn_analysis;

CREATE TABLE customer_churn (
customer_id VARCHAR(50) PRIMARY KEY,
gender VARCHAR(10),
senior_citizen INT,
partner VARCHAR(5),
dependents VARCHAR(5),
tenure INT,
phone_service VARCHAR(5),
multiple_lines VARCHAR(20),
internet_service VARCHAR(20),
online_security VARCHAR(20),
online_backup VARCHAR(20),
device_protection VARCHAR(20),
tech_support VARCHAR(20),
streaming_tv VARCHAR(20),
streaming_movies VARCHAR(20),
contract VARCHAR(20),
paperless_billing VARCHAR(20),
payment_method VARCHAR(20),
monthly_charges VARCHAR(20),
total_charges VARCHAR(20),
churn VARCHAR(5)
);

DESCRIBE  customer_churn;

SELECT COUNT(*) AS TOTALROWS FROM customer_churn;

SELECT COUNT(customer_id) AS total_ids , COUNT(DISTINCT customer_id) AS unique_ids FROM customer_churn;

# OVERALL CHURN RATE
SELECT ROUND( SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END )* 100.0/COUNT(*),2) AS churn_rate_percentage FROM customer_churn;



# CHURN RATE BY CONTRACT
SELECT contract,
   COUNT(1) AS total_customers,
   SUM( CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
   ROUND( 
   SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)* 100.0 / COUNT(1),2) AS churn_rate_percentage
FROM customer_churn
GROUP BY contract
ORDER BY churn_rate_percentage DESC;
# OUTUT
# MONTH-TO-MONTH CUSTOMERS CHURN ALMOST 16X MORE THAN TWO YEARS CUSTOMERS;



# MONTHLY REVENUE LOST TO CHURN
SELECT ROUND(SUM(monthly_charges),2) AS monthly_revenue_lost
 FROM customer_churn
 WHERE churn = 'Yes';
 # EVERY SINGLE MONTH , THE COMPANY IS LOSING ~101K BEACAUSE CUSTOMERS ARE LEAVING
 # CALCULATED MONTHLY REVENUE LOSS DUE TO CUSTOMER CHURN USING SQL,IDENTIFYING OVER 101K IN RECURRING REVENUE AT RISK
 
 
 # REVENUE LOST BY CONTRACT TYPE
 SELECT contract,
 ROUND(SUM(monthly_charges),2) AS revenue_lost
 FROM customer_churn
 WHERE churn = 'Yes'
 GROUP BY contract
 ORDER BY revenue_lost;
# MONTH-TO-MONTH CUSTOMERS ARE RESPONSIBLE FOR ~90% OF TOTAL REVENUE LOSS DUE TO CHURN


#WHO CHURN MORE SENIOR_CITIZEN OR NON SENIOR CITIZEN
SELECT senior_citizen,
COUNT(*) AS total_customers,
SUM(CASE WHEN churn='Yes' THEN 1 ELSE 0 END) AS churned_customers,
ROUND(
SUM(CASE WHEN churn='Yes' THEN 1 ELSE 0 END)* 100.0/COUNT(*),2) AS churn_rate_percentage 
 FROM customer_churn
 GROUP BY senior_citizen;
 #SENIOR CITIZEN ARE AT A MUCH HIGHE RATE THAN NON SENIOR CITIZEN
 
 
 # DOES INTERNET SERVICE IMPACT CHURN 
 SELECT internet_service,
 COUNT(*) AS total_customers,
 SUM(CASE WHEN churn='Yes' THEN 1 ELSE 0 END) AS churned_customers,
 ROUND(
 SUM(CASE WHEN churn='Yes' THEN 1 ELSE 0 END) * 100.0/COUNT(*),2) AS churn_rate_percentage
 FROM customer_churn
 GROUP BY internet_service 
 ORDER BY churn_rate_percentage;
 # Internet service with highest churn = fiber optic churn rate = 51.75%
 
 
# DOES PAYMENT METHOD IMPACT CHURN 
SELECT payment_method,
 COUNT(*) AS total_customers,
 SUM(CASE WHEN churn='Yes' THEN 1 ELSE 0 END) AS churned_customers,
 ROUND(
 SUM(CASE WHEN churn='Yes' THEN 1 ELSE 0 END) * 100.0/COUNT(*),2) AS churn_rate_percentage
 FROM customer_churn
 GROUP BY payment_method
 ORDER BY churn_rate_percentage DESC;
 # PAYMENT METHOD WITH HIGHEST CHURN = ELECTRONIC CHECK & CHURN RATE=45.29%
 
 
# DOES TECH SUPPORT  IMPACT CHURN 
SELECT tech_support,
 COUNT(*) AS total_customers,
 SUM(CASE WHEN churn='Yes' THEN 1 ELSE 0 END) AS churned_customers,
 ROUND(
 SUM(CASE WHEN churn='Yes' THEN 1 ELSE 0 END) * 100.0/COUNT(*),2) AS churn_rate_percentage
 FROM customer_churn
 GROUP BY tech_support
 ORDER BY churn_rate_percentage DESC;
 # CUSTOMER WITHOUT TECH SUPPORT CHURN AT MORE THAN DOUBLE THE RATE WITH 49.29% COMPARED TO CUSTOMERS WHO HAVE TECH SUPPORT