Attribute VB_Name = "IbanCheck"
' Copyright (c) 2026 Ivan Dmytrenko (https://github.com/dmitrenkoivan/iban-validation-scripts)
' SPDX-License-Identifier: Apache-2.0
Option Explicit
Public Function IsValidIBAN(ByVal r As String) As Boolean
  Dim s As String,t As String,d As String,i As Long,j As Long,k As Long,m As Long,c As Long
  s=UCase$(Replace(Trim$(r)," ","")): If Len(s)<15 Or Len(s)>34 Then Exit Function
  Select Case Left$(s,2):Case "AD":k=24:Case "AE":k=23:Case "AL":k=28:Case "AO":k=25:Case "AT":k=20:Case "AZ":k=28:Case "BA":k=20:Case "BE":k=16:Case "BG":k=22:Case "BH":k=22:Case "BI":k=27:Case "BR":k=29:Case "BY":k=28:Case "CH":k=21:Case "CR":k=22:Case "CY":k=28:Case "CZ":k=24:Case "DE":k=22:Case "DJ":k=27:Case "DK":k=18:Case "DO":k=28:Case "EE":k=20:Case "EG":k=29:Case "ES":k=24:Case "FI":k=18:Case "FK":k=18:Case "FO":k=18:Case "FR":k=27:Case "GB":k=22:Case "GE":k=22:Case "GI":k=23:Case "GL":k=18:Case "GR":k=27:Case "GT":k=28:Case "HN":k=28:Case "HR":k=21:Case "HU":k=28:Case "IE":k=22:Case "IL":k=23:Case "IQ":k=23:Case "IS":k=26:Case "IT":k=27:Case "JO":k=30:Case "KW":k=30:Case "KZ":k=20:Case "LB":k=28:Case "LC":k=32:Case "LI":k=21:Case "LT":k=20:Case "LU":k=20:Case "LV":k=21:Case "LY":k=25:Case "MC":k=27:Case "MD":k=24:Case "ME":k=22:Case "MK":k=19:Case "MN":k=20:Case "MR":k=27:Case "MT":k=31:Case "MU":k=30:Case "NI":k=28:Case "NL":k=18:Case "NO":k=15:Case "OM":k=23:Case "PK":k=24:Case "PL":k=28:Case "PS":k=29:Case "PT":k=25:Case "QA":k=29:Case "RO":k=24:Case "RS":k=22:Case "RU":k=33:Case "SA":k=24:Case "SC":k=31:Case "SD":k=18:Case "SE":k=24:Case "SI":k=19:Case "SK":k=24:Case "SM":k=27:Case "SO":k=23:Case "ST":k=25:Case "SV":k=28:Case "TL":k=23:Case "TN":k=24:Case "TR":k=26:Case "UA":k=29:Case "VA":k=22:Case "VG":k=24:Case "XK":k=20:Case "YE":k=30:Case "ZA":k=22:Case Else:k=Len(s):End Select: If Len(s)<>k Then Exit Function
  For i=1 To Len(s):c=Asc(Mid$(s,i,1)):If (i<=2 And (c<65 Or c>90)) Or (i>2 And i<=4 And (c<48 Or c>57)) Or (i>4 And Not((c>=65 And c<=90) Or (c>=48 And c<=57))) Then Exit Function
  Next i
  t=Mid$(s,5)&Left$(s,4)
  For i=1 To Len(t):c=Asc(Mid$(t,i,1)):d=IIf(c>57,CStr(c-55),Chr$(c))
    For j=1 To Len(d):m=(m*10+CLng(Mid$(d,j,1))) Mod 97:Next j
  Next i
  IsValidIBAN=(m=1)
End Function
