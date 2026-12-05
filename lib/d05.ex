defmodule D05 do
  def p1(input) do
    instructions = parse(input)

    1..3
    |> Enum.map(&with_n_instructions(&1, instructions))
    |> Enum.reduce(&MapSet.union/2)
    |> Enum.sum()
  end

  @max 9999

  def p2(input) do
    instructions = parse(input)
    reach(MapSet.new([0]), MapSet.new([0]), instructions)
  end

  defp reach(seen, frontier, instructions) do
    new =
      for x <- frontier,
          i <- instructions,
          y = i.(x),
          y <= @max,
          not MapSet.member?(seen, y),
          into: MapSet.new(),
          do: y

    if MapSet.size(new) == 0 do
      Enum.sum(seen)
    else
      reach(MapSet.union(seen, new), new, instructions)
    end
  end

  defp parse(input) do
    input
    |> String.split(["[", "]", " "], trim: true)
    |> Enum.map(fn
      "oct" ->
        &oct/1

      "bksp" ->
        &div(&1, 10)

      "*" <> n ->
        &(&1 * String.to_integer(n))

      "/" <> n ->
        &div(&1, String.to_integer(n))

      <<a, "-", ">", b>> ->
        &replace(&1, <<a>>, <<b>>)

      n ->
        &(&1 * 10 + String.to_integer(n))
    end)
  end

  defp oct(x) do
    x
    |> Integer.to_string(8)
    |> String.to_integer()
  end

  def replace(x, a, b) do
    "#{x}"
    |> String.replace(a, b)
    |> String.to_integer()
  end

  defp with_n_instructions(0, _), do: MapSet.new([0])

  defp with_n_instructions(n, instructions) do
    for x <- with_n_instructions(n - 1, instructions),
        i <- instructions,
        into: MapSet.new(),
        do: i.(x)
  end
end
