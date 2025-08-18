defmodule ContestServer.ContestsTest do
  use ContestServer.DataCase

  alias ContestServer.Contests

  describe "contests" do
    alias ContestServer.Contests.Contest

    import ContestServer.ContestsFixtures

    @invalid_attrs %{state: nil, description: nil, prompt: nil, start_time: nil, winner_id: nil}

    test "list_contests/0 returns all contests" do
      contest = contest_fixture()
      assert Contests.list_contests() == [contest]
    end

    test "get_contest/1 returns the contest with given id" do
      contest = contest_fixture()
      assert Contests.get_contest(contest.id) == contest
    end

    test "create_contest/1 with valid data creates a contest" do
      valid_attrs = %{
        state: "some state",
        description: "some description",
        prompt: "some prompt",
        start_time: ~U[2025-08-16 18:44:00Z],
        winner_id: "some winner_id"
      }

      assert {:ok, %Contest{} = contest} = Contests.create_contest(valid_attrs)
      assert contest.state == "some state"
      assert contest.description == "some description"
      assert contest.prompt == "some prompt"
      assert contest.start_time == ~U[2025-08-16 18:44:00Z]
      assert contest.winner_id == "some winner_id"
    end

    test "create_contest/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Contests.create_contest(@invalid_attrs)
    end

    test "update_contest/2 with valid data updates the contest" do
      contest = contest_fixture()

      update_attrs = %{
        state: "some updated state",
        description: "some updated description",
        prompt: "some updated prompt",
        start_time: ~U[2025-08-17 18:44:00Z],
        winner_id: "some updated winner_id"
      }

      assert {:ok, %Contest{} = contest} = Contests.update_contest(contest, update_attrs)
      assert contest.state == "some updated state"
      assert contest.description == "some updated description"
      assert contest.prompt == "some updated prompt"
      assert contest.start_time == ~U[2025-08-17 18:44:00Z]
      assert contest.winner_id == "some updated winner_id"
    end

    test "update_contest/2 with invalid data returns error changeset" do
      contest = contest_fixture()
      assert {:error, %Ecto.Changeset{}} = Contests.update_contest(contest, @invalid_attrs)
      assert contest == Contests.get_contest(contest.id)
    end

    test "delete_contest/1 deletes the contest" do
      contest = contest_fixture()
      assert {:ok, %Contest{}} = Contests.delete_contest(contest)
    end

    test "change_contest/1 returns a contest changeset" do
      contest = contest_fixture()
      assert %Ecto.Changeset{} = Contests.change_contest(contest)
    end
  end
end
