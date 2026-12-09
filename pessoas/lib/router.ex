defmodule Pessoas.Router do
  use Plug.Router

  plug(:match)
  plug(:dispatch)

  get("hello/:name", to: Pessoas.Hello)
  get("goodbye/:name", to: Pessoas.Goodbye)
  get("age/:idade", to: Pessoas.Idade)

  match _ do
    send_resp(conn, 404, "Parece que não tem nada por aqui =/")
  end
end
