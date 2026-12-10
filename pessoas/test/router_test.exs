defmodule Pessoas.RouterTest do
  use ExUnit.Case
  import Plug.Test

  @opts Pessoas.Router.init([])

  test "returns 'Joao, OLA do projeto Pessoas!!'" do
    conn = conn(:get, "/hello/Joao")

    conn = Pessoas.Router.call(conn, @opts)

    assert conn.state == :sent
    assert conn.status == 200
    assert conn.resp_body == "Joao, OLA do projeto Pessoas!!"
  end
end
