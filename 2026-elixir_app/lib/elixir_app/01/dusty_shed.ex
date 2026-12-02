defmodule ElixirApp.DustyShed do
  def sort_by_most_common(ids) do
    ids
    |> count_frequency
    |> Enum.sort_by(fn {_, frequency} ->
      frequency
    end, :desc)
    |> Enum.map(fn {id, _} -> id end)
  end

  def multiply_most_common_ids(ids, limit) do
    sort_by_most_common(ids)
    |> Enum.take(limit)
    |> Enum.reduce(&*/2)
  end

  def multiply_lest_common_ids(ids, limit) do
    sort_by_most_common(ids)
    |> Enum.reverse
    |> Enum.take(limit)
    |> Enum.reduce(&*/2)
  end

  defp count_frequency(input) do
    input
    |> Enum.reduce(%{}, fn id, acc ->
      Map.update(acc, id, 1, &(&1 + 1))
    end)
  end
end
