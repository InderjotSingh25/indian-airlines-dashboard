// Fact_Total_Monthly
// Industry totals from TotalDomestic_<year>.xlsx and TotalInternational_<year>.xlsx
// (Totals folder). Reads sheet rows 4-15 (the scheduled table). The service
// is taken from the file name. Used as the denominator for market share.
let
  Source = Folder.Files("D:\DGCA_Reports\Totals"),
  Xlsx = Table.SelectRows(Source, each [Extension] = ".xlsx"),
  Read = Table.AddColumn(Xlsx, "Data", each
    Table.Range(Excel.Workbook(File.Contents([Folder Path] & [Name]), null, false){[Item="Monthly_Template",Kind="Sheet"]}[Data], 3, 12)),
  Keep = Table.SelectColumns(Read, {"Name", "Data"}),
  Cols = List.Transform({1..17}, each "Column" & Text.From(_)),
  Expanded = Table.ExpandTableColumn(Keep, "Data", Cols),
  Renamed = Table.RenameColumns(Expanded, {
    {"Column1","Month_Raw"},{"Column2","Departures"},{"Column3","Hours"},{"Column4","Km_Thousand"},
    {"Column5","Passengers"},{"Column6","Pax_Km_Thousand"},{"Column7","Seat_Km_Thousand"},{"Column8","Pax_Load_Factor"},
    {"Column9","Freight_Tonne"},{"Column10","Mail_Tonne"},{"Column11","Cargo_Tonne"},
    {"Column12","TKM_Pax"},{"Column13","TKM_Freight"},{"Column14","TKM_Mail"},{"Column15","TKM_Total"},
    {"Column16","Avail_Tonne_Km"},{"Column17","Weight_Load_Factor"}}),
  Service = Table.AddColumn(Renamed, "Service", each if Text.StartsWith([Name], "TotalDomestic") then "Scheduled Domestic" else "Scheduled International"),
  Year = Table.AddColumn(Service, "Year", each Number.From(Text.BetweenDelimiters([Name], "_", ".xlsx"))),
  Months = {"JAN","FEB","MAR","APR","MAY","JUN","JUL","AUG","SEP","OCT","NOV","DEC"},
  MonthNo = Table.AddColumn(Year, "Month", each List.PositionOf(Months, Text.Start(Text.Upper(Text.Trim(Text.From([Month_Raw]))), 3)) + 1, Int64.Type),
  NoBlanks = Table.SelectRows(MonthNo, each [Passengers] <> null),
  Final = Table.RemoveColumns(NoBlanks, {"Name", "Month_Raw"}),
  Typed = Table.TransformColumnTypes(Final, {
    {"Service", type text}, {"Year", Int64.Type}, {"Month", Int64.Type},
    {"Departures", type number}, {"Hours", type number}, {"Km_Thousand", type number},
    {"Passengers", type number}, {"Pax_Km_Thousand", type number}, {"Seat_Km_Thousand", type number},
    {"Pax_Load_Factor", type number}, {"Freight_Tonne", type number}, {"Mail_Tonne", type number},
    {"Cargo_Tonne", type number}, {"TKM_Pax", type number}, {"TKM_Freight", type number},
    {"TKM_Mail", type number}, {"TKM_Total", type number}, {"Avail_Tonne_Km", type number},
    {"Weight_Load_Factor", type number}})
in
  Typed
