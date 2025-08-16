defmodule ContestServer.Repo do
  use Ecto.Repo,
    otp_app: :contest_server,
    adapter: Ecto.Adapters.Postgres
end
