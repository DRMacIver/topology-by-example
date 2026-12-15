/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.UltrafilterCorkscrewTree

/-!
# A strongly connected Urysohn space of cardinality above `2 ^ 𝔠` (TBE-OP-8887)

The ultrafilter corkscrew tree over a discrete space `B` is Urysohn and strongly connected, and
it contains a copy of `B`. Taking for `B` the discrete space on `Set (Set ℝ)`, of cardinality
`2 ^ 2 ^ 𝔠`, gives a space of cardinality above `2 ^ 𝔠` by Cantor's theorem.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8887

open OpenProblems.FrontierMined

/-- TBE-OP-8887: some strongly connected Urysohn space has cardinality above `2 ^ 𝔠`. -/
theorem curated100Frontier8887 : Curated100Frontier8887 := by
  let : TopologicalSpace (Set (Set ℝ)) := ⊥
  have : DiscreteTopology (Set (Set ℝ)) := ⟨rfl⟩
  refine ⟨UltrafilterCorkscrewTree (Set (Set ℝ)), inferInstance,
    UltrafilterCorkscrewTree.stronglyConnectedSpace, UltrafilterCorkscrewTree.t25Space, ?_⟩
  intro hle
  have hB : #(Set (Set ℝ)) ≤ #(UltrafilterCorkscrewTree (Set (Set ℝ))) :=
    mk_le_of_injective UltrafilterCorkscrewTree.base_injective
  rw [mk_set, mk_set, mk_real] at hB
  exact (cantor (2 ^ 𝔠)).not_ge (hB.trans hle)

end TopologyByExample.OpenProblems.Solutions.TbeOp8887
