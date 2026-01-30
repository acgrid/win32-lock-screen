If WScript.Arguments.Count = 1 Then LinkName = WScript.Arguments(0) Else LinkName = "LockScreen.lnk"
Set FSO = CreateObject("Scripting.FileSystemObject")
Set lnk = CreateObject("WScript.Shell").CreateShortcut(LinkName)
    lnk.TargetPath = "%systemroot%\System32\wscript.exe"
    lnk.Arguments = "LockScreen.vbs"
    lnk.WorkingDirectory = FSO.GetParentFolderName(WScript.ScriptFullName)
    lnk.IconLocation = "%systemroot%\System32\shell32.dll,47"
    lnk.Save