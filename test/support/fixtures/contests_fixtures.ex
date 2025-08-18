defmodule ContestServer.ContestsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `ContestServer.Contests` context.
  """

  @doc """
  Generate a contest.
  """
  def contest_fixture(attrs \\ %{}) do
    {:ok, contest} =
      attrs
      |> Enum.into(%{
        description: "some description",
        prompt: "some prompt",
        start_time: ~U[2025-08-16 18:44:00Z],
        state: "some state",
        winner_id: "some winner_id"
      })
      |> ContestServer.Contests.create_contest()

    contest
  end
end
