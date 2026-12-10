// Copyright (c) 2026 Ivan Dmytrenko (https://github.com/dmitrenkoivan/iban-validation-scripts)
// SPDX-License-Identifier: Apache-2.0
import java.util.*;
public class IbanEE{
  static boolean ok(String r){String s=r.replaceAll("\\s+","").toUpperCase(Locale.ROOT);if(!s.matches("^EE\\d{2}[A-Z0-9]{16}$"))return false;int m=0;for(char c:(s.substring(4)+s.substring(0,4)).toCharArray())for(char d:(c>'9'?Integer.toString(c-55):Character.toString(c)).toCharArray())m=(m*10+(d-'0'))%97;return m==1;}
  public static void main(String[] args){for(String a:args.length>0?args:new String[]{"EE"+"0".repeat(18)})System.out.println(a+" "+(ok(a)?"VALID":"INVALID"));}
}
