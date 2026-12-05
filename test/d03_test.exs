defmodule D03Test do
  use ExUnit.Case

  test "p1 example" do
    assert D03.p1("test/d03_example.txt") == 5
  end

  test "p1" do
    assert D03.p1("test/d03.txt") == 290
  end

  test "p2 example" do
    # the 5 axis-aligned squares plus the tilted one through the edge midpoints
    assert D03.p2("test/d03_example.txt") == 6
  end

  test "p2" do
    assert D03.p2("test/d03.txt") == 1115
  end
end
