# Spanish Currency Converter

A Ruby utility that writes monetary amounts in Spanish, including cents. It was developed for Kikoya in 2020 by Diego Hernández.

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

Pass the amount as a string with a period before the cents, followed by the singular and plural currency names. Negative amounts are rejected.

## Run the tests

From the repository root, run:

~~~powershell
ruby .\test\number_to_letter_test.rb
~~~

The tests use Minitest. If your Ruby installation does not include it, run `gem install minitest`.

[MIT license](LICENSE)
