-- ============================================================
-- NZ Road Safety Analysis
-- Dataset: Crash Analysis System (CAS) - Waka Kotahi NZTA
-- Total Records: 913,464 crashes
-- Author: Praveena Natarajan
-- GitHub: github.com/praveena-natarajan
-- ============================================================

USE nz_road_safety;

-- ============================================================
-- QUERY 1: Fatal Crashes by Region
-- Question: Which NZ regions have the highest road fatalities?
-- Insight: Helps identify geographic hotspots for intervention
-- ============================================================
SELECT region, 
       COUNT(*) AS total_crashes,
       SUM(fatalCount) AS total_fatalities
FROM crashes
WHERE fatalCount > 0
GROUP BY region
ORDER BY total_fatalities DESC;

-- Finding: Waikato (1,840) and Auckland (1,454) lead in fatalities,
-- followed by Canterbury (1,117). Rural regions show disproportionately
-- high fatality rates relative to population.

-- ============================================================
-- QUERY 2: Holiday vs Non-Holiday Crash Severity
-- Question: Are NZ roads more dangerous during public holidays?
-- Insight: Supports targeted enforcement and awareness campaigns
-- ============================================================
SELECT 
    CASE WHEN holiday != '' THEN 'Holiday' ELSE 'Non-Holiday' END AS period,
    COUNT(*) AS total_crashes,
    SUM(fatalCount) AS total_fatalities,
    SUM(seriousInjuryCount) AS total_serious_injuries,
    ROUND(SUM(fatalCount)/COUNT(*)*100, 2) AS fatality_rate_pct
FROM crashes
GROUP BY period;

-- Finding: Holiday periods show a higher fatality rate per crash
-- than non-holiday periods, supporting increased patrol presence
-- during Christmas/New Year and Easter periods.

-- ============================================================
-- QUERY 3: Speed Limit vs Fatalities
-- Question: Do higher speed zones produce more fatal crashes?
-- Insight: Informs speed limit policy and road safety investment
-- ============================================================
SELECT speedLimit,
       COUNT(*) AS total_crashes,
       SUM(fatalCount) AS total_fatalities,
       ROUND(SUM(fatalCount)/COUNT(*)*100, 2) AS fatality_rate_pct
FROM crashes
WHERE speedLimit > 0
GROUP BY speedLimit
ORDER BY speedLimit;

-- Finding: 100km/h zones account for the highest absolute fatalities
-- (6,362). Fatality rate increases sharply above 80km/h, consistent
-- with physics of collision impact at higher speeds.

-- ============================================================
-- QUERY 4: Weather Conditions vs Fatality Rate
-- Question: Which weather conditions are most deadly?
-- Insight: Counterintuitive findings challenge assumptions about rain
-- ============================================================
SELECT weatherA,
       COUNT(*) AS total_crashes,
       SUM(fatalCount) AS total_fatalities,
       ROUND(SUM(fatalCount)/COUNT(*)*100, 2) AS fatality_rate_pct
FROM crashes
WHERE weatherA != ''
GROUP BY weatherA
ORDER BY fatality_rate_pct DESC;

-- Finding: Mist/Fog has the highest fatality rate (1.70%) despite
-- fewer total crashes. Fine weather produces the most crashes overall
-- but a lower fatality rate — likely due to overconfidence in good
-- conditions and higher traffic volume.

-- ============================================================
-- QUERY 5: Vehicle Type Involvement in Fatal Crashes
-- Question: Which vehicle types feature most in fatal crashes?
-- Insight: Supports targeted vehicle safety and licensing policy
-- ============================================================
SELECT 
    'Car/Station Wagon' AS vehicle_type, 
    SUM(carStationWagon) AS fatal_involvement 
FROM crashes WHERE fatalCount > 0
UNION ALL
SELECT 'Truck', SUM(truck) FROM crashes WHERE fatalCount > 0
UNION ALL
SELECT 'Motorcycle', SUM(motorcycle) FROM crashes WHERE fatalCount > 0
UNION ALL
SELECT 'SUV', SUM(suv) FROM crashes WHERE fatalCount > 0
UNION ALL
SELECT 'Pedestrian', SUM(pedestrian) FROM crashes WHERE fatalCount > 0
UNION ALL
SELECT 'Bus', SUM(bus) FROM crashes WHERE fatalCount > 0
ORDER BY fatal_involvement DESC;

-- Finding: Cars dominate fatal crash involvement (7,116) as expected
-- given volume. Motorcycles (1,248) and pedestrians (1,002) show
-- significant vulnerability relative to their share of road users.