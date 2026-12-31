/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Refinements

/-!
# Weakly locally compact shrinking spaces are locally relatively compact

For any point `x`, every point `y ∈ closure {x}` has a compact neighbourhood `U y ⊆ K y`.
Shrinking the open cover `{ (closure {x})ᶜ } ∪ { U y : y ∈ closure {x} }` yields an open set
covering `x` whose closure lies inside some `U y ⊆ K y`, hence is compact.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every weakly locally compact shrinking space is locally relatively compact. -/
theorem locallyRelativelyCompactSpace_of_weaklyLocallyCompactSpace_of_shrinkingSpace
    [WeaklyLocallyCompactSpace X] [ShrinkingSpace X] : LocallyRelativelyCompactSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have hK (y : closure ({x} : Set X)) :
      ∃ U K : Set X, IsOpen U ∧ y.val ∈ U ∧ IsCompact K ∧ U ⊆ K := by
    obtain ⟨K, hKc, hKnhd⟩ := exists_compact_mem_nhds y.val
    obtain ⟨U, hUK, hUo, hyU⟩ := mem_nhds_iff.mp hKnhd
    exact ⟨U, K, hUo, hyU, hKc, hUK⟩
  choose U K hUo hyU hKc hUK using hK
  let 𝒰 : Set (Set X) := insert (closure ({x} : Set X))ᶜ (range U)
  obtain ⟨W, hW, hcov⟩ := ShrinkingSpace.shrink 𝒰
    (by rintro u (rfl | ⟨y, rfl⟩); exacts [isClosed_closure.isOpen_compl, hUo y])
    (eq_univ_of_forall fun z ↦ by
      by_cases hz : z ∈ closure ({x} : Set X)
      · exact mem_sUnion.mpr ⟨U ⟨z, hz⟩, Or.inr ⟨⟨z, hz⟩, rfl⟩, hyU ⟨z, hz⟩⟩
      · exact mem_sUnion.mpr ⟨_, Or.inl rfl, hz⟩)
  obtain ⟨u, hu, hxu⟩ := hcov x
  rcases hu with rfl | ⟨y, rfl⟩
  · exact False.elim ((hW _ (Or.inl rfl)).2 (subset_closure hxu) (subset_closure (mem_singleton x)))
  · refine ⟨W (U y), (hW _ (Or.inr ⟨y, rfl⟩)).1, hxu, (hKc y).of_isClosed_subset
      isClosed_closure ((hW _ (Or.inr ⟨y, rfl⟩)).2.trans (hUK y))⟩

end TopologyByExample
