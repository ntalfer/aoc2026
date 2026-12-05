defmodule D03 do
  def p1(file) do
    trees = parse(file)

    # xs of the trees in each row, sorted ascending
    rows =
      trees
      |> Enum.group_by(fn {_x, y} -> y end, fn {x, _y} -> x end)

    # each top edge {x1, y}-{x2, y} (x1 < x2) fixes k, so only the bottom edge is checked
    for {y, xs} <- rows,
        x1 <- xs,
        x2 <- xs,
        x1 < x2,
        k = x2 - x1,
        MapSet.member?(trees, {x1, y + k}),
        MapSet.member?(trees, {x2, y + k}),
        reduce: 0 do
      acc -> acc + 1
    end
  end

  def p2(file) do
    trees = parse(file)
    list = MapSet.to_list(trees)

    # every square is found once per directed edge (4 times), rotating 90° the same way
    total =
      for {x1, y1} = a <- list,
          {x2, y2} = b <- list,
          a != b,
          dx = x2 - x1,
          dy = y2 - y1,
          MapSet.member?(trees, {x2 - dy, y2 + dx}),
          MapSet.member?(trees, {x1 - dy, y1 + dx}),
          reduce: 0 do
        acc -> acc + 1
      end

    div(total, 4)
  end

  defp parse(file) do
    file
    |> File.read!()
    |> String.split("\n")
    |> Enum.with_index()
    |> Enum.flat_map(fn {line, y} ->
      line
      |> to_charlist()
      |> Enum.with_index()
      |> Enum.filter(fn {char, _} -> char == ?# end)
      |> Enum.map(fn {_, x} -> {x, y} end)
    end)
    |> MapSet.new()
  end
end
