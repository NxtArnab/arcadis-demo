Sub ExportProjectDataToJS()
    ' Export project performance data to projectdata.js for dashboard
    
    Dim ws As Worksheet
    Dim lastRow As Long
    Dim filePath As String
    Dim fileContent As String
    Dim fileNum As Integer
    Dim i As Long
    Dim headerRow As Long
    
    On Error GoTo ErrorHandler
    
    ' Configuration
    Dim sheetName As String
    sheetName = "Sheet1"  ' Change to your sheet name with project data
    headerRow = 1         ' Row with column headers
    
    ' Set the worksheet
    Set ws = ThisWorkbook.Sheets(sheetName)
    
    ' Find last row with data
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    
    If lastRow <= headerRow Then
        MsgBox "No data found!", vbExclamation
        Exit Sub
    End If
    
    ' Set output file path
    filePath = "\\arcadis-nl.local\dfs\ADPS_PJ\Cork\Project Worksheet Database\00 Admin\my-intranet-app\projectdata.js"
    
    ' Start JavaScript file with header (using pipe delimiter)
    fileContent = "var rawProjectData = `ProjectNo|WBSCodes|Activity|Allocated  Hours|Booked_Hours|APC|Efficiency|ProjectForecast|ForecastWorkToGo" & vbCrLf
    
    ' Loop through data rows
    For i = headerRow + 1 To lastRow
        ' Get values from each column
        Dim projNo As String, wbs As String, activity As String
        Dim allocated As String, booked As String, apc As String
        Dim efficiency As String, forecast As String, workToGo As String
        
        projNo = GetCellValue(ws, i, 1)      ' Column A: ProjectNo
        wbs = GetCellValue(ws, i, 2)         ' Column B: WBSCodes
        activity = GetCellValue(ws, i, 3)    ' Column C: Activity
        allocated = GetCellValue(ws, i, 4)   ' Column D: Allocated Hours
        booked = GetCellValue(ws, i, 5)      ' Column E: Booked_Hours
        apc = GetCellValue(ws, i, 6)         ' Column F: APC
        efficiency = GetCellValue(ws, i, 7)  ' Column G: Efficiency
        forecast = GetCellValue(ws, i, 8)    ' Column H: Project Forecast
        workToGo = GetCellValue(ws, i, 9)    ' Column I: Forecast Work To Go
        
        ' Build row with pipe delimiter
        fileContent = fileContent & projNo & "|" & wbs & "|" & activity & "|" & _
                      allocated & "|" & booked & "|" & apc & "|" & _
                      efficiency & "|" & forecast & "|" & workToGo & vbCrLf
    Next i
    
    ' Close JavaScript variable
    fileContent = fileContent & "`;"
    
    ' Write to file
    fileNum = FreeFile
    Open filePath For Output As #fileNum
    Print #fileNum, fileContent
    Close #fileNum
    
    ' Success message
    MsgBox "✅ Project data exported successfully!" & vbCrLf & vbCrLf & _
           "File: projectdata.js" & vbCrLf & _
           "Total records: " & (lastRow - headerRow) & vbCrLf & vbCrLf & _
           "Location: " & filePath, vbInformation, "Export Complete"
    
    Exit Sub
    
ErrorHandler:
    MsgBox "❌ Error " & Err.Number & ": " & Err.Description, vbCritical, "Export Error"
End Sub

' Helper function to get cell value safely
Function GetCellValue(ws As Worksheet, row As Long, col As Long) As String
    Dim val As Variant
    val = ws.Cells(row, col).Value
    
    If IsEmpty(val) Or IsNull(val) Then
        GetCellValue = "0"
    Else
        GetCellValue = Trim(CStr(val))
    End If
End Function
