// Copyright (c) 2026 Ivan Dmytrenko (https://github.com/dmitrenkoivan/iban-validation-scripts)
// SPDX-License-Identifier: Apache-2.0
using System;using System.Text.RegularExpressions;
class IbanNO{
  static bool Ok(string r){string s=Regex.Replace(r,"\\s+","").ToUpperInvariant();if(!Regex.IsMatch(s,"^NO\\d{2}[A-Z0-9]{11}$"))return false;int m=0;foreach(char c in s[4..]+s[..4])foreach(char d in c>'9'?(c-55).ToString():c.ToString())m=(m*10+(d-'0'))%97;return m==1;}
  static void Main(string[] args){foreach(var a in args.Length>0?args:new[]{"NO"+new string('0',13)})Console.WriteLine($"{a} {(Ok(a)?"VALID":"INVALID")}");}
}
