// Fact_Airline_Monthly
// Reads every airline file in the Airlines folder (named like IndiGo_2025.xlsx),
// takes the Scheduled Domestic table (sheet rows 4-15) and the
// Scheduled International table (sheet rows 23-34), and stacks them.
// Airline and year come from the file name.
let
  Source = Folder.Files("D:\DGCA_Reports\Airlines"),
  Xlsx = Table.SelectRows(Source, each [Extension] = ".xlsx"),
  Read = Table.AddColumn(Xlsx, "Data", each
    let
      Sheet = Excel.Workbook(File.Contents([Folder Path] & [Name]), null, false){[Item="Monthly_Template",Kind="Sheet"]}[Data],
      Dom = Table.AddColumn(Table.Range(Sheet, 3, 12), "Service", each "Scheduled Domestic"),
      Intl = Table.AddColumn(Table.Range(Sheet, 22, 12), "Service", each "Scheduled International")
    in
      Table.Combine({Dom, Intl})),
  Keep = Table.SelectColumns(Read, {"Name", "Data"}),
  Cols = List.Transform({1..17}, each "Column" & Text.From(_)) & {"Service"},
  Expanded = Table.ExpandTableColumn(Keep, "Data", Cols),
  Renamed = Table.RenameColumns(Expanded, {
    {"Column1","Month_Raw"},{"Column2","Departures"},{"Column3","Hours"},{"Column4","Km_Thousand"},
    {"Column5","Passengers"},{"Column6","Pax_Km_Thousand"},{"Column7","Seat_Km_Thousand"},{"Column8","Pax_Load_Factor"},
    {"Column9","Freight_Tonne"},{"Column10","Mail_Tonne"},{"Column11","Cargo_Tonne"},
    {"Column12","TKM_Pax"},{"Column13","TKM_Freight"},{"Column14","TKM_Mail"},{"Column15","TKM_Total"},
    {"Column16","Avail_Tonne_Km"},{"Column17","Weight_Load_Factor"}}),
  Airline = Table.AddColumn(Renamed, "Airline", each Text.BeforeDelimiter([Name], "_")),
  Year = Table.AddColumn(Airline, "Year", each Number.From(Text.BetweenDelimiters([Name], "_", ".xlsx"))),
  Months = {"JAN","FEB","MAR","APR","MAY","JUN","JUL","AUG","SEP","OCT","NOV","DEC"},
  MonthNo = Table.AddColumn(Year, "Month", each List.PositionOf(Months, Text.Start(Text.Upper(Text.Trim(Text.From([Month_Raw]))), 3)) + 1, Int64.Type),
  NoBlanks = Table.SelectRows(MonthNo, each [Passengers] <> null),
  Final = Table.RemoveColumns(NoBlanks, {"Name", "Month_Raw"}),
  Typed = Table.TransformColumnTypes(Final, {
    {"Service", type text}, {"Airline", type text}, {"Year", Int64.Type}, {"Month", Int64.Type},
    {"Departures", type number}, {"Hours", type number}, {"Km_Thousand", type number},
    {"Passengers", type number}, {"Pax_Km_Thousand", type number}, {"Seat_Km_Thousand", type number},
    {"Pax_Load_Factor", type number}, {"Freight_Tonne", type number}, {"Mail_Tonne", type number},
    {"Cargo_Tonne", type number}, {"TKM_Pax", type number}, {"TKM_Freight", type number},
    {"TKM_Mail", type number}, {"TKM_Total", type number}, {"Avail_Tonne_Km", type number},
    {"Weight_Load_Factor", type number}})
in
  Typed
