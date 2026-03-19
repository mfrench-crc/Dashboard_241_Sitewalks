let
    Source = Excel.CurrentWorkbook(){[Name="Table3"]}[Content],
    #"Changed Type" = Table.TransformColumnTypes(Source,{{"NotionCSV", type text}}),
    NotionCSV = #"Changed Type"{0}[NotionCSV],
    GetFolderFiles1 = Folder.Files(NotionCSV),
    #"Sorted Rows" = Table.Sort(GetFolderFiles1,{{"Date modified", Order.Ascending}}),
    #"Removed Blank Rows" = Table.SelectRows(#"Sorted Rows", each not List.IsEmpty(List.RemoveMatchingItems(Record.FieldValues(_), {"", null}))),
    #"Removed Errors" = Table.RemoveRowsWithErrors(#"Removed Blank Rows", {"Date modified"}),
    #"Filtered Hidden Files1" = Table.SelectRows(#"Removed Errors", each [Attributes]?[Hidden]? <> true),
    #"Invoke Custom Function1" = Table.AddColumn(#"Filtered Hidden Files1", "Transform File (3)", each #"Transform File (3)"([Content])),
    #"Renamed Columns1" = Table.RenameColumns(#"Invoke Custom Function1", {"Name", "Source.Name"}),
    #"Removed Other Columns1" = Table.SelectColumns(#"Renamed Columns1", {"Source.Name", "Transform File (3)"}),
    #"Expanded Table Column1" = Table.ExpandTableColumn(#"Removed Other Columns1", "Transform File (3)", Table.ColumnNames(#"Transform File (3)"(#"Sample File (3)"))),
    #"Changed Type1" = Table.TransformColumnTypes(#"Expanded Table Column1",{{"Source.Name", type text}, {"URL", type text}, {"Project Number", type number}, {"Project Name", type text}, {"Ready to Start", type text}, {"Status", type text}, {"Start Date", type date}, {"Completion Date", type date}, {"BWH PM", type text}, {"Contractor", type text}, {"Notes", type text}, {"SOC Corrective Action Overlay Complete", type text}, {"PM", type text}, {"Delegated To", type text}, {"Other CRC Services", type text}, {"Tracking Life Safety Plan Updates", type text}, {"Building", type text}, {"NFPA 241", type text}, {"FSSI", type text}, {"Mock SOC", type text}, {"Code Consulting", type text}, {"FA/FP Design", type text}, {"Lab Permitting Support", type text}, {"NFPA 4/Integrated Testing", type text}, {"Permitting Support", type text}, {"Phased Occupancy", type text}, {"Project Square Footage", Int64.Type}}),
    #"Removed Columns" = Table.RemoveColumns(#"Changed Type1",{"Source.Name", "URL", "Project Name", "Ready to Start", "Status", "Start Date", "Completion Date", "BWH PM", "Contractor", "Notes", "SOC Corrective Action Overlay Complete", "PM", "Delegated To", "Other CRC Services", "Tracking Life Safety Plan Updates", "Building", "NFPA 241", "FSSI", "Mock SOC", "Code Consulting", "FA/FP Design", "Lab Permitting Support", "NFPA 4/Integrated Testing", "Permitting Support", "Phased Occupancy"})
in
    #"Removed Columns"