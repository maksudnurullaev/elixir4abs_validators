defmodule Elixir4absValidatorsWeb.AuthController do
  use Phoenix.Controller, formats: [:html]
  import Plug.Conn

  def new(conn, _params) do
    render(conn, :new, error: false)
  end

  def delete(conn, _params) do
    conn
    |> clear_session()
    |> redirect(to: "/lock")
  end

  def create(conn, %{"password" => password}) do
    today = NaiveDateTime.local_now() |> NaiveDateTime.to_date() |> Calendar.strftime("%Y%m%d")
    inspection = "Password is #{today} for today and #{password} for password."
    IO.puts(inspection)

    if password == today do
      return_to = get_session(conn, :return_to) || "/"

      conn
      |> delete_session(:return_to)
      |> put_session(:authenticated, true)
      |> redirect(to: return_to)
    else
      render(conn, :new, error: true)
    end
  end
end
