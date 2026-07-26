defmodule DictionaryTest do
  use ExUnit.Case
  doctest Dictionary

  test "get_words returns a non-empty list of words" do
    words = Dictionary.get_words()

    assert is_list(words)
    assert length(words) > 0
    assert Enum.all?(words, &is_binary/1)
  end
end
