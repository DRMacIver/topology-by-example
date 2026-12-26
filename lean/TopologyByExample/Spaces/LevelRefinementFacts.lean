/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinementCovers
public import TopologyByExample.Theorems.SparseTwin062
public import TopologyByExample.Theorems.Connectedness

/-!
# Closures and discrete kernels in ideal expansions

The closure formula for ideal expansions specialises to unchanged
closures on finitely many levels. A finite core and a small remainder
give a closed discrete kernel for every neighbourhood assignment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement

variable {Y : Type} [TopologicalSpace Y] {h : Y → ℕ}

/-- A new closure point is exactly a point at which all original open neighbourhoods
have nonsmall intersection with the set. -/
theorem closure_iff {A : Set (Space h)} {p : Space h} :
    p ∈ closure A ↔ p ∈ A ∨ ∀ U : Set Y, IsOpen U → p.val ∈ U →
      ¬Small h (U ∩ Space.val '' A) := by
  constructor
  · intro hp
    refine or_iff_not_imp_left.mpr fun hn U ho hu hs ↦ ?_
    have hm : p.val ∉ Space.val '' A := by
      rintro ⟨x, hx, he⟩
      exact hn (Space.ext he ▸ hx)
    obtain ⟨q, hq, ha⟩ := mem_closure_iff.mp hp _ (isOpen_sdiff ho hs)
      (show p.val ∈ U \ _ from ⟨hu, fun h ↦ hm h.2⟩)
    exact hq.2 ⟨hq.1, mem_image_of_mem _ ha⟩
  rintro (hp | hp)
  · exact subset_closure hp
  rw [mem_closure_iff]
  intro V hv hx
  obtain ⟨U, ho, hu, S, hs, _, ht⟩ := isOpen_iff.mp hv p hx
  obtain ⟨_, ⟨ho', q, hq, rfl⟩, hy⟩ := not_subset.mp
    (show ¬U ∩ Space.val '' A ⊆ S from fun h ↦ hp U ho hu (hs.mono h))
  exact ⟨q, ht ⟨ho', hy⟩, hq⟩

/-- On a set meeting finitely many levels, even its closure in the full space is unchanged. -/
theorem closure_bounded [T1Space Y] {A : Set Y} (ha : (h '' A).Finite) :
    closure ((Space.val : Space h → Y) ⁻¹' A) = Space.val ⁻¹' closure A := by
  refine Subset.antisymm (continuous_val.closure_preimage_subset A) ?_
  intro p hp
  rw [mem_closure_iff]
  intro V hv hx
  obtain ⟨U, ho, hu, S, hs, hn, ht⟩ := isOpen_iff.mp hv p hx
  obtain ⟨y, ⟨hy, hy'⟩, ha'⟩ := mem_closure_iff.mp hp _
    (ho.sdiff (hs.finite_inter ha).isClosed) ⟨hu, fun h ↦ hn h.1⟩
  exact ⟨⟨y⟩, ht ⟨hy, fun h ↦ hy' ⟨h, ha'⟩⟩, ha'⟩

/-- Use the finitely many selected centres and all remaining points as a closed discrete kernel. -/
theorem dSpace [CompactSpace Y] : VanDouwenDSpace (Space h) := by
  classical
  intro N hn
  have hcov : univ ⊆ ⋃₀ range N :=
    fun x _ ↦ mem_sUnion.mpr ⟨N x, mem_range_self x, (hn x).1⟩
  obtain ⟨F, hf, hfin, hs⟩ := reduce_cover compact_image_univ
    (by rintro _ ⟨x, rfl⟩; exact (hn x).2) hcov
  choose c hc using fun U : F ↦ hf U.property
  have : Finite F := hfin
  let D := Space.val '' range c ∪ Space.val '' ((univ : Set (Space h)) \ ⋃₀ F)
  have hd : Small h D := (small_of_finite ((finite_range c).image _)).union hs
  refine ⟨_, hd.isClosed, hd.isDiscrete, eq_univ_of_forall fun x ↦ ?_⟩
  by_cases hx : x ∈ ⋃₀ F
  · obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    let a : F := ⟨U, hu⟩
    exact mem_iUnion₂.mpr ⟨c a, .inl (mem_image_of_mem _ (mem_range_self _)), (hc a).symm ▸ hx⟩
  exact mem_iUnion₂.mpr ⟨x, .inr ⟨x, ⟨trivial, hx⟩, rfl⟩, (hn x).1⟩

/-- Original clopen separators survive the refinement. -/
theorem totallySeparated [TotallySeparatedSpace Y] : TotallySeparatedSpace (Space h) :=
  totallySeparatedSpace_of_injective continuous_val (equiv h).injective

end TopologyByExample.LevelRefinement
