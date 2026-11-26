defmodule Pessoa do
  defstruct nome: nil, sobrenome: nil, data_nascimento: nil, localizacao: "casa"

  def nome_completo(%Pessoa{nome: nome, sobrenome: sobrenome}) do
    "#{nome} #{sobrenome}"
  end

  def idade(%Pessoa{data_nascimento: %Date{} = data_nascimento}) do
    dias = Date.diff(Date.utc_today(), data_nascimento)
    {:ok, dias / 365.25}
  end

  def idade(%Pessoa{data_nascimento: _data_nascimento}) do
    {:error, :data_invalida}
  end

  def alternar_localizacao(%Pessoa{localizacao: "fora"} = pessoa) do
    pessoa |> escolher_localizacao("casa")
  end

  def alternar_localizacao(%Pessoa{localizacao: "casa"} = pessoa) do
    pessoa |> escolher_localizacao("fora")
  end

  defp escolher_localizacao(%Pessoa{} = pessoa, localizacao) do
    %Pessoa{pessoa | localizacao: localizacao}
  end

  defimpl Inspect, for: Pessoa do
    def inspect(
          %Pessoa{
            nome: nome,
            sobrenome: sobrenome,
            localizacao: localizacao
          },
          _
        ) do
      "Pessoa[#{nome} #{sobrenome}, #{localizacao}] criada"
    end
  end
end
