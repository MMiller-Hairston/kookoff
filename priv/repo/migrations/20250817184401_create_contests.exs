defmodule ContestServer.Repo.Migrations.CreateContests do
  use Ecto.Migration

  def change do
    create table(:contests, primary_key: false) do
      add :id, :binary_id, primary_key: true
      add :prompt, :string
      add :description, :text
      add :start_time, :utc_datetime
      add :state, :string
      add :winner_id, :binary

      timestamps(type: :utc_datetime)
    end
  end
end
