defmodule Pessoas.PessoaTest do
  use ExUnit.Case
  alias Pessoas.Pessoa
  doctest Pessoas.Pessoa

  test "nome_completo/1" do
    joao = %Pessoa{nome: "João", sobrenome: "Carvalho"}
    assert joao |> Pessoa.nome_completo() == "João Carvalho"
  end

  test "nome_completo/1 com monômios" do
    madonna = %Pessoa{nome: "Madonna"}
    assert madonna |> Pessoa.nome_completo() == "Madonna"
  end

  test "idade/1" do
    idade = %Pessoa{data_nascimento: ~D[1994-09-01]}

    assert idade |> Pessoa.idade() == {:ok, 32.27}
  end
end
