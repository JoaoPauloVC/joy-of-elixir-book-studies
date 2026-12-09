defmodule Pessoas.Idade do
  import Plug.Conn
  alias Pessoas.Pessoa

  def init(options), do: options

  def call(%Plug.Conn{params: %{"idade" => idade}} = conn, _opts) do
    resultado =
      %Pessoa{data_nascimento: idade |> Date.from_iso8601!()}
      |> Pessoa.idade()
      |> IO.inspect(label: "Retorno resultado")

    case resultado do
      {:ok, idade} ->
        conn
        |> put_resp_content_type("text/plain")
        |> send_resp(200, "Sua idade é #{idade} anos")

      {:error, :data_invalida} ->
        conn
        |> put_resp_content_type("text/plain")
        |> send_resp(200, "TIPO DE DATA INVALIDO")
    end
  end
end
