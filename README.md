# Spanish Currency Converter

Diego Hernández developed this Ruby utility for Kikoya in 2020 to automate writing monetary amounts in Spanish for PDF credit contracts. It spells out monetary amounts in uppercase Spanish, including accents in words such as MILLÓN and VEINTIDÓS, and adds the currency and fractional units for use in contract generation.

## Requirements

- Ruby on your PATH. The terminal example was verified with Ruby 4.0.10 on Windows.
- PowerShell for the commands below. The script uses Ruby alone, without external gems.

## Run from PowerShell

From the repository root, run:

~~~powershell
ruby --version
ruby -c .\NumberToLetter.rb
ruby .\NumberToLetter.rb
~~~

The syntax check should print `Syntax OK`. At the `c:` prompt, enter `12.50` to get `DOCE PESOS CON CINCUENTA CENTAVOS`. The screenshot also shows that `500,000` and `500000` give the same result. Enter `x` to exit.

![PowerShell session showing a Ruby syntax check, three currency conversions, and a clean exit](docs/screenshots/powershell-example.png)

## Call it from Ruby

~~~ruby
require_relative 'NumberToLetter'

converter = NumToLetter.new
puts converter.DigitToLetterPesos('12.50', 'PESO', 'PESOS')
puts converter.DigitToLetterPesos('1', 'DÓLAR', 'DÓLARES')
~~~

Pass the amount as a string, then pass the singular and plural names of the currency.

### Configure decimal precision

| Keyword | Default | What it controls |
| --- | --- | --- |
| `decimal_places:` | `2` | Accepts `0` to `3`. Use `0` for whole amounts only. The default units for one, two, and three places are décimos, centavos, and milésimos. |
| `fraction_singular:` | Based on precision | Overrides the fractional unit when its value is exactly one. |
| `fraction_plural:` | Based on precision | Overrides the unit for fractional values greater than one. |
| `feminine_fraction:` | `false` | Uses feminine number forms with labels such as `MILÉSIMA` and `MILÉSIMAS`. |

~~~ruby
puts converter.DigitToLetterPesos(
  '12.345', 'PESO', 'PESOS',
  decimal_places: 3,
  fraction_singular: 'MILÉSIMA',
  fraction_plural: 'MILÉSIMAS',
  feminine_fraction: true
)
# DOCE PESOS CON TRESCIENTAS CUARENTA Y CINCO MILÉSIMAS
~~~

### Input limits

- Enter a non-negative amount using a period for decimals. Commas are optional thousands separators, as in `1,234.50`. Inputs such as `.50` are accepted.
- The whole-number formatter handles up to 24 significant digits. Values beyond that range produce an overflow message.
- Shorter fractions are padded on the right, so `8.1` is read as `8.10` at the default precision. Extra decimal digits are rejected. The converter never rounds.
- The PowerShell prompt uses two decimal places. To change precision or fractional labels, call the converter from Ruby with the keyword options above.

## Run the tests

From the repository root, run:

~~~powershell
ruby .\number_to_letter_test.rb
~~~

The tests use Minitest. If your Ruby installation does not include it, run `gem install minitest`.

[MIT license](LICENSE)
