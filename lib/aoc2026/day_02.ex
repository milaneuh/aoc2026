defmodule Aoc2026.Day02 do
  @moduledoc false

  def part1(input) do
    input
    |> String.trim()
    |> String.split("", trim: true)
    |> Enum.reduce({0,0}, fn
        t, {c, acc} ->
        {
        number_from_letter(t),
        acc + Integer.mod(number_from_letter(t) - c - 1, 6) + 1
        }
        end)
|>then(fn {_, acc} -> acc end)
  end

  def number_from_letter("r"), do: 0
  def number_from_letter("o"), do: 1
  def number_from_letter("y"), do: 2
  def number_from_letter("g"), do: 3
  def number_from_letter("b"), do: 4
  def number_from_letter("v"), do: 5

  def part2(input) do
    letters = input |> String.trim() |> String.split("", trim: true)
    freqs = Enum.frequencies_by(letters, &number_from_letter/1)

    {_c, total, _freqs} =
      Enum.reduce(1..length(letters), {0, 0, freqs}, fn _, {c, acc, freqs} ->
        t = best(c, freqs)
        {t, acc + Integer.mod(t - c - 1, 6) + 1, Map.update!(freqs, t, &(&1 - 1))}
      end)

    total
  end
  defp best(c, freqs) do
    freqs
    |> Enum.filter(fn {_t, n} -> n > 0 end)
    |> Enum.max_by(fn {t, _n} -> Integer.mod(t - c - 1, 6) + 1 end)
    |> elem(0)
  end
end
