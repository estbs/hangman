defmodule Type do
  @moduledoc """
  Documentation for `Type`.
  """

  @type state :: :initializing | :won | :lost | :good_guess | :bad_guess | :already_used
  @opaque game :: HangmanApi.Impl.Game.t()
  @type tally :: %{
    turns_left: integer,
    game_state: state,
    letters: list(String.t()),
    used: list(String.t()),
  }
end
