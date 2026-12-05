defmodule D04 do
  def p1(file) do
    file
    |> parse()
    |> Enum.map(&min_period/1)
    |> Enum.sum()
  end

  def p2(file) do
    file
    |> parse_p2()
    |> Enum.map(&min_period/1)
    |> Enum.sum()
  end

  # smallest p such that every residue class mod p holds at most one known color
  defp min_period(chars) do
    indexed = Enum.with_index(chars)
    Enum.find(1..length(chars), &valid_period?(indexed, &1))
  end

  defp valid_period?(indexed, p) do
    Enum.reduce_while(indexed, %{}, fn
      {?\?, _i}, seen ->
        {:cont, seen}

      {c, i}, seen ->
        case Map.fetch(seen, rem(i, p)) do
          :error -> {:cont, Map.put(seen, rem(i, p), c)}
          {:ok, ^c} -> {:cont, seen}
          {:ok, _other} -> {:halt, :conflict}
        end
    end) != :conflict
  end

  defp parse(file) do
    file
    |> File.read!()
    |> String.split("\n", trim: true)
    |> Enum.map(&to_charlist/1)
  end

  defp parse_p2(file) do
    [
      file
      |> File.read!()
      |> String.replace("\n", "")
      |> to_charlist()
    ]
  end
end
