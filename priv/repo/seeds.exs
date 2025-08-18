# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     ContestServer.Repo.insert!(%ContestServer.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.

ContestServer.Repo.insert!(%ContestServer.Contests.Contest{
  description: "one",
  prompt: "one",
  start_time: ~U[2025-08-18T00:04:33Z],
  state: "pending",
  winner_id: nil
})

ContestServer.Repo.insert!(%ContestServer.Contests.Contest{
  description: "two",
  prompt: "two",
  start_time: ~U[2025-08-18T00:04:33Z],
  state: "open",
  winner_id: nil
})

ContestServer.Repo.insert!(%ContestServer.Contests.Contest{
  description: "three",
  prompt: "three",
  start_time: ~U[2025-08-18T00:04:33Z],
  state: "voting",
  winner_id: nil
})

ContestServer.Repo.insert!(%ContestServer.Contests.Contest{
  description: "four",
  prompt: "four",
  start_time: ~U[2025-08-18T00:04:33Z],
  state: "complete",
  winner_id: nil
})
