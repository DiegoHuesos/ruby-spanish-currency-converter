# Spanish Currency Converter

A Ruby utility that writes monetary amounts in Spanish, including cents. It was developed for Kikoya in 2020 by Diego Hernández.

## Run from the terminal

Requires Ruby and uses only the standard runtime. From the repository root, run:

~~~sh
ruby NumberToLetter.rb
~~~

At the `c:` prompt, type `12.50` and press Enter. The converter prints `DOCE PESOS CON CINCUENTA CENTAVOS`. Type `x` and press Enter to exit.

## Call it from Ruby

~~~ruby
require_relative 'NumberToLetter'

converter = NumToLetter.new
puts converter.DigitToLetterPesos('12.50', 'PESO', 'PESOS')
puts converter.DigitToLetterPesos('1', 'DÓLAR', 'DÓLARES')
~~~

Pass the amount as a string with a period before the cents, followed by the singular and plural currency names. Negative amounts are rejected.

[MIT license](LICENSE)
