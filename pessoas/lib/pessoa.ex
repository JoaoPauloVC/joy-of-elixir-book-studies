defmodule Pessoas.Pessoa do
  defstruct nome: nil,
            sobrenome: nil,
            data_nascimento: nil,
            localizacao: "casa"

  @doc """
    Une o nome e sobrenome de uma Pessoa.
    Se a Pessoa tiver só nome, este é exibido.

    ## Examples

      iex> alias Pessoas.Pessoa
      iex> joao = %Pessoa{nome: "João", sobrenome: "Carvalho"}
      iex> joao |> Pessoa.nome_completo()
      "João Carvalho"

      iex> alias Pessoas.Pessoa
      iex> madonna = %Pessoa{nome: "Madonna"}
      iex> madonna |> Pessoa.nome_completo()
      "Madonna"

  """
  def nome_completo(%__MODULE__{nome: nome, sobrenome: nil}) do
    "#{nome}"
  end

  def nome_completo(%__MODULE__{nome: nome, sobrenome: sobrenome}) do
    "#{nome} #{sobrenome}"
  end

  def idade(%__MODULE__{data_nascimento: %Date{} = data_nascimento}) do
    dias = Date.diff(Date.utc_today(), data_nascimento)
    {:ok, (dias / 365.25) |> Float.round(2)}
  end

  def idade(%__MODULE__{data_nascimento: _data_nascimento}) do
    {:error, :data_invalida}
  end

  def alternar_localizacao(%__MODULE__{localizacao: "fora"} = pessoa) do
    pessoa |> escolher_localizacao("casa")
  end

  def alternar_localizacao(%__MODULE__{localizacao: "casa"} = pessoa) do
    pessoa |> escolher_localizacao("fora")
  end

  defp escolher_localizacao(%__MODULE__{} = pessoa, localizacao) do
    %__MODULE__{pessoa | localizacao: localizacao}
  end

  defimpl Inspect do
    def inspect(
          %{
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
