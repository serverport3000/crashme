defmodule Crashme do
  @moduledoc """
  Documentation for `Crashme`.
  """

  @doc """
  Hello world.

  ## Examples

      iex> Crashme.hello()
      :world

  """
  def hello do
    :world
  end

  def start_demo do
    parent = self()

    1..100_000
    |> Enum.each(fn i ->
      spawn(fn -> send(parent, {:ok, "Number: #{i} -> I am alive"}) end)
    end)

    receive_loop(100_000)
  end

  defp receive_loop(0) do
    IO.puts("demo done all process are alive now")
  end

  defp receive_loop(n) do
    receive do
      {:ok, _message} ->
        # IO.puts(message)
        receive_loop(n - 1)
    end
  end
end
