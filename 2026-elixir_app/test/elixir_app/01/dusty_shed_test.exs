defmodule ElixirApp.DustyShedTest do
  use ExUnit.Case, async: true
  use FlowAssertions

  alias ElixirApp.DustyShed
  alias ElixirApp.FileFixtures

  setup do
    raw_input = FileFixtures.content("01/dusty_shed.txt")

    %{raw_input: raw_input}
  end

  describe "" do
  end

  describe "result" do
    setup do
      raw_input = FileFixtures.content("01/unknown")
      %{raw_input: raw_input}
    end

  end
end
