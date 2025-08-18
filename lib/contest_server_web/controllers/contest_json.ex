defmodule ContestServerWeb.ContestJSON do
  alias ContestServer.Contests.Contest

  @doc """
  Renders a list of contests.
  """
  def index(%{contests: contests}) do
    %{data: for(contest <- contests, do: data(contest))}
  end

  @doc """
  Renders a single contest.
  """
  def show(%{contest: contest}) do
    %{data: data(contest)}
  end

  defp data(%Contest{} = contest) do
    %{
      id: contest.id,
      prompt: contest.prompt,
      description: contest.description,
      start_time: contest.start_time,
      state: contest.state,
      winner_id: contest.winner_id
    }
  end
end
