defmodule Mix.Tasks.Aoc.Gen do
  @shortdoc "Generate solution, test, and input files for a day"
  @moduledoc """
  Generates the solution module, ExUnit test file, and empty input file for a day.

  ## Usage

      mix aoc.gen <day>

  ## Example

      mix aoc.gen 1
  """

  use Mix.Task

  @impl Mix.Task
  def run([day_str]) do
    day = parse_day!(day_str)
    padded = Aoc2026.pad(day)

    solution_path = Path.join(["lib", "aoc2026", "day_#{padded}.ex"])
    test_path = Path.join(["test", "aoc2026", "day_#{padded}_test.exs"])
    input_path = Aoc2026.input_path(day)

    create_if_missing(solution_path, solution_template(padded))
    create_if_missing(test_path, test_template(padded))
    create_if_missing(input_path, "")
  end

  def run(_) do
    Mix.raise("Usage: mix aoc.gen <day>")
  end

  defp parse_day!(str) do
    case Integer.parse(str) do
      {day, ""} when day in 1..25 -> day
      _ -> Mix.raise("Day must be an integer between 1 and 25, got: #{inspect(str)}")
    end
  end

  defp create_if_missing(path, content) do
    if File.exists?(path) do
      Mix.shell().info("* skipping #{path} (already exists)")
    else
      path |> Path.dirname() |> File.mkdir_p!()
      File.write!(path, content)
      Mix.shell().info("* creating #{path}")
    end
  end

  defp solution_template(padded) do
    """
    defmodule Aoc2026.Day#{padded} do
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
    """
  end

  defp test_template(padded) do
    """
    defmodule Aoc2026.Day#{padded}Test do
      use ExUnit.Case, async: true

      alias Aoc2026.Day#{padded}

      @example \"\"\"
      \"\"\"

      test "part 1 example" do
        assert Day#{padded}.part1(@example) == :todo
      end

      test "part 2 example" do
        assert Day#{padded}.part2(@example) == :todo
      end
    end
    """
  end
end
