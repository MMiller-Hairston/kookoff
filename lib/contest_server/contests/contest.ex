defmodule ContestServer.Contests.Contest do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "contests" do
    field :state, :string
    field :description, :string
    field :prompt, :string
    field :start_time, :utc_datetime
    field :winner_id, :binary

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(contest, attrs) do
    contest
    |> cast(attrs, [:prompt, :description, :start_time, :state, :winner_id])
    |> validate_required([:prompt, :description, :start_time, :state, :winner_id])
  end
end
