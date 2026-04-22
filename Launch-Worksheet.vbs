Option Explicit
Dim objShell, objExec, strResult, strCommand, strURL, strHTMLPath, fso, strFinalName

' 1. Get the login ID (UPN)
strCommand = "whoami /upn"
Set objShell = CreateObject("WScript.Shell")
On Error Resume Next
Set objExec = objShell.Exec("cmd /c " & strCommand)
strResult = objExec.StdOut.ReadAll()
On Error GoTo 0

' 2. Clean and Format the Name
' Removes @arcadis.com and replaces dots with spaces
strResult = Replace(LCase(Trim(strResult)), "@arcadis.com", "")
strResult = Replace(strResult, ".", " ")
strFinalName = ToProperCase(strResult)

' 3. Define the filename to open
' --- UPDATED TO YOUR NEW FILENAME ---
Set fso = CreateObject("Scripting.FileSystemObject")
strHTMLPath = fso.GetParentFolderName(WScript.ScriptFullName) & "\worksheet-landing.html"

' 4. Encode spaces for URL (converts " " to "%20")
strFinalName = Replace(strFinalName, " ", "%20")

' 5. Launch Edge and pass the name as a variable
' Result: worksheet-final.html?username=John%20Doe
strURL = "msedge.exe " & Chr(34) & "file:///" & strHTMLPath & "?username=" & strFinalName & Chr(34)
objShell.Run strURL

' --- Formatting Function ---
Function ToProperCase(str)
    Dim i, c, nextUpper, result
    result = "" : nextUpper = True
    For i = 1 To Len(str)
        c = Mid(str, i, 1)
        If c = " " Then
            nextUpper = True : result = result & c
        ElseIf nextUpper Then
            result = result & UCase(c) : nextUpper = False
        Else
            result = result & LCase(c)
        End If
    Next
    ToProperCase = result
End Function