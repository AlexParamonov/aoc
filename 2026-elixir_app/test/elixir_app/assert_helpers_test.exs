defmodule AssertHelpersTest do
  use ExUnit.Case, async: true
  use AssertHelpers

  test "asserts lists with the same values regardless of order" do
    assert_lists_equal([2, 1], [1, 2])
  end

  test "fails when list values differ" do
    assert_raise ExUnit.AssertionError, fn ->
      assert_lists_equal([1, 1], [1, 2])
    end
  end
end
