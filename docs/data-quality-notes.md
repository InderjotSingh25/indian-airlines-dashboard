# Data quality notes

Things found in DGCA's files while building this dashboard, and how the project handles them.

| # | Finding | How it is handled |
|---|---|---|
| 1 | Month labels vary across files (`JUN`/`JUNE`, `JULY`/`JUL`, `NOV*`) | Only the first three letters are used |
| 2 | Months not yet published are blank (not zero) in the 2026 files | Blank rows are dropped so charts have no flat zero lines |
| 3 | City-pair files use `-` instead of 0 (90 cells in September 2025) | Replaced with 0 |
| 4 | The November 2026 city-pair file stores serial numbers as text | The data-row test accepts numbers and numeric text |
| 5 | Airport names changed between 2025 and 2026 (for example Trivandrum / Thiruvananthapuram, Vishakhapatnam / Visakhapatnam, `Mumbai (Mumbai)`) | Normalised in `Fact_CityTraffic.pq` using a rename list |
| 6 | Goa has two airports (`Goa (Dabolim, South Goa)` and `Goa (Mopa, North Goa)`), and `Mumbai (Navi Mumbai)` is a different airport from Mumbai | Kept as separate airports: Dabolim, Goa (Mopa) and Navi Mumbai |
| 7 | January and February 2025 city-pair files total fewer passengers than DGCA's monthly totals (14,609,644 vs 14,702,387 in January, 14,042,640 vs 14,118,495 in February) | Data kept as published; the Routes page notes it. All other months reconcile exactly |
| 8 | For 2025, the airline files' departures total 1,136,697 against DGCA's 1,145,439 (gap 8,742). Passengers, passenger-km and seat-km match exactly; the gap appears only in departures, hours, km and cargo (about 150,960 tonnes) | Consistent with freighter operations by the cargo airlines left out of this dashboard (not verified against their files). The card is labelled "Passenger airline departures" |
| 9 | SpiceJet did not submit November 2026 data to DGCA | Shown as missing; not estimated |
| 10 | Fly Big has no 2026 file on DGCA's list | Appears in 2025 only |

## Assumptions

- `Ghaziabad` (2026 name) is treated as the airport called `Hindon` in 2025. The Adampur route carries near-identical traffic under both names, but this is an inference.
- Airport coordinates are approximate (about 1 km) and a few remote airstrips are best estimates. They are only used for the map.
