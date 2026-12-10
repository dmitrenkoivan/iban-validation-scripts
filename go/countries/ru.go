// Copyright (c) 2026 Ivan Dmytrenko (https://github.com/dmitrenkoivan/iban-validation-scripts)
// SPDX-License-Identifier: Apache-2.0
package main

import (
	"fmt"
	"os"
	"strconv"
	"strings"
)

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
	if len(s) != 33 || s[0] != 'R' || s[1] != 'U' { return false }
	for i := 2; i < len(s); i++ {
		c := s[i]
		a := c >= 'A' && c <= 'Z'
		d := c >= '0' && c <= '9'
		if (i < 4 && !d) || (i >= 4 && !a && !d) { return false }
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
	if len(args) == 0 { args = []string{"RU0000000000000000000000000000000"} }
	for _, a := range args {
		st := "INVALID"
		if ok(a) { st = "VALID" }
		fmt.Println(a, st)
	}
}
