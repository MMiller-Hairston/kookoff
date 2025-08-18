defmodule ContestServerWeb.ContestController do
  use ContestServerWeb, :controller

  alias ContestServer.Contests

  action_fallback ContestServerWeb.FallbackController

  def index(conn, _params) do
    contests = Contests.list_contests()
    render(conn, :index, contests: contests)
  end

  def show(conn, %{"id" => id}) do
    case Contests.get_contest(id) do
      nil ->
        conn
        |> put_status(:not_found)
        |> put_view(json: ContestServerWeb.ErrorJSON)
        |> render(:"404")

      contest ->
        render(conn, :show, contest: contest)
    end
  end
end
