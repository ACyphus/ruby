require 'minitest/autorun'
require_relative 'resistor_color_trio'

class ResistorColorTrioTest < Minitest::Test
  def test_orange_and_orange_and_black
    # skip
    assert_equal "Resistor value: 33 ohms", ResistorColorTrio.new(%w[orange orange black]).label
  end

  def test_blue_and_grey_and_brown
    skip
    assert_equal "Resistor value: 680 ohms", ResistorColorTrio.new(%w[blue grey brown]).label
  end

  def test_red_and_black_and_red
    skip
    assert_equal "Resistor value: 2 kiloohms", ResistorColorTrio.new(%w[red black red]).label
  end

  def test_green_and_brown_and_orange
    skip
    assert_equal "Resistor value: 51 kiloohms", ResistorColorTrio.new(%w[green brown orange]).label
  end

  def test_yellow_and_violet_and_yellow
    skip
    assert_equal "Resistor value: 470 kiloohms", ResistorColorTrio.new(%w[yellow violet yellow]).label
  end

  def test_blue_and_violet_and_blue
    skip
    assert_equal "Resistor value: 67 megaohms", ResistorColorTrio.new(%w[blue violet blue]).label
  end

  def test_minimum_possible_value
    skip
    assert_equal "Resistor value: 0 ohms", ResistorColorTrio.new(%w[black black black]).label
  end

  def test_maximum_possible_value
    skip
    assert_equal "Resistor value: 99 gigaohms", ResistorColorTrio.new(%w[white white white]).label
  end

  def test_first_two_colors_make_an_invalid_octal_number
    skip
    assert_equal "Resistor value: 8 ohms", ResistorColorTrio.new(%w[black grey black]).label
  end

  def test_ignore_extra_colors
    skip
    assert_equal "Resistor value: 650 kiloohms", ResistorColorTrio.new(%w[blue green yellow orange]).label
  end
end
