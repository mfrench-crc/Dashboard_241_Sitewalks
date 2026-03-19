let
    Source = NotionCsvImport,
    #"Removed Columns" = Table.RemoveColumns(#"Source",{"URL", "Project Name", "Ready to Start", "Status", "Start Date", "Completion Date", "BWH PM", "Contractor", "Notes", "SOC Corrective Action Overlay Complete", "PM", "Delegated To", "Other CRC Services", "Tracking Life Safety Plan Updates", "Building", "NFPA 241", "FSSI", "Mock SOC", "Code Consulting", "FA/FP Design", "Lab Permitting Support", "NFPA 4/Integrated Testing", "Permitting Support", "Phased Occupancy"})
in
    #"Removed Columns"