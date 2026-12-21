# Data sources

All data comes from the **Directorate General of Civil Aviation (DGCA), Government of India**, public website:

`dgca.gov.in` → Data & Reports → Aviation Data and Statistics → Air Transport → Domestic Air Transport → **Monthly Statistics** → *Air Transport Statistics for <year>*

DGCA publishes one Excel file per airline per year, two industry total files, and one city-pair file per month. The raw files are not included in this repository. Download them yourself and use the folder layout below.

## Folder layout expected by the Power Query scripts

```
D:\DGCA_Reports\
├── Airlines\    IndiGo_2025.xlsx, AirIndia_2025.xlsx, ... (one per airline per year)
├── Totals\      TotalDomestic_2025.xlsx, TotalInternational_2025.xlsx (and _2026)
└── Citypair\    DOM CITYPAIR DATA, JANUARY 2025.xlsx ... (keep DGCA's original names)
```

If you use another path, change the `Folder.Files("D:\DGCA_Reports\...")` line at the top of each script in `powerquery/`.

## File names

| Folder | Pattern | Why it matters |
|---|---|---|
| Airlines | `<Airline>_<Year>.xlsx` with exactly one underscore | The scripts read the airline and year from the name |
| Totals | `TotalDomestic_<Year>.xlsx`, `TotalInternational_<Year>.xlsx` | The service is read from the name |
| Citypair | `DOM CITYPAIR DATA, <MONTH> <YEAR>.xlsx` | The month and year are read from the text after the comma |

Airline names used: `IndiGo`, `AirIndia`, `AirIndiaExpress`, `Akasa`, `SpiceJet`, `AllianceAir`, `StarAir`, `Fly91`, `FlyBig`, `IndiaOne`.

Bluedart and Quikjet Cargo are cargo airlines and are deliberately left out of a passenger dashboard.

## File layout (DGCA template)

Each airline and total file has one sheet, `Monthly_Template`, with four stacked tables:

| Table | Data rows |
|---|---|
| Scheduled Domestic | 4–15 |
| Scheduled International | 23–34 |
| Non-Scheduled Domestic | 42–53 |
| Non-Scheduled International | 61–72 |

This project uses the two scheduled tables. Total files have only the first two tables.

City-pair files have one sheet with a header in row 3 and data from row 4: serial number, City 1, City 2, passengers to/from, freight to/from, mail to/from.
