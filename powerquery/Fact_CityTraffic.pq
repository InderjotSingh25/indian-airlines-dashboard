// Fact_CityTraffic
// Reads the monthly "DOM CITYPAIR DATA, <MONTH> <YEAR>.xlsx" files (Citypair folder).
// - Keeps only data rows (serial number is numeric OR numeric text; DGCA changed this in 2026)
// - Replaces "-" with 0
// - Normalises airport names across years (see Renames) and splits Navi Mumbai / Dabolim / Mopa
// - Duplicates every route so each airport appears once as City and once as Other_City
//   (this is why Route Passengers divides by 2 when no city is selected)
let
  Renames = {{"Trivandrum","Thiruvananthapuram"},{"Vishakhapatnam","Visakhapatnam"},{"Vijaywada","Vijayawada"},{"Tiruchirapally","Tiruchirappalli"},{"Gulbarga","Kalaburagi"},{"Hissar","Hisar"},{"Nasik","Nashik"},{"Purnea","Purnia"},{"Simla","Shimla"},{"Allahabad","Prayagraj"},{"Ghaziabad","Hindon"},{"Hirasar","Rajkot"},{"Sholapur","Solapur"},{"Bhatinda","Bathinda"},{"Mangalore","Mangaluru"},{"Hubli","Hubballi"},{"Belgaum","Belagavi"},{"Mysore","Mysuru"}},
  RenameRec = Record.FromList(List.Transform(Renames, each _{1}), List.Transform(Renames, each _{0})),
  CleanCity = (t) =>
    let
      s0 = Text.Upper(Text.Trim(Text.Replace(Text.From(t), Character.FromNumber(160), " "))),
      s1 = if s0 = "MUMBAI (NAVI MUMBAI)" then "NAVI MUMBAI"
           else if Text.StartsWith(s0, "GOA (DABOLIM") then "DABOLIM"
           else if Text.StartsWith(s0, "GOA (MOPA") then "GOA"
           else if Text.Contains(s0, "(") then Text.Trim(Text.BeforeDelimiter(s0, "("))
           else s0,
      s2 = Text.Trim(Text.Replace(Text.Replace(s1, " INTERNATIONAL AIRPORT", ""), " AIRPORT", "")),
      p = Text.Proper(s2)
    in
      Record.FieldOrDefault(RenameRec, p, p),
  Source = Folder.Files("D:\DGCA_Reports\Citypair"),
  Xlsx = Table.SelectRows(Source, each [Extension] = ".xlsx"),
  Read = Table.AddColumn(Xlsx, "Data", each Table.Skip(Excel.Workbook(File.Contents([Folder Path] & [Name]), null, false){0}[Data], 3)),
  Keep = Table.SelectColumns(Read, {"Name", "Data"}),
  Expanded = Table.ExpandTableColumn(Keep, "Data", List.Transform({1..9}, each "Column" & Text.From(_))),
  Rows = Table.SelectRows(Expanded, each (try Number.From([Column1]) otherwise null) <> null),
  NoDash = Table.ReplaceValue(Rows, "-", 0, Replacer.ReplaceValue, {"Column4","Column5","Column6","Column7","Column8","Column9"}),
  Part = Table.AddColumn(NoDash, "Part", each Text.Trim(Text.AfterDelimiter(Text.BeforeDelimiter([Name], ".xlsx"), ","))),
  Year = Table.AddColumn(Part, "Year", each Number.From(Text.End([Part], 4)), Int64.Type),
  Months = {"JAN","FEB","MAR","APR","MAY","JUN","JUL","AUG","SEP","OCT","NOV","DEC"},
  Mon = Table.AddColumn(Year, "Month", each List.PositionOf(Months, Text.Upper(Text.Start([Part], 3))) + 1, Int64.Type),
  Per = Table.AddColumn(Mon, "Period", each #date([Year], [Month], 1), type date),
  C1 = Table.AddColumn(Per, "City1", each CleanCity([Column2]), type text),
  C2 = Table.AddColumn(C1, "City2", each CleanCity([Column3]), type text),
  Pax = Table.AddColumn(C2, "Passengers", each Number.From([Column4]) + Number.From([Column5]), type number),
  Cargo = Table.AddColumn(Pax, "Cargo_Tonne", each Number.From([Column6]) + Number.From([Column7]) + Number.From([Column8]) + Number.From([Column9]), type number),
  Route = Table.AddColumn(Cargo, "Route", each [City1] & " – " & [City2], type text),
  Base = Table.SelectColumns(Route, {"Period", "Year", "Month", "Route", "City1", "City2", "Passengers", "Cargo_Tonne"}),
  A = Table.RenameColumns(Base, {{"City1", "City"}, {"City2", "Other_City"}}),
  B = Table.RenameColumns(Base, {{"City2", "City"}, {"City1", "Other_City"}}),
  Final = Table.Combine({A, B})
in
  Final
