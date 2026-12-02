defmodule Aoc2026.Day01Test do
  use ExUnit.Case, async: true

  alias Aoc2026.Day01

  @example """
  57
  57
  55
  57
  76
  78
  57
  45
  43
  78
  43
  76
  43
  78
  57
  45
  57
  76
  43
  43
  76
  """

  test "part 1 example" do
    assert Day01.part1(@example) == :todo
  end

  test "part 2 example" do
    assert Day01.part2(@example) == :todo
  end
end
