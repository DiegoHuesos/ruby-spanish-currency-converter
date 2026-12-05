# Spanish Currency Converter

Developed for Kikoya in 2020 to automate writing monetary amounts in Spanish for PDF credit contracts. The converter spells out amounts in uppercase Spanish, including accents in words such as MILLÓN and VEINTIDÓS, and adds the currency and centavos.

## Requirements

- Ruby on your PATH. The terminal example was verified with Ruby 4.0.10 on Windows.
- PowerShell for the commands below. The script uses Ruby alone, without external gems.

## Run from PowerShell

From the repository root, run:

~~~powershell
ruby --version
ruby -c .\number_to_letter.rb
ruby .\number_to_letter.rb
~~~

The syntax check should print `Syntax OK`. At the `c:` prompt, enter `12.50` to get `DOCE PESOS CON CINCUENTA CENTAVOS`. The screenshot also shows that `500,000` and `500000` give the same result. Enter `x` to exit.

![PowerShell session showing a Ruby syntax check, three currency conversions, and a clean exit](docs/screenshots/powershell-example.png)

The terminal capture shows the original script filename.

## Call it from Ruby

~~~ruby
require_relative 'number_to_letter'

converter = NumToLetter.new
puts converter.DigitToLetterPesos('12.50', 'PESO', 'PESOS')
puts converter.DigitToLetterPesos('1', 'DÓLAR', 'DÓLARES')
~~~

Pass the amount as a string, then pass the singular and plural names of the currency.

### Input limits

- Enter a non-negative amount using a period for decimals. Commas are optional thousands separators, as in `1,234.50`. Inputs such as `.50` are accepted.
- The whole-number formatter handles up to 24 significant digits. Values beyond that range produce an overflow message.
- Amounts accept up to two decimal places because the fractional part represents centavos. It ranges from 0 to 99 centavos per currency unit. One decimal digit is padded on the right, so `8.1` is read as `8.10` and produces `OCHO PESOS CON DIEZ CENTAVOS`. The converter rejects extra decimal digits without rounding.

## Run the tests

From the repository root, run:

~~~powershell
ruby .\number_to_letter_test.rb
~~~

The tests use Minitest. If your Ruby installation does not include it, run `gem install minitest`.

[MIT license](LICENSE)
