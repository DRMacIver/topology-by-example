/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Specialization
import Mathlib.Tactic.TypeStar

/-!
# Initial chains above every minimal point

Allow several minimal points, each followed by a long, unbranched interval.
We require that the interval have no additional predecessors.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample

/-- An initial chain of length `k + 2` over each minimal point, with no
other branches entering or leaving it before its last point. -/
@[expose] def InitialChains (Y : Type*) [TopologicalSpace Y] (k : ℕ) : Prop :=
  ∀ b : Y, (∀ w : Y, w ⤳ b → w = b) →
    ∃ f : Fin (k + 2) → Y, f 0 = b ∧ (∀ i j, f i ⤳ f j ↔ i ≤ j) ∧
      (∀ y, b ⤳ y → (∃ i, f i = y) ∨ ∀ i, f i ⤳ y) ∧
      ∀ i y, y ⤳ f i → ∃ j, f j = y

end TopologyByExample
