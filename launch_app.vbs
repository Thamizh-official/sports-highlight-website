Set WshShell = CreateObject("WScript.Shell")
WshShell.CurrentDirectory = "C:\Users\tamil\.gemini\antigravity\scratch\sports-highlight-website"
WshShell.Run "cmd /c """ & "C:\Program Files\nodejs\node.exe" & """ server.js > server.log 2>&1", 0, False
WScript.Sleep 2000
WshShell.Run "http://localhost:8765"
