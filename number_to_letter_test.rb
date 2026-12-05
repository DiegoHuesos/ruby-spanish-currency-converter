require 'minitest/autorun'
require_relative 'NumberToLetter'

class NumberToLetterTest < Minitest::Test
  def setup
    @converter = NumToLetter.new
  end

  def test_zero_whole_amount_and_leading_zeros
    assert_equal 'CERO PESOS', pesos('0')
    assert_equal 'QUINIENTOS PESOS', pesos('500')
    assert_equal 'UN PESO', pesos('00001')
  end

  def test_custom_currency_labels
    assert_equal 'UN DÓLAR', @converter.DigitToLetterPesos('1', 'DÓLAR', 'DÓLARES')
    assert_equal 'DOS DÓLARES', @converter.DigitToLetterPesos('2', 'DÓLAR', 'DÓLARES')
  end

  def test_cents
    assert_equal 'UN PESO CON UN CENTAVO', pesos('1.01')
    assert_equal 'OCHO PESOS CON DIEZ CENTAVOS', pesos('8.1')
    assert_equal 'DOCE PESOS CON CINCUENTA CENTAVOS', pesos('12.50')
    assert_equal 'NUEVE PESOS', pesos('9.00')
    assert_equal 'CERO PESOS CON CINCUENTA CENTAVOS', pesos('.50')
  end

  def test_thousands_and_millions
    assert_equal 'QUINIENTOS MIL PESOS', pesos('500,000')
    assert_equal pesos('500000'), pesos('500,000')
    assert_equal 'UN MILLÓN DE PESOS', pesos('1000000')
  end

  def test_rejects_missing_amount
    error = assert_raises(RuntimeError) { pesos(nil) }
    assert_match(/valor nulo/, error.message)
    error = assert_raises(RuntimeError) { pesos('') }
    assert_match(/cadena vacía/, error.message)
  end

  def test_rejects_multiple_decimal_separators
    error = assert_raises(RuntimeError) { pesos('1.2.3') }
    assert_match(/más de un punto/, error.message)
  end

  def test_rejects_malformed_amounts
    ['abc', '   ', '12abc', '50,00', '1..', '1.', '.'].each do |input|
      assert_raises(ArgumentError, input.inspect) { pesos(input) }
    end
  end

  def test_rejects_more_than_two_decimal_places
    assert_raises(ArgumentError) { pesos('12.345') }
  end

  def test_ignores_surrounding_whitespace
    assert_equal 'DOCE PESOS CON CINCUENTA CENTAVOS', pesos("  12.50\n")
  end

  def test_custom_fractional_precision_and_units
    assert_equal 'DOCE PESOS CON TRESCIENTAS CUARENTA Y CINCO MILÉSIMAS',
                 @converter.DigitToLetterPesos('12.345', 'PESO', 'PESOS',
                   decimal_places: 3, fraction_singular: 'MILÉSIMA',
                   fraction_plural: 'MILÉSIMAS', feminine_fraction: true)
    assert_equal 'UN PESO CON UN MILÉSIMO', pesos('1.001', decimal_places: 3)
    assert_equal 'UN PESO CON CIEN MILÉSIMOS', pesos('1.1', decimal_places: 3)
    assert_equal 'UN PESO CON CINCO DÉCIMOS', pesos('1.5', decimal_places: 1)
    assert_equal 'UN PESO', pesos('1.000', decimal_places: 3)
  end

  def test_rejects_amounts_outside_the_configured_precision
    assert_equal 'DOCE PESOS', pesos('12', decimal_places: 0)
    assert_raises(ArgumentError) { pesos('12.0', decimal_places: 0) }
    assert_raises(ArgumentError) { pesos('12.50', decimal_places: 1) }
    assert_raises(ArgumentError) { pesos('12.3456', decimal_places: 3) }
    assert_raises(ArgumentError) { pesos('12', decimal_places: 4) }
  end

  def test_rejects_negative_amounts
    ['-12.50', ' -0.01', "\u221212.50"].each do |input|
      assert_raises(ArgumentError) { pesos(input) }
    end
  end

  def test_three_digit_helper_takes_digits_in_reverse_order
    cases = {
      '0' => 'CERO',
      '01' => 'DIEZ',
      '001' => 'CIEN',
      '111' => 'CIENTO ONCE',
      '005' => 'QUINIENTOS',
      '427' => 'SETECIENTOS VEINTICUATRO',
      '999' => 'NOVECIENTOS NOVENTA Y NUEVE'
    }

    cases.each do |input, expected|
      assert_equal expected, @converter.ThreeDigitsToLetter(input), "reversed input: #{input}"
    end
  end

  private

  def pesos(amount, **options)
    @converter.DigitToLetterPesos(amount, 'PESO', 'PESOS', **options)
  end
end
