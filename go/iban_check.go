// Copyright (c) 2026 Ivan Dmytrenko (https://github.com/dmitrenkoivan/iban-validation-scripts)
// SPDX-License-Identifier: Apache-2.0
package main

import (
	"fmt"
	"os"
	"strconv"
	"strings"
)

var countryLen = map[string]int{"AD":24,"AE":23,"AL":28,"AO":25,"AT":20,"AZ":28,"BA":20,"BE":16,"BG":22,"BH":22,"BI":27,"BR":29,"BY":28,"CH":21,"CR":22,"CY":28,"CZ":24,"DE":22,"DJ":27,"DK":18,"DO":28,"EE":20,"EG":29,"ES":24,"FI":18,"FK":18,"FO":18,"FR":27,"GB":22,"GE":22,"GI":23,"GL":18,"GR":27,"GT":28,"HN":28,"HR":21,"HU":28,"IE":22,"IL":23,"IQ":23,"IS":26,"IT":27,"JO":30,"KW":30,"KZ":20,"LB":28,"LC":32,"LI":21,"LT":20,"LU":20,"LV":21,"LY":25,"MC":27,"MD":24,"ME":22,"MK":19,"MN":20,"MR":27,"MT":31,"MU":30,"NI":28,"NL":18,"NO":15,"OM":23,"PK":24,"PL":28,"PS":29,"PT":25,"QA":29,"RO":24,"RS":22,"RU":33,"SA":24,"SC":31,"SD":18,"SE":24,"SI":19,"SK":24,"SM":27,"SO":23,"ST":25,"SV":28,"TL":23,"TN":24,"TR":26,"UA":29,"VA":22,"VG":24,"XK":20,"YE":30,"ZA":22}

func ok(raw string) bool {
	var b strings.Builder
	for i := 0; i < len(raw); i++ {
		c := raw[i]
		if c > ' ' {
			if c >= 'a' && c <= 'z' { c -= 32 }
			b.WriteByte(c)
		}
	}
	s := b.String()
	if len(s) < 15 || len(s) > 34 { return false }
	if n, exists := countryLen[s[:2]]; exists && len(s) != n { return false }
	for i := 0; i < len(s); i++ {
		c := s[i]
		a := c >= 'A' && c <= 'Z'
		d := c >= '0' && c <= '9'
		if (i < 2 && !a) || (i >= 2 && i < 4 && !d) || (i >= 4 && !a && !d) { return false }
	}
	t := s[4:] + s[:4]
	m := 0
	for i := 0; i < len(t); i++ {
		ds := string(t[i])
		if t[i] > '9' { ds = strconv.Itoa(int(t[i] - 55)) }
		for j := 0; j < len(ds); j++ { m = (m*10 + int(ds[j]-'0')) % 97 }
	}
	return m == 1
}

func main() {
	args := os.Args[1:]
	if len(args) == 0 { args = []string{"NL91ABNA0417164300", "UA213223130000026007233566001", "NL90ABNA0417164300"} }
	for _, a := range args {
		st := "INVALID"
		if ok(a) { st = "VALID" }
		fmt.Println(a, st)
	}
}
