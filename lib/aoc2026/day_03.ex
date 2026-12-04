defmodule Aoc2026.Day03 do
  @moduledoc false

  def part1(input) do
    lines = String.split(input, ~r/\r?\n/, trim: true)
    h = length(lines)
    w = String.length(hd(lines))
    trees = parse(lines)

    for s <- 1..(min(h, w) - 1)//1,
        r <- 0..(h - 1 - s)//1,
        c <- 0..(w - 1 - s)//1,
        {r, c} in trees and {r, c + s} in trees and
          {r + s, c} in trees and {r + s, c + s} in trees,
        reduce: 0 do
      acc -> acc + 1
    end
  end

  def part2(input) do
    input |> then(fn _data -> :todo end)
  end

  defp parse(lines) do
    for {line, r} <- Enum.with_index(lines),
        {?#, c} <- Enum.with_index(String.to_charlist(line)),
        into: MapSet.new(),
        do: {r, c}
  end
end
