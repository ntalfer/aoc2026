defmodule D01Test do
  use ExUnit.Case

  test "p1" do
    assert D01.p1("test/d01.txt") == 36_376_469
  end

  test "p2" do
    assert D01.p2("test/d01.txt") == 284_762_202
  end
end
