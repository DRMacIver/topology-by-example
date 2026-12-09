/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Order.Fin.Basic
public import Mathlib.Data.Set.Defs

/-!
# Staircases

For a point `c` and a set `C` of a type `T`, `stair c C n` is the set of tuples
`v : Fin (n + 1) → T` for which some index `k` has `v j = c` for every `j < k` and `v j ∈ C` for
every `j > k`; the coordinate `v k` itself is arbitrary.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.TreeLike.SmallDisplacement

/-- The staircase of `c` and `C` in `T ^ (n + 1)`: tuples equal to `c` before some index `k`
and lying in `C` after it. -/
def stair {T : Type*} (c : T) (C : Set T) (n : ℕ) : Set (Fin (n + 1) → T) :=
  {v | ∃ k : Fin (n + 1), (∀ j, j < k → v j = c) ∧ ∀ j, k < j → v j ∈ C}

end TopologyByExample.TreeLike.SmallDisplacement
