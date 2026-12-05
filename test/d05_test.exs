defmodule D05Test do
  use ExUnit.Case

  test "p1 example" do
    assert D05.p1("[9] [*9] [/2] [1->9] [oct] [bksp]") == 4268
  end

  test "p1" do
    assert D05.p1("[*5] [*6] [1] [oct] [0->8] [bksp] [7] [/3] [1->9]") == 17893
  end

  test "p2 example" do
    assert D05.p2("[9] [*9] [/2] [1->9] [oct] [bksp]") == 35_332_647
  end

  test "p2" do
    assert D05.p2("[*5] [*6] [1] [oct] [0->8] [bksp] [7] [/3] [1->9]") == 45_651_060
  end
end
