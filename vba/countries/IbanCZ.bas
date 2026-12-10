Attribute VB_Name = "IbanCZ"
' Copyright (c) 2026 Ivan Dmytrenko (https://github.com/dmitrenkoivan/iban-validation-scripts)
' SPDX-License-Identifier: Apache-2.0
Option Explicit
Public Function IsValidIBAN_CZ(ByVal r As String) As Boolean
  Dim s As String,t As String,d As String,i As Long,j As Long,m As Long,c As Long
  s=UCase$(Replace(Trim$(r)," ","")): If Len(s)<>24 Or Left$(s,2)<>"CZ" Then Exit Function
  For i=3 To 24:c=Asc(Mid$(s,i,1)):If (i<=4 And (c<48 Or c>57)) Or (i>4 And Not((c>=65 And c<=90) Or (c>=48 And c<=57))) Then Exit Function
  Next i
  t=Mid$(s,5)&Left$(s,4)
  For i=1 To Len(t):c=Asc(Mid$(t,i,1)):d=IIf(c>57,CStr(c-55),Chr$(c))
    For j=1 To Len(d):m=(m*10+CLng(Mid$(d,j,1))) Mod 97:Next j
  Next i
  IsValidIBAN_CZ=(m=1)
End Function
