defmodule ElixirApp.DustyShedTest do
  use ExUnit.Case, async: true
  use FlowAssertions

  use AssertHelpers

  alias ElixirApp.DustyShed
  alias ElixirApp.FileFixtures

  setup do
    raw_input = FileFixtures.content("01/dusty_shed_example.txt")

    %{raw_input: parse_input(raw_input)}
  end

  def parse_input(raw_input) do
    raw_input
    |> String.split("\n")
    |> Enum.reject(&(&1 == ""))
    |> Enum.map(&String.to_integer(&1))
  end

  describe ".sort_by_most_common" do
    test "retuns a list of ids", %{raw_input: raw_input} do

      expected = [43, 45, 55, 57, 76, 78]
      result = DustyShed.sort_by_most_common(raw_input)

      assert_lists_equal Enum.sort(expected), Enum.sort(result)
    end
  end

  describe ".multiply_most_common_ids" do
    test "retuns a multiplication of top 3", %{raw_input: raw_input} do
      expected = 186_276
      result = DustyShed.multiply_most_common_ids(raw_input, 3)

      assert result == expected
    end
  end

  describe ".multiply_lest_common_ids" do
    test "retuns a multiplication of bottom 3", %{raw_input: raw_input} do
      expected = 193_050
      result = DustyShed.multiply_lest_common_ids(raw_input, 3)

      assert result == expected
    end
  end

  describe "result" do
    setup do
      raw_input = FileFixtures.content("01/dusty_shed.txt")
      %{raw_input: parse_input(raw_input)}
    end

    test "retuns a multiplication of top 3", %{raw_input: raw_input} do
      expected = 138_371_296
      result = DustyShed.multiply_most_common_ids(raw_input, 3)

      assert result == expected
    end

    test "retuns a multiplication of bottom 3", %{raw_input: raw_input} do
      expected = 445_611_491
      result = DustyShed.multiply_lest_common_ids(raw_input, 3)

      assert result == expected
    end
  end
end
