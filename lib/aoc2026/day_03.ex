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
    lines = String.split(input, ~r/\r?\n/, trim: true)
    trees = parse(lines)
    list = Enum.to_list(trees)

    for {row, col} <- list,
        {b_row, b_col} <- list,
        step_row = b_row - row,
        step_col = b_col - col,
        step_row >= 1 and step_col >= 0,
        {row + step_row + step_col, col + step_col - step_row} in trees,
        {row + step_col, col - step_row} in trees,
        reduce: 0 do
      acc -> acc + 1
    end
  end

  defp parse(lines) do
    for {line, r} <- Enum.with_index(lines),
        {?#, c} <- Enum.with_index(String.to_charlist(line)),
        into: MapSet.new(),
        do: {r, c}
  end
end
