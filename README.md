# IBAN Validation Scripts (Multi-Language Collection)

Minimal, zero-dependency **ISO 13616 / Mod 97-10** IBAN validators in **9 languages/formats**. Each language folder includes:
- **1 all-countries script** covering all **91** IBAN Registry countries, and
- **91 separate per-country scripts** under `countries/`.

| Language / Format | Folder | All-Countries Entry Point | Quick Run |
|---|---|---|---|
| Python | [`python/`](./python/) | `python/iban_check.py` | `python3 python/iban_check.py NL91ABNA0417164300` |
| JavaScript (Node.js) | [`javascript/`](./javascript/) | `javascript/iban_check.js` | `node javascript/iban_check.js NL91ABNA0417164300` |
| HTML (Browser) | [`html/`](./html/) | `html/index.html` | Open `html/index.html` in any browser |
| PHP | [`php/`](./php/) | `php/iban_check.php` | `php php/iban_check.php NL91ABNA0417164300` |
| C# | [`csharp/`](./csharp/) | `csharp/IbanCheck.cs` | Compile with `csc` / `dotnet` |
| C++17 | [`cpp/`](./cpp/) | `cpp/iban_check.cpp` | `g++ -std=c++17 cpp/iban_check.cpp -o /tmp/iban && /tmp/iban` |
| Java | [`java/`](./java/) | `java/IbanCheck.java` | `java java/IbanCheck.java NL91ABNA0417164300` |
| Go | [`go/`](./go/) | `go/iban_check.go` | `go run go/iban_check.go NL91ABNA0417164300` |
| VBA (Excel) | [`vba/`](./vba/) | `vba/IbanCheck.bas` | Import into Excel VBA (`Alt+F11`) -> `=IsValidIBAN(A1)` |

## Live Browser Demo (GitHub Pages)

Once GitHub Pages is enabled for this repository:
`https://dmitrenkoivan.github.io/iban-validation-scripts/html/`

## Related Projects

- [iban-validator](https://github.com/dmitrenkoivan/iban-validator) — Full Python package, CLI & unit tests for ISO 13616 IBAN validation (91 countries)
- [iban-bank-lookup](https://github.com/dmitrenkoivan/iban-bank-lookup) — Live IBAN bank/BIC/EDRPOU lookup via OpenIBAN & NBU (`bank.gov.ua`)
- [ua-bank-lookup](https://github.com/dmitrenkoivan/ua-bank-lookup) — Live Ukrainian bank lookup via NBU (`bank.gov.ua`)
- [nbu-fx-rates](https://github.com/dmitrenkoivan/nbu-fx-rates) — Live NBU (`bank.gov.ua`) official exchange rates importer (EN/UA)
- [isin-validator](https://github.com/dmitrenkoivan/isin-validator) — Full Python package, CLI & unit tests for ISO 6166 ISIN validation
- [isin-enricher](https://github.com/dmitrenkoivan/isin-enricher) — Live ISIN enrichment via OpenFIGI & GLEIF APIs (no local database)
- [isin-validation-scripts](https://github.com/dmitrenkoivan/isin-validation-scripts) — Single-file ISIN validators in 9 languages

## License & Legal Notice

Released under the [Apache-2.0 License](./LICENSE) (see [NOTICE](./NOTICE) for required attribution to Ivan Dmytrenko and this repository). Implements the public ISO 13616 / ISO 7064 (Mod 97-10) algorithm and public country-length metadata without redistributing any proprietary SWIFT directories. Provided as-is for engineering and reference use.
