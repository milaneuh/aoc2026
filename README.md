# Advent of Code 2026 (Elixir)

Solutions for [Advent of Code 2026](https://adventofcode.com/2026) in Elixir.

## Structure

- `lib/aoc2026/day_XX.ex` — Day `XX` solution (`part1/1`, `part2/1`)
- `test/aoc2026/day_XX_test.exs` — ExUnit tests with puzzle examples
- `inputs/day_XX.txt` — Puzzle input (gitignored)

## Usage

Generate files for a new day:

```sh
mix aoc.gen 1
```

Paste your puzzle input into `inputs/day_01.txt`, add the example to `test/aoc2026/day_01_test.exs`, and run tests:

```sh
mix test
# or a single day
mix test test/aoc2026/day_01_test.exs
```

Run a day's solution against your puzzle input:

```sh
mix aoc 1      # run both parts
mix aoc 1 1    # run part 1 only
mix aoc 1 2    # run part 2 only
```
