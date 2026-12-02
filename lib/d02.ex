defmodule D02 do
  @wp Enum.with_index(~c"roygbv")
  @wp_count Enum.count(@wp)

  def p1(program) do
    program
    |> Enum.reduce({0, 0}, &travel/2)
    |> elem(1)
  end

  def p2(program) do
    freq = Enum.frequencies(program)

    ~c"rvbgyo"
    |> Enum.reduce([], fn char, acc ->
      count = Map.get(freq, char, 0)
      [acc | List.duplicate(char, count)]
    end)
    |> List.flatten()
    |> p1()
  end

  defp travel(next_char, {curr_pos, dist}) do
    {_, next_pos} = List.keyfind(@wp, next_char, 0)

    d =
      if(curr_pos == next_pos) do
        6
      else
        rem(next_pos - curr_pos + @wp_count, @wp_count)
      end

    {next_pos, dist + d}
  end
end
