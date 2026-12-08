defmodule PessoasTest do
  use ExUnit.Case
  doctest Pessoas

  test "greets the world" do
    assert Pessoas.hello() == :world
  end
end
