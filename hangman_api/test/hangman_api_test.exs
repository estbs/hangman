defmodule HangmanApiTest do
  use ExUnit.Case
  doctest HangmanApi

  test "greets the world" do
    assert is_map(HangmanApi.new_game()) == true
  end
end
