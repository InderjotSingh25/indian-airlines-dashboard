# Indian Airlines Dashboard

An interactive **Power BI** dashboard that turns the Directorate General of Civil Aviation's (DGCA) monthly traffic statistics into one explorable report: passengers, market share, load factor, airline-by-airline comparison and city-pair routes for **all Indian scheduled airlines**, January 2025 to November 2026.

> **Unofficial project.** Built by a student from DGCA's public data. It is not affiliated with or endorsed by DGCA. All figures are DGCA's, and DGCA labels them *provisional*.

## Screenshots

| Overview | Compare | Routes |
|---|---|---|
| ![Overview](docs/screenshots/overview.png) | ![Compare](docs/screenshots/compare.png) | ![Routes](docs/screenshots/routes.png) |

## Why this exists

DGCA publishes its statistics as one Excel file per airline per year, a separate totals file, and a separate file for each month of city-pair data. The files use merged-cell layouts and are hard to compare. This project loads them all into one model so any airline, month or route can be looked at in seconds.

## What is in the report

**Overview**
- Total passengers, market share, passenger load factor and passenger-airline departures
- Passengers by airline, market share by airline group (Air India and Air India Express combined, as DGCA reports them), load factor by airline
- Monthly passenger trend
- Filters: service (domestic or international), year or period, and airline tiles

**Compare**
- Scorecard for any airlines side by side: passengers, market share, load factor, departures, passengers per departure, hours per departure, cargo
- Monthly load factor and market share lines
- Passengers per departure, hours per departure and cargo carried

**Routes**
- Busiest city-pair routes, busiest airports and a bubble map of passenger traffic (130+ airports)
- Monthly trend for any route you click, and an airport filter

## Tech

- Power BI Desktop (data model, report, custom theme)
- Power Query (M) to read and clean DGCA's Excel files
- DAX for measures, lookup tables and calculated columns

## Repository contents

| Path | What it holds |
|---|---|
| `report/` | The Power BI file (`.pbix`) |
| `powerquery/` | The three Power Query scripts that load and clean the data |
| `dax/` | Lookup tables, calculated columns and measures |
| `theme/` | The custom Power BI theme (navy, cerulean, saffron, teal) |
| `docs/` | Data sources, data model, data-quality notes and validation |

## How to rebuild it

1. Download the DGCA files and arrange them as described in [`docs/data-sources.md`](docs/data-sources.md).
2. In Power BI Desktop, create the three queries from `powerquery/` (Transform data → New Source → Blank Query → Advanced Editor). Change the folder paths if yours differ.
3. Create the lookup tables and columns from `dax/tables.dax` and `dax/columns.dax`, then the relationships in [`docs/data-model.md`](docs/data-model.md).
4. Create the measures from `dax/measures.dax`.
5. Apply the theme: View → Themes → Browse for themes → `theme/Indian_Airlines_Theme.json`.

To add a new month or year, drop the new DGCA files into the same folders and click **Refresh**. When you reach 2027, extend the calendar in `Dim_Month`.

## Data model in one line

Three fact tables (airline × month, industry totals, city-pair traffic) linked to four lookup tables (airline, service, month, airport). Details in [`docs/data-model.md`](docs/data-model.md).

## Validation

Passengers, load factor and market share reconcile with DGCA's own totals: for example, January to November 2026 domestic passengers add up to **149,493,105** in the airline files and in DGCA's Total Domestic file. The full list of checks is in [`docs/validation.md`](docs/validation.md).

## Known limitations

- **No on-time performance, cancellation or complaint data.** Those come from a separate DGCA report that is not part of this project.
- **SpiceJet did not file November 2026 data** with DGCA, and **Fly Big has no 2026 filings.** Neither is estimated.
- **Departures exclude cargo airlines.** The airline files add up to fewer departures than DGCA's total because Bluedart and Quikjet Cargo (freighters) are not included. Passengers and load factor are unaffected.
- **January and February 2025 city-pair files** report about 0.6% fewer passengers than DGCA's monthly totals. The data is kept as published.
- **Airport names changed between 2025 and 2026** in DGCA's files and are normalised here; one mapping (Ghaziabad = Hindon) is an inference. See [`docs/data-quality-notes.md`](docs/data-quality-notes.md).
- Airport coordinates for the map are approximate.

## Roadmap

- Add DGCA's on-time performance, cancellation and complaint figures
- Year-over-year comparison for each month
- International traffic page

## Author

**Inderjot Singh Matharoo**, B.Tech Computer Science Engineering, MIT ADT University, Pune
[LinkedIn](https://www.linkedin.com/in/inderjotsingh25) · [GitHub](https://github.com/InderjotSingh25)

## Licence

Code, theme and documentation: MIT (see `LICENSE`). The underlying data belongs to DGCA, Government of India.
