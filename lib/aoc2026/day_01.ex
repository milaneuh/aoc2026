defmodule Aoc2026.Day01 do
  @moduledoc false

  def part1(input) do
    input
    |> parse()
    |> then(fn _data -> :todo end)
  end

  def part2(input) do
    input
    |> parse()
    |> then(fn _data -> :todo end)
  end

  defp parse(input) do
    Aoc2026.lines(input)
  end
end
