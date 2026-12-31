/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RelativeClosedPoints
public import TopologyByExample.Theorems.PointwiseCountableType

/-!
# Shrinking at a compact set of countable outer character

Suppose every point specialises to a closed point. In a collectionwise
Hausdorff space a compact set of countable outer character can be
separated from a closed set missing its closure. Otherwise the outer
base produces a closed discrete set that cannot be separated from the
compact set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X] [CollectionwiseHausdorffSpace X]
  (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X))

include pts

/-- Compactness combines the separations of individual pairs of points. -/
theorem separate_compact_of_closedPoints {x : X} {K : Set X} (hk : IsCompact K)
    (hd : Disjoint (closure {x}) (closure K)) : SeparatedNhds {x} K := by
  rw [separatedNhds_iff_disjoint, hk.disjoint_nhdsSet_right]
  intro y hy
  have hs := separate_of_closedPoints pts
    (hd.mono_right (closure_mono (singleton_subset_iff.mpr hy)))
  simpa only [nhdsSet_singleton] using hs.disjoint_nhdsSet

/-- A closed discrete set can be expanded along with a closed
specialisation outside it. -/
private theorem separate_discrete {x : X} {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D)
    (hx : Disjoint (closure {x}) D) : SeparatedNhds {x} D := by
  obtain ⟨p, hp, hpc⟩ := pts x
  let E := D ∪ {p}
  have hdE : IsDiscrete E := hd.union subsingleton_singleton.isDiscrete hc hpc
  obtain ⟨U, ho, hm, hdis⟩ := expand E (hc.union hpc) hdE
  let i : E := ⟨p, Or.inr rfl⟩
  refine ⟨U i, (closure (U i))ᶜ, ho i, isClosed_closure.isOpen_compl,
    singleton_subset_iff.mpr ((specializes_iff_mem_closure.mpr hp).mem_open (ho i) (hm i)),
    ?_, disjoint_compl_right.mono_left subset_closure⟩
  intro y hy hyu
  let j : E := ⟨y, Or.inl hy⟩
  have hji : j ≠ i := fun he ↦ disjoint_left.mp hx hp
    ((show y = p from congrArg Subtype.val he) ▸ hy)
  exact disjoint_left.mp ((hdis hji).closure_right (ho j)) (hm j) hyu

