defmodule ElixirApp.RobotPath do
  def path_length(program, waypoints) do
    path_length = String.length(waypoints)

    waypoints =
      waypoints
      |> String.codepoints()
      |> Stream.cycle()

    {_, total_distance} =
      program
      |> String.trim()
      |> String.codepoints()
      |> Enum.reduce({0, 0}, fn waypoint, {current_position, total_distance} ->
        {next_position, distance_travelled} = move(waypoints, current_position, waypoint)
        # dbg("next_position: #{next_position}, distance_travelled: #{distance_travelled}")
        {rem(next_position, path_length), total_distance + distance_travelled}
      end)

    total_distance
  end

  def max_path_length(program, waypoints) do
    waypoints = String.codepoints(waypoints)
    path_length = length(waypoints)

    waypoint_positions = waypoints |> Enum.with_index() |> Map.new()

    frequencies =
      program
      |> String.trim()
      |> String.codepoints()
      |> Enum.frequencies()

    [start | rest] = waypoints

    farthest_waypoints = [start] ++ Enum.reverse(rest)

    {_, total_distance} =
      Enum.reduce(farthest_waypoints, {0, 0}, fn waypoint, {current_position, total_distance} ->
        case Map.fetch(frequencies, waypoint) do
          :error ->
            {current_position, total_distance}

          {:ok, count} ->
            next_position = Map.fetch!(waypoint_positions, waypoint)
            distance_to_waypoint = forward_distance(current_position, next_position, path_length)
            distance_for_repeats = (count - 1) * path_length

            {next_position, total_distance + distance_to_waypoint + distance_for_repeats}
        end
      end)

    total_distance
  end

  defp forward_distance(current_position, target_position, path_length) do
    rem(target_position - current_position - 1 + path_length, path_length) + 1
  end

  defp move(waypoints, current_position, waypoint) do
    index =
      waypoints
      |> Stream.drop(current_position + 1)
      |> Enum.find_index(&(&1 == waypoint))

    distance = index + 1
    {current_position + distance, distance}

    # {backwards, forwards} = Enum.split(waypoints, current_position)
    # dbg(["current_position: #{current_position}, waypoint: #{waypoint}, waypoints: #{waypoints}"])

    # [
    #   forwards
    #   |> Enum.drop(1)
    #   |> Enum.find_index(&(&1 == waypoint))

    #   # backwards
    #   # |> Enum.reverse
    #   # |> Enum.find_index(&(&1 == waypoint))
    # ]
    # |> Enum.filter(&(&1 != nil))
    # |> Enum.map(fn index ->
    #   {current_position + index + 1, index + 1}

    # end)
    # |> Enum.min_by(fn {_, distance} -> distance end)
  end
end
