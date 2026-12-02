defmodule AssertHelpers do
  import ExUnit.Assertions

  defmacro __using__(_opts) do
    quote do
      import AssertHelpers
    end
  end

  def assert_lists_equal(actual, expected) do
    sorted_actual = Enum.sort(actual)
    sorted_expected = Enum.sort(expected)

    assert sorted_actual == sorted_expected,
           """
           Lists do not match (ignoring order):
           left:  #{inspect(sorted_actual, charlists: :as_lists)}
           right: #{inspect(sorted_expected, charlists: :as_lists)}
           """
  end
end
