defmodule HangmanApi do
  @moduledoc """
  Documentation for `HangmanApi`.
  """

  alias HangmanApi.Impl.Game
  alias HangmanApi.Type

  @type state :: :initializing | :won | :lost | :good_guess | :bad_guess | :already_used
  @opaque game :: Type.game()
  @type tally :: Type.tally()

  @spec new_game() :: game
  defdelegate new_game(), to: Game

  @spec make_move(game, String.t()) :: { game, tally}
  defdelegate make_move(game, letter), to: Game
end
