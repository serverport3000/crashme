defmodule CrashmeTest do
  use ExUnit.Case
  doctest Crashme

  test "greets the world" do
    assert Crashme.hello() == :world
  end
end