/-- The closures of a decreasing outer base of a compact set eventually
miss each closed set disjoint from its closure. -/
theorem separate_of_outer_character {K F : Set X} (hk : IsCompact K)
    (hb : (𝓝ˢ K).IsCountablyGenerated) (hf : IsClosed F) (hd : Disjoint (closure K) F) :
    SeparatedNhds K F := by
  classical
  obtain ⟨B, ho, hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  by_contra hn
  have hex (n : ℕ) : ∃ p ∈ F, IsClosed ({p} : Set X) ∧ p ∈ closure (B n) := by
    have hne : ¬ F ⊆ (closure (B n))ᶜ := fun h ↦ hn
      ⟨B n, _, (ho n).1, isClosed_closure.isOpen_compl, (ho n).2, h,
        disjoint_compl_right.mono_left subset_closure⟩
    obtain ⟨x, hx, hx'⟩ := not_subset.mp hne
    obtain ⟨p, hp, hpc⟩ := pts x
    have he := specializes_iff_mem_closure.mpr hp
    exact ⟨p, he.mem_closed hf hx, hpc, he.mem_closed isClosed_closure (not_not.mp hx')⟩
  choose y hy hclosed hb' using hex
  have hs : range y ⊆ F := range_subset_iff.mpr hy
  have hcd : IsClosed (range y) ∧ IsDiscrete (range y) := by
    apply isClosed_and_isDiscrete_iff_forall_not_accPt.mpr
    intro x hx
    have hxf := closure_minimal hs hf hx.clusterPt.mem_closure
    obtain ⟨U, V, hu, hv, hxU, hKV, hdUV⟩ := separate_compact_of_closedPoints pts hk
      (hd.symm.mono_left (closure_minimal (singleton_subset_iff.mpr hxf) hf))
    obtain ⟨N, hN⟩ := hh.mem_iff.mp (hv.mem_nhdsSet.mpr hKV)
    let A := ⋃ n ∈ Finset.range N, ({y n} : Set X) \ {x}
    have ha : IsClosed A := by
      refine isClosed_biUnion_finset fun n _ ↦ ?_
      by_cases he : y n = x
      · simp [he]
      rw [sdiff_eq_left.mpr (disjoint_singleton.mpr he)]
      exact hclosed n
    have hxa : x ∉ A := by simp [A]
    obtain ⟨_, ⟨⟨hyU, hyA⟩, n, rfl⟩, hne⟩ := accPt_iff_nhds.mp hx _
      ((hu.sdiff ha).mem_nhds ⟨hxU rfl, hxa⟩)
    have hle : N ≤ n := le_of_not_gt fun h ↦ hyA
      (mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr h, rfl, hne⟩)
    exact disjoint_left.mp (hdUV.closure_right hu) hyU
      (closure_mono ((hh.antitone hle).trans hN) (hb' n))
  have hsep : SeparatedNhds K (range y) := by
    rw [separatedNhds_iff_disjoint, hk.disjoint_nhdsSet_left]
    intro x hx
    have hd' := hd.mono (closure_mono (singleton_subset_iff.mpr hx)) hs
    simpa only [nhdsSet_singleton] using
      (separate_discrete pts hcd.1 hcd.2 hd').disjoint_nhdsSet
  obtain ⟨U, V, hu, hv, hKU, hyV, hUV⟩ := hsep
  obtain ⟨n, hn⟩ := hh.mem_iff.mp (hu.mem_nhdsSet.mpr hKU)
  exact disjoint_left.mp (hUV.closure_left hv) (closure_mono hn (hb' n))
    (hyV (mem_range_self n))

/-- Separate the point from the compact part of the obstruction.
Then use the countable outer base to avoid the rest. -/
theorem shrink_of_type (h : PointwiseCountableType X)
    (hc : ∀ K : Set X, IsCompact K → IsCompact (closure K))
    {x : X} {F : Set X} (hf : IsClosed F) (hd : Disjoint (closure {x}) F) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Disjoint (closure U) F := by
  obtain ⟨K, hx, hk, hb⟩ := h x
  have hs := separate_compact_of_closedPoints pts ((hc K hk).inter_right hf)
    (hd.mono_right (closure_minimal inter_subset_right hf))
  obtain ⟨U, V, hu, hv, hxu, hfv, huv⟩ := hs
  have hkf : Disjoint (closure K) (closure U ∩ F) :=
    disjoint_left.mpr fun _ hy hz ↦ disjoint_left.mp (huv.closure_left hv) hz.1 (hfv ⟨hy, hz.2⟩)
  obtain ⟨W, T, hw, ht, hkw, hft, hwt⟩ :=
    separate_of_outer_character pts hk hb (isClosed_closure.inter hf) hkf
  refine ⟨U ∩ W, hu.inter hw, ⟨hxu rfl, hkw hx⟩, disjoint_left.mpr fun _ hy hyf ↦ ?_⟩
  exact disjoint_left.mp (hwt.closure_left ht) (closure_mono inter_subset_right hy)
    (hft ⟨closure_mono inter_subset_left hy, hyf⟩)

omit pts in
/-- A collectionwise Hausdorff T₁ space of pointwise countable type is regular. -/
theorem regular_of_type [T1Space X] (h : PointwiseCountableType X) : RegularSpace X := by
  have hpt (x : X) : ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X) :=
    ⟨x, subset_closure rfl, isClosed_singleton⟩
  have ht : T2Space X := t2
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x s hs
  obtain ⟨V, hvs, hv, hxv⟩ := mem_nhds_iff.mp hs
  obtain ⟨U, hu, hx, hd⟩ := shrink_of_type hpt h (fun _ hk ↦ hk.closure)
    hv.isClosed_compl (x := x) (by
      rw [isClosed_singleton.closure_eq]
      exact disjoint_compl_right.mono_left (singleton_subset_iff.mpr hxv))
  exact ⟨closure U, mem_of_superset (hu.mem_nhds hx) subset_closure, isClosed_closure,
    fun _ hy ↦ hvs (by_contra fun hn ↦ disjoint_left.mp hd hy hn)⟩

end TopologyByExample.CollectionwiseHausdorffSpace
