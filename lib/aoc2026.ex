defmodule Aoc2026 do
  @moduledoc """
  Helpers for running Advent of Code 2026 solutions.
  """

  @doc """
  Pads a day number to two digits (e.g. `1 -> "01"`).
  """
  def pad(day) when is_integer(day) and day in 1..25 do
    day
    |> Integer.to_string()
    |> String.pad_leading(2, "0")
  end

  @doc """
  Returns the module name for a given day (e.g. `1 -> Aoc2026.Day01`).
  """
  def day_module(day) do
    Module.concat(__MODULE__, "Day#{pad(day)}")
  end

  @doc """
  Returns the input file path for a given day (e.g. `1 -> "inputs/day_01.txt"`).
  """
  def input_path(day) do
    Path.join(["inputs", "day_#{pad(day)}.txt"])
  end

  @doc """
  Reads the raw puzzle input for a given day.
  """
  def read_input!(day) do
    day
    |> input_path()
    |> File.read!()
  end

  @doc """
  Splits input into non-empty lines, handling both LF and CRLF line endings.
  """
  def lines(input) when is_binary(input) do
    String.split(input, ~r/\r?\n/, trim: true)
  end
end
