# Data model

A star schema: three fact tables, four lookup tables.

## Tables

| Table | Type | Grain | Built from |
|---|---|---|---|
| `Fact_Airline_Monthly` | Fact | airline × service × month | `Airlines` folder |
| `Fact_Total_Monthly` | Fact | service × month (industry total) | `Totals` folder |
| `Fact_CityTraffic` | Fact | route × month, stored twice (once per airport) | `Citypair` folder |
| `Dim_Airline` | Lookup | airline (name, group, type) | `dax/tables.dax` |
| `Dim_Service` | Lookup | Scheduled Domestic / International | `dax/tables.dax` |
| `Dim_Month` | Lookup | first day of each month, 2025–2026 | `dax/tables.dax` |
| `Dim_Airport` | Lookup | airport coordinates for the map | `dax/tables.dax` |

## Relationships (all one-to-many, single direction from lookup to fact)

| From (one) | To (many) |
|---|---|
| `Dim_Airline[Airline]` | `Fact_Airline_Monthly[Airline]` |
| `Dim_Service[Service]` | `Fact_Airline_Monthly[Service]` |
| `Dim_Service[Service]` | `Fact_Total_Monthly[Service]` |
| `Dim_Month[Period]` | `Fact_Airline_Monthly[Period]` |
| `Dim_Month[Period]` | `Fact_Total_Monthly[Period]` |
| `Dim_Month[Period]` | `Fact_CityTraffic[Period]` |
| `Dim_Airport[City]` | `Fact_CityTraffic[City]` |

`Fact_Airline_Monthly` and `Fact_Total_Monthly` each need a `Period` column (see `dax/columns.dax`).

## Design decisions

- **Market share** divides an airline's passengers by the DGCA industry total (`Fact_Total_Monthly`), not by the sum of the airlines in the model. This makes the check "airlines add up to the total" meaningful.
- **Load factor** is recomputed from passenger-km ÷ seat-km (DGCA's own definition), so it stays correct when several months or airlines are combined.
- **Route Passengers** divides by 2 when no airport is selected, because every route appears twice in `Fact_CityTraffic`. This lets one airport filter find every route touching that airport.
- **Air India and Air India Express** are separate in the data and combined under `Airline_Group` for the market-share donut, as DGCA reports them.
