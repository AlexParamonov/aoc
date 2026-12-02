# test/test_helper.exs
default_fun = Inspect.Opts.default_inspect_fun()

Inspect.Opts.default_inspect_fun(fn term, opts ->
  default_fun.(term, %{opts | charlists: :as_lists})
end)

ExUnit.start()
