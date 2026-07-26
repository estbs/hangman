defmodule HangmanApi.Impl.Game do
  @moduledoc """
  Documentation for `HangmanApi.Impl.Game`.
  """

  alias HangmanApi.Type

  @type t :: %__MODULE__{
    turns_left: integer,
    game_state: Type.state(),
    letters: list(String.t()),
    used: MapSet.t(String.t()),
  }

  defstruct(
    turns_left: 7,
    game_state: :initializing,
    letters: [],
    used: MapSet.new()
  )

  @spec new_game() :: t
  def new_game do
    new_game(Dictionary.random_word())
  end

  @spec new_game(String.t()) :: t
  def new_game(word) do
    %__MODULE__{
      letters: String.codepoints(word),
    }
  end

  @spec make_move(t, String.t()) :: { t, Type.tally() }
  def make_move(game = %{ game_state: state }, _letter)
  when state in [:won, :lost] do
    return_with_tally(game)
  end

  @spec make_move(t, String.t()) :: { t, Type.tally() }
  def make_move(game, guess) do
    letter = String.downcase(guess)
    accept_move(game, letter, MapSet.member?(game.used, letter))
    |> return_with_tally()
  end

  defp accept_move(game, _letter, _already_used? = true) do
    %{ game | game_state: :already_used }
  end

  defp accept_move(game, letter, _already_used?) do
    %{ game | used: MapSet.put(game.used, letter) }
    |> score_guess(letter, Enum.member?(game.letters, letter))
  end

  defp score_guess(game, _letter, _is_correct? = true) do
    %{ game | game_state: maybe_won(game) }
  end

  defp score_guess(game, _letter, _is_correct?) do
    new_state = maybe_lost(%{ game | turns_left: game.turns_left - 1 })
    %{ game | game_state: new_state, turns_left: game.turns_left - 1 }
  end

  defp maybe_lost(game) do
    if game.turns_left == 0 do
      :lost
    else
      :bad_guess
    end
  end

  defp maybe_won(game) do
    MapSet.new(game.letters)
    |> MapSet.subset?(game.used)
    |> case do
      true -> :won
      false -> :good_guess
    end
  end

  defp return_with_tally(game) do
    { game, tally(game) }
  end

  defp tally(game) do
    %{
      turns_left: game.turns_left,
      game_state: game.game_state,
      letters: revealed_letters(game),
      used: MapSet.to_list(game.used),
    }
  end

  defp revealed_letters(game) do
    game.letters
    |> Enum.map(fn letter ->
      if MapSet.member?(game.used, letter) do
        letter
      else
        "_"
      end
    end)
  end
end
