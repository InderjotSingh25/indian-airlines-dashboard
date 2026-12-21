# Validation

Every figure on the dashboard was checked against DGCA's own totals.

| Check | Result |
|---|---|
| September 2025, Scheduled Domestic, passengers for all 10 airlines | 12,643,541 = DGCA industry total |
| September 2025, IndiGo / Air India passengers | 8,127,404 / 2,008,330 |
| September 2025, market shares | IndiGo 64.3%, Air India 15.9%, shares add to 100% |
| Every month of 2025: sum of airlines vs industry total (domestic) | Equal in all 12 months |
| 2025 domestic passengers | 167,105,101 = DGCA total |
| 2025 domestic load factor | 85.4% (DGCA: 85.36%) |
| January to November 2026 domestic passengers (airline files) | 149,493,105 = DGCA total |
| January to November 2026 domestic load factor | 83.9% (DGCA: 83.88%) |
| January to November 2026 route passengers (city-pair files) | 149,493,105 = same total |
| 2025 route passengers (city-pair files) | 166,936,503, which is 168,598 below the DGCA total because of January and February (see `data-quality-notes.md`, #7) |
| 2026 monthly totals against published news reports of DGCA data | September 2026: 11,821,833 (IndiGo 65.4%); October 2026: 13,294,975 (IndiGo 66.2%) |

How to repeat the main check in Power BI: add a table of `Dim_Month[Period]`, `Total Passengers` and `Industry Passengers` with the service set to Scheduled Domestic. The two columns should match in every month.
