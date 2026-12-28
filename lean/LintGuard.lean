/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

/-!
# The `lake lint` driver

Passes its arguments to `tools/lean_lint_guard.py`, which refuses lints of the whole library and
hands the others to Batteries' `runLinter`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

/-- Run the guard from `lean/`, where `lake lint` starts its driver. -/
public def main (args : List String) : IO UInt32 := do
  let guard ← IO.Process.spawn
    { cmd := "python3", args := #["../tools/lean_lint_guard.py"] ++ args }
  guard.wait
