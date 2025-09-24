require 'minitest/autorun'
require_relative 'scrabble_score'

class ScrabbleScoreTest < Minitest::Test
  def test_lowercase_letter
    # skip
    actual = ScrabbleScore.score('a')
    expected = 1
    assert_equal expected, actual
  end

  def test_uppercase_letter
    skip
    actual = ScrabbleScore.score('A')
    expected = 1
    assert_equal expected, actual
  end

  def test_valuable_letter
    skip
    actual = ScrabbleScore.score('f')
    expected = 4
    assert_equal expected, actual
  end

  def test_short_word
    skip
    actual = ScrabbleScore.score('at')
    expected = 2
    assert_equal expected, actual
  end

  def test_short_valuable_word
    skip
    actual = ScrabbleScore.score('zoo')
    expected = 12
    assert_equal expected, actual
  end

  def test_medium_word
    skip
    actual = ScrabbleScore.score('street')
    expected = 6
    assert_equal expected, actual
  end

  def test_medium_valuable_word
    skip
    actual = ScrabbleScore.score('quirky')
    expected = 22
    assert_equal expected, actual
  end

  def test_long_mixed_case_word
    skip
    actual = ScrabbleScore.score('OxyphenButazone')
    expected = 41
    assert_equal expected, actual
  end

  def test_english_like_word
    skip
    actual = ScrabbleScore.score('pinata')
    expected = 8
    assert_equal expected, actual
  end

  def test_empty_input
    skip
    actual = ScrabbleScore.score('')
    expected = 0
    assert_equal expected, actual
  end

  def test_entire_alphabet_available
    skip
    actual = ScrabbleScore.score('abcdefghijklmnopqrstuvwxyz')
    expected = 87
    assert_equal expected, actual
  end
end
