# Copyright (c) 2026 Ivan Dmytrenko (https://github.com/dmitrenkoivan/iban-validation-scripts)
# SPDX-License-Identifier: Apache-2.0
import re, sys
def ok(raw):
    s = "".join(raw.split()).upper()
    return bool(re.fullmatch(r"SM\d{2}[A-Z0-9]{23}", s, re.A)) and int("".join(str(ord(c)-55) if c>"9" else c for c in s[4:]+s[:4])) % 97 == 1
for a in sys.argv[1:] or ["SM00" + "0"*(n-4)]:
    print(a, "VALID" if ok(a) else "INVALID")
