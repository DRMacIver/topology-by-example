/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Specialization
import Mathlib.Tactic.TypeStar

/-!
# Initial chains in the specialization order

We use long initial chains to distinguish factors of a product.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample

/-- A chain of length `k + 2` whose points generalize all remaining points. -/
@[expose] def InitialChain (Y : Type*) [TopologicalSpace Y] (k : ℕ) : Prop :=
  ∃ f : Fin (k + 2) → Y, (∀ i j, f i ⤳ f j ↔ i ≤ j) ∧
    ∀ y, (∃ i, f i = y) ∨ ∀ i, f i ⤳ y

end TopologyByExample
