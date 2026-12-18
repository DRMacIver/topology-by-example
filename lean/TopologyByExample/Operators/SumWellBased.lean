/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.RadialMore
import Mathlib.Tactic.TypeStar

/-!
# Well-ordered neighbourhood bases on disjoint sums

The two open embeddings transport the neighbourhood filters of the summands
to the neighbourhood filters of their images.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Topology

namespace TopologyByExample.RadialMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A disjoint sum is well-based exactly when both summands are. -/
theorem wellBased_sum_iff : WellBased (X ⊕ Y) ↔ WellBased X ∧ WellBased Y := by
  constructor
  · intro h
    exact ⟨embedding (IsEmbedding.inl (Y := Y)), embedding (IsEmbedding.inr (X := X))⟩
  rintro ⟨hx, hy⟩
  constructor
  rintro (x | y)
  · rw [← IsOpenEmbedding.inl.map_nhds_eq]
    exact (hx.out x).map _
  rw [← IsOpenEmbedding.inr.map_nhds_eq]
  exact (hy.out y).map _

end TopologyByExample.RadialMore
