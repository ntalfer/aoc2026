defmodule D04Test do
  use ExUnit.Case

  test "p1 example" do
    assert D04.p1("test/d04_example.txt") == 16
  end

  test "p1" do
    assert D04.p1("test/d04.txt") == 7947
  end

  test "p2" do
    assert D04.p2("test/d04.txt") == 1759
  end
end
