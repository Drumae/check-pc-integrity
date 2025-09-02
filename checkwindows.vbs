If WScript.Arguments.length = 0 Then
    Set objShell = CreateObject("Shell.Application")
    objShell.ShellExecute "wscript.exe", """" & WScript.ScriptFullName & """ RunAsAdministrator", "", "runas", 1
    WScript.Quit
End If

Set objShell = CreateObject("WScript.Shell")
objShell.Run ".\CrystalDiskInfo.lnk", 0, True ' Change to the desired file path 
objShell.Run ".\HDSentinel.lnk", 0, True      '  ^^^^
objShell.Run "cmd /k sfc /verifyonly", 1, True

answer = MsgBox("Do you want to repair system files?", 4 + 64, "Check System File Integrity")
If answer = 6 Then
    objShell.Run "cmd /k sfc /scannow", 1, True
    answer2 = MsgBox("Do you want to restart the PC?", 4 + 64, "Restart Windows")
    If answer2 = 6 Then
        objShell.Run "cmd /c shutdown /r /t 3", 1, True
    End If    
End If

Set objShell = Nothing