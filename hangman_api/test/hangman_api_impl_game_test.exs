defmodule HangmanApiImplGameTest do
  use ExUnit.Case
  doctest HangmanApi

  alias HangmanApi.Impl.Game

  test "new game returns structure" do
    game = Game.new_game()
    assert game.turns_left == 7
    assert game.game_state == :initializing
    assert is_list(game.letters)
    assert is_map(game.used)
  end

  test "new game returns correct word letters" do
    word = "test"
    game = Game.new_game(word)
    assert game.letters == ["t", "e", "s", "t"]
  end

  test "make_move returns same game and tally when game is won or lost" do
    for state <- [:won, :lost] do
      game = %Game{game_state: state}
      {game_after_move, tally} = Game.make_move(game, "a")
      assert game_after_move == game
      assert tally.game_state == state
    end
  end

  test "make_move returns already_used when letter has been used" do
    game = %Game{game_state: :good_guess, used: MapSet.new(["a"])}
    {game_after_move, tally} = Game.make_move(game, "a")
    assert game_after_move.game_state == :already_used
    assert tally.game_state == :already_used
  end

  test "make_move returns updated game and tally when letter is new" do
    game = %Game{game_state: :good_guess, letters: ["a", "b", "c"], used: MapSet.new()}
    {game_after_move, tally} = Game.make_move(game, "a")
    assert game_after_move.game_state == :good_guess
    assert MapSet.member?(game_after_move.used, "a")
    assert tally.game_state == :good_guess
  end

  test "make_move returns updated game and tally when letter is correct" do
    game = %Game{game_state: :good_guess, letters: ["a", "b", "c"], used: MapSet.new()}
    {game_after_move, tally} = Game.make_move(game, "a")
    assert game_after_move.game_state == :good_guess
    assert MapSet.member?(game_after_move.used, "a")
    assert tally.game_state == :good_guess
  end

  test "make_move returns updated game and tally when letter is incorrect" do
    game = %Game{game_state: :good_guess, letters: ["a", "b", "c"], used: MapSet.new()}
    {game_after_move, tally} = Game.make_move(game, "d")
    assert game_after_move.game_state == :bad_guess
    assert MapSet.member?(game_after_move.used, "d")
    assert tally.game_state == :bad_guess
  end

  test "make_move returns lost when turns_left reaches 0" do
    game = %Game{game_state: :good_guess, turns_left: 1, letters: ["a", "b", "c"], used: MapSet.new()}
    {game_after_move, tally} = Game.make_move(game, "d")
    assert game_after_move.game_state == :lost
    assert game_after_move.turns_left == 0
    assert tally.game_state == :lost
  end

  test "make_move returns won when all letters are guessed" do
    game = %Game{game_state: :good_guess, letters: ["a", "b"], used: MapSet.new(["a"])}
    {game_after_move, tally} = Game.make_move(game, "b")
    assert game_after_move.game_state == :won
    assert MapSet.member?(game_after_move.used, "b")
    assert tally.game_state == :won
  end

  test "make_move is case insensitive" do
    game = %Game{game_state: :good_guess, letters: ["a", "b"], used: MapSet.new()}
    {game_after_move, tally} = Game.make_move(game, "A")
    assert game_after_move.game_state == :good_guess
    assert MapSet.member?(game_after_move.used, "a")
    assert tally.game_state == :good_guess
  end

  test "make_move returns correct tally structure" do
    game = %Game{game_state: :good_guess, turns_left: 5, letters: ["a", "b"], used: MapSet.new(["a"])}
    {_, tally} = Game.make_move(game, "b")
    assert tally.turns_left == 5
    assert tally.game_state == :won
    assert tally.letters == ["a", "b"]
  end
end
