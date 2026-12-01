defmodule D01 do
  def p1(file) do
    solve(file, fn {_, v1}, {_, v2} -> v1 > v2 end)
  end

  def p2(file) do
    solve(file, fn {_, v1}, {_, v2} -> v1 < v2 end)
  end

  defp solve(file, sorter) do
    file
    |> File.read!()
    |> String.split("\n")
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort(sorter)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {k, _}, acc -> k * acc end)
  end
end
