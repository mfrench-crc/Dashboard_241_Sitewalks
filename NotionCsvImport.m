// Import the latest notion csv for use by other queries

let
    Source = Excel.CurrentWorkbook(){[Name="Table3"]}[Content]{0}[NotionCSV], // Get Folder Path from Table3 in workbook
    Files = Folder.Files(Source),
    CsvFiles = Table.SelectRows(Files, each [Extension] = ".csv" and (try [Attributes][Hidden] otherwise false) <> true), // Filter file list down to csv's that are not hidden, etc.
    Latest = Table.FirstN(Table.Sort(CsvFiles, {{"Date modified", Order.Descending}}), 1), // Sort by Date and take the first row (newest csv in the folder)
    Csv = Csv.Document(Latest{0}[Content], [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]), // Expand the document as a csv into a PQ table
    Promoted = Table.PromoteHeaders(Csv, [PromoteAllScalars=true]), // Promote first row to headers
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted",{{"URL", type text}, {"Project Number", type number}, {"Project Name", type text}, {"Ready to Start", type text}, {"Status", type text}, {"Start Date", type date}, {"Completion Date", type date}, {"BWH PM", type text}, {"Contractor", type text}, {"Notes", type text}, {"SOC Corrective Action Overlay Complete", type text}, {"PM", type text}, {"Delegated To", type text}, {"Other CRC Services", type text}, {"Tracking Life Safety Plan Updates", type text}, {"Building", type text}, {"NFPA 241", type text}, {"FSSI", type text}, {"Mock SOC", type text}, {"Code Consulting", type text}, {"FA/FP Design", type text}, {"Lab Permitting Support", type text}, {"NFPA 4/Integrated Testing", type text}, {"Permitting Support", type text}, {"Phased Occupancy", type text}, {"Project Square Footage", Int64.Type}})
in
    #"Changed Type"