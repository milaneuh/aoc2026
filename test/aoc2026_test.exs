defmodule Aoc2026Test do
  use ExUnit.Case, async: true

  test "pads single-digit days" do
    assert Aoc2026.pad(1) == "01"
    assert Aoc2026.pad(12) == "12"
  end

  test "builds day module names" do
    assert Aoc2026.day_module(1) == Aoc2026.Day01
    assert Aoc2026.day_module(12) == Aoc2026.Day12
  end

  test "builds input paths" do
    assert Aoc2026.input_path(1) == "inputs/day_01.txt"
  end

  test "splits lines trimming empty entries" do
    assert Aoc2026.lines("a\nb\r\n\nc\n") == ["a", "b", "c"]
  end
end
