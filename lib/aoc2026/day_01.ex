defmodule Aoc2026.Day01 do
  @moduledoc false

  def part1(input) do
    input
    |> String.split(~r/\r?\n/, trim: true)
    |> Enum.group_by(fn x -> x end)
    |> Map.to_list()
    |> Enum.sort(fn {_, x}, {_, y} -> length(x) >= length(y) end)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {x, _}, acc -> acc * String.to_integer(x)  end)
  end

  def part2(input) do
    input
    |> String.split(~r/\r?\n/, trim: true)
    |> Enum.group_by(fn x -> x end)
    |> Map.to_list()
    |> Enum.sort(fn {_, x}, {_, y} -> length(x) < length(y) end)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {x, _}, acc -> acc * String.to_integer(x)  end)
  end

end
