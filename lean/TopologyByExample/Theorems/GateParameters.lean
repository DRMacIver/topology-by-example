/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.NNReal.Lemmas

/-!
# Nonnegative parameter sequences

The coordinate bounds in the gate construction vary over the countable
product of nonnegative real half-lines, with the product topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open scoped NNReal

namespace TopologyByExample.Gate

/-- Sequences of nonnegative real parameters. -/
abbrev Parameters := ℕ → ℝ≥0

end TopologyByExample.Gate
