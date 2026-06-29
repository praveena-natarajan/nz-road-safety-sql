# NZ Road Safety SQL Analysis

## Overview
An exploratory data analysis of New Zealand road crash data using MySQL, 
examining patterns in fatalities, weather conditions, speed zones, 
vehicle types, and holiday periods.

## Dataset
- **Source:** Crash Analysis System (CAS) — Waka Kotahi NZTA
- **Records:** 913,464 crashes
- **Coverage:** Nationwide, multiple years
- **Link:** https://opendata-nzta.opendata.arcgis.com

## Tools Used
- MySQL 8.0
- MySQL Workbench

## Key Questions Explored
1. Which NZ regions have the highest road fatalities?
2. Are crashes more severe during public holidays?
3. Do higher speed limits correlate with more fatalities?
4. Which weather conditions produce the deadliest crashes?
5. Which vehicle types are most involved in fatal crashes?

## Key Findings
- Waikato and Auckland regions record the highest fatalities
- Mist/Fog has the highest fatality rate (1.70%) despite fewer crashes
- 100km/h zones account for the most fatalities (6,362)
- Holiday periods show a higher fatality rate per crash than non-holiday periods
- Cars dominate fatal crash involvement; motorcycles and pedestrians 
  show high vulnerability relative to road share

## Files
- `nz_road_safety_analysis.sql` — all analysis queries with documented findings