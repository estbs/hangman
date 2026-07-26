defmodule Dictionary do
  @moduledoc """
  Documentation for `Dictionary`.
  """

  def random_word do
    get_words()
    |> Enum.random()
  end

  def get_words do
    "../assets/words.txt"
    |> Path.expand(__DIR__)
    |> File.read!()
    |> String.split("\n", trim: true)
  end
end
