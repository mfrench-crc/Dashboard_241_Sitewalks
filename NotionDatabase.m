let
    Source = NotionCsvImport,
    #"Removed Columns" = Table.RemoveColumns(#"Source",{"Ready to Start"}),
    #"NormalizedServiceColumns" = Table.TransformColumns( #"Removed Columns", List.Transform({ "Code Consulting", "FA/FP Design", "FSSI", "Lab Permitting Support", "Mock SOC", "NFPA 241", "NFPA 4/Integrated Testing", "Permitting Support", "Phased Occupancy" }, (c) => { c, each if Text.Upper(Text.Trim(Text.From(_))) = "YES" then "X" else "-", type text })),
    #"Merged Queries" = Table.NestedJoin(#"NormalizedServiceColumns", {"Project Number"}, ProjectAreas, {"Project Number"}, "ProjectAreas", JoinKind.LeftOuter),
    #"Expanded ProjectAreas" = Table.ExpandTableColumn(#"Merged Queries", "ProjectAreas", {"Project Square Footage"}, {"ProjectAreas.Project Square Footage"}),
    #"Removed Duplicates1" = Table.Distinct(#"Expanded ProjectAreas", {"Project Name"}),
    #"Reordered Columns" = Table.ReorderColumns(#"Removed Duplicates1",{"Project Number", "Project Name", "Status", "Start Date", "Completion Date", "BWH PM", "Contractor", "Notes", "SOC Corrective Action Overlay Complete", "PM", "Delegated To", "Other CRC Services", "Tracking Life Safety Plan Updates", "Building", "NFPA 241", "FSSI", "Project Square Footage", "Mock SOC", "Code Consulting", "FA/FP Design", "Lab Permitting Support", "NFPA 4/Integrated Testing", "Permitting Support", "Phased Occupancy", "ProjectAreas.Project Square Footage"})
in
    #"Reordered Columns"