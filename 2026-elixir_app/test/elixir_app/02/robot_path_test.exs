defmodule ElixirApp.RobotPathTest do
  use ExUnit.Case, async: true
  use FlowAssertions

  use AssertHelpers

  alias ElixirApp.RobotPath
  alias ElixirApp.FileFixtures

  setup do
    %{waypoints: "roygbv"}
  end

  describe ".path_length" do
    test "retuns total travelled distance", %{waypoints: waypoints} do
      assert 16 == RobotPath.path_length("obbvb", waypoints)
      assert 11 == RobotPath.path_length("roygbv", waypoints)
      assert 30 == RobotPath.path_length("vbgyor", waypoints)
      assert 35 == RobotPath.path_length("vvvvvv", waypoints)
    end
  end

  describe ".max_path_length" do
    test "retuns maximum possible travelled distance", %{waypoints: waypoints} do
      assert 32 == RobotPath.max_path_length("rybryb", waypoints)
      assert 33 == RobotPath.max_path_length("vrvbvg", waypoints)
      assert 55 == RobotPath.max_path_length("groovyyoyo", waypoints)
      assert 103 == RobotPath.max_path_length("roygbvroygbvroygbv", waypoints)
    end
  end

  describe "result" do
    setup do
      raw_input = FileFixtures.content("02/robot_path.txt")
      %{raw_input: raw_input, waypoints: "roygbv"}
    end

    test "retuns total travelled distance", %{raw_input: raw_input, waypoints: waypoints} do
      assert 3798 == RobotPath.path_length(raw_input, waypoints)
    end

    test "retuns max total travelled distance", %{raw_input: raw_input, waypoints: waypoints} do
      assert 6313 == RobotPath.max_path_length(raw_input, waypoints)
    end
  end
end
