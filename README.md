# IBAN Validation Scripts (Multi-Language Collection)

Minimal, zero-dependency **ISO 13616 / Mod 97-10** IBAN validators in **8 languages/formats**. Each language folder includes:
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
| VBA (Excel) | [`vba/`](./vba/) | `vba/IbanCheck.bas` | Import into Excel VBA (`Alt+F11`) -> `=IsValidIBAN(A1)` |
