defmodule Mix.Tasks.Aoc do
  @shortdoc "Run an Advent of Code 2026 day's solution"
  @moduledoc """
  Runs an Advent of Code 2026 solution against its puzzle input.

  ## Usage

      mix aoc <day> [part]

  ## Examples

      mix aoc 1        # run both parts for day 1
      mix aoc 1 1      # run part 1 for day 1
      mix aoc 1 2      # run part 2 for day 1
  """

  use Mix.Task

  @impl Mix.Task
  def run(args) do
    Mix.Task.run("app.start")

    {day, parts} = parse_args!(args)
    module = Aoc2026.day_module(day)

    unless Code.ensure_loaded?(module) do
      Mix.raise("Module #{inspect(module)} not found. Generate it first with: mix aoc.gen #{day}")
    end

    path = Aoc2026.input_path(day)

    input =
      case File.read(path) do
        {:ok, content} -> content
        {:error, reason} -> Mix.raise("Could not read #{path}: #{:file.format_error(reason)}")
      end

    Enum.each(parts, fn part ->
      fun = String.to_existing_atom("part#{part}")
      {time_us, result} = :timer.tc(module, fun, [input])

      Mix.shell().info(
        "Day #{Aoc2026.pad(day)} - Part #{part}: #{inspect(result)} (#{format_time(time_us)})"
      )
    end)
  end

  defp parse_args!([day_str]) do
    {parse_day!(day_str), [1, 2]}
  end

  defp parse_args!([day_str, part_str]) do
    {parse_day!(day_str), [parse_part!(part_str)]}
  end

  defp parse_args!(_) do
    Mix.raise("Usage: mix aoc <day> [1|2]")
  end

  defp parse_day!(str) do
    case Integer.parse(str) do
      {day, ""} when day in 1..25 -> day
      _ -> Mix.raise("Day must be an integer between 1 and 25, got: #{inspect(str)}")
    end
  end

  defp parse_part!(str) do
    case Integer.parse(str) do
      {part, ""} when part in [1, 2] -> part
      _ -> Mix.raise("Part must be 1 or 2, got: #{inspect(str)}")
    end
  end

  defp format_time(us) when us < 1_000, do: "#{us} µs"
  defp format_time(us) when us < 1_000_000, do: "#{Float.round(us / 1_000, 2)} ms"
  defp format_time(us), do: "#{Float.round(us / 1_000_000, 2)} s"
end
