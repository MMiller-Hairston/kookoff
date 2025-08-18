defmodule ContestServerWeb.ContestControllerTest do
  use ContestServerWeb.ConnCase

  setup %{conn: conn} do
    {:ok, conn: put_req_header(conn, "accept", "application/json")}
  end

  describe "index" do
    test "lists all contests", %{conn: conn} do
      conn = get(conn, ~p"/api/contests")
      assert json_response(conn, 200)["data"] == []
    end
  end
end
