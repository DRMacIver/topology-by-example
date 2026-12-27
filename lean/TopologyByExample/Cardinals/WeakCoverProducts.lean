/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LocallyFiniteDegrees
public import TopologyByExample.Cardinals.WeakCoverMaps
public import TopologyByExample.Theorems.QuasiHClosedProducts

/-!
# Products with a quasi-H-closed factor

Thin the open tubes in the first factor. Finite selections on the second
factor cost nothing in either degree. A cover by compact sets gives a
more general estimate by taking unions of the separate selections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal hiding univ
open Set Topology

namespace TopologyByExample.Cardinals

universe u

variable {X Y ι : Type u} [TopologicalSpace X] [TopologicalSpace Y] {κ : Cardinal.{u}}

/-- The countable case of the almost Lindelöf degree. -/
theorem almostLindelofDegree_eq_aleph0_iff :
    almostLindelofDegree X = ℵ₀ ↔ AlmostLindelofSpace X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_almostLindelofDegree X),
    almostLindelofDegree_le_iff le_rfl]
  simp only [le_aleph0_iff_set_countable, AlmostLindelofSpace]

/-- The indexed cover test for the almost Lindelöf degree. -/
theorem exists_cover_by_closures_of_almostLindelofDegree_le (h : almostLindelofDegree X ≤ κ)
    {U : ι → Set X} (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ s : Set ι, #s ≤ κ ∧ ∀ x, ∃ i ∈ s, x ∈ closure (U i) := by
  obtain ⟨V, hv, hm, hd⟩ :=
    (almostLindelofDegree_le_iff ((aleph0_le_almostLindelofDegree X).trans h)).mp h
      (range U) (forall_mem_range.mpr ho) (by rw [sUnion_range, hc])
  obtain ⟨s, _, hs, rfl⟩ := lift_subfamily (U := univ) (f := U) (by rwa [image_univ] : V ⊆ _)
  refine ⟨s, hs.trans hm, fun x ↦ ?_⟩
  obtain ⟨_, ⟨i, hi, rfl⟩, hx⟩ := hd x
  exact ⟨i, hi, hx⟩

/-- A quasi-H-closed factor does not increase the almost Lindelöf degree. -/
theorem almostLindelofDegree_prod_le_of_quasiHClosed (X : Type u) [TopologicalSpace X]
    (hY : QuasiHClosedSpace Y) : almostLindelofDegree (X × Y) ≤ almostLindelofDegree X := by
  have hk := aleph0_le_almostLindelofDegree X
  refine (almostLindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
  choose W hw hx t ht hf hcov using hY.tube U ho hu
  obtain ⟨s, hs, he⟩ := exists_cover_by_closures_of_almostLindelofDegree_le le_rfl hw
    (iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hx x⟩)
  refine ⟨⋃ x : s, t x, iUnion_subset fun x ↦ ht x,
    mk_iUnion_finite_le hk hs (fun x : s ↦ hf x), fun z ↦ ?_⟩
  obtain ⟨x, hxs, hzx⟩ := he z.1
  obtain ⟨v, hv, hz⟩ := hcov x z hzx
  exact ⟨v, mem_iUnion.mpr ⟨⟨x, hxs⟩, hv⟩, hz⟩

/-- A quasi-H-closed factor does not increase the weak Lindelöf degree. -/
theorem weakLindelofDegree_prod_le_of_quasiHClosed (X : Type u) [TopologicalSpace X]
    (hY : QuasiHClosedSpace Y) : weakLindelofDegree (X × Y) ≤ weakLindelofDegree X := by
  have hk := aleph0_le_weakLindelofDegree X
  refine (weakLindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
  choose W hw hx t ht hf hcov using hY.tube U ho hu
  obtain ⟨s, hs, hd⟩ := exists_dense_union_of_weakLindelofDegree_le le_rfl hw
    (iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hx x⟩)
  refine ⟨⋃ x : s, t x, iUnion_subset fun x ↦ ht x,
    mk_iUnion_finite_le hk hs (fun x : s ↦ hf x), fun z ↦ ?_⟩
  refine closure_minimal ?_ isClosed_closure ((hd.preimage isOpenMap_fst) z)
  intro p hp
  obtain ⟨x, hxs, hpx⟩ := mem_iUnion₂.mp hp
  obtain ⟨v, hv, hz⟩ := hcov x p (subset_closure hpx)
  exact closure_mono (subset_sUnion_of_mem (mem_iUnion.mpr ⟨⟨x, hxs⟩, hv⟩)) hz

variable (X Y)

omit [TopologicalSpace X] in
private theorem select_on_compact_cover {U : Set (Set (X × Y))}
    {P : Set (Set (X × Y)) → X × Y → Prop}
    (hc : compactCoveringNumber Y ≤ κ)
    (hm : ∀ {V W : Set (Set (X × Y))}, V ⊆ W → ∀ z, P V z → P W z)
    (h : ∀ K : Set Y, IsCompact K → ∃ V ⊆ U, #V ≤ κ ∧ ∀ x, ∀ y ∈ K, P V (x, y)) :
    ∃ V ⊆ U, #V ≤ κ ∧ ∀ z, P V z := by
  have hk := (aleph0_le_compactCoveringNumber Y).trans hc
  obtain ⟨C, hC, hu, hn⟩ := (compactCoveringNumber_le_iff hk).mp hc
  choose V hv hl he using fun K : C ↦ h K (hC _ K.property)
  refine ⟨⋃ K, V K, iUnion_subset hv, mk_iUnion_le_of_bounds hk hn hl, fun z ↦ ?_⟩
  obtain ⟨K, hK, hy⟩ := mem_sUnion.mp (hu.symm ▸ mem_univ z.2 : z.2 ∈ ⋃₀ C)
  exact hm (subset_iUnion V ⟨K, hK⟩) z (he ⟨K, hK⟩ z.1 z.2 hy)

/-- Covering one factor by compact sets gives a mixed bound for the weak degree. -/
theorem weakLindelofDegree_prod_le_compactCoveringNumber :
    weakLindelofDegree (X × Y) ≤ max (weakLindelofDegree X) (compactCoveringNumber Y) := by
  have hk := (aleph0_le_weakLindelofDegree X).trans (le_max_left _ (compactCoveringNumber Y))
  refine (weakLindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
  refine select_on_compact_cover X Y (P := fun V z ↦ z ∈ closure (⋃₀ V)) (le_max_right _ _)
    (fun h _ hx ↦ closure_mono (sUnion_mono h) hx) fun K hK ↦ ?_
  have := isCompact_iff_compactSpace.mp hK
  obtain ⟨V, hv, hm, hc⟩ := weakLindelofDegree_on_image
    (f := fun p : X × K ↦ (p.1, p.2.val)) (by fun_prop) ho hu
  exact ⟨V, hv, hm.trans ((weakLindelofDegree_prod_le_of_quasiHClosed X
    QuasiHClosedSpace.of_compact).trans (le_max_left ..)), fun x y hy ↦ hc (x, ⟨y, hy⟩)⟩

/-- Covering one factor by compact sets gives a mixed bound for the almost degree. -/
theorem almostLindelofDegree_prod_le_compactCoveringNumber :
    almostLindelofDegree (X × Y) ≤ max (almostLindelofDegree X) (compactCoveringNumber Y) := by
  have hk := (aleph0_le_almostLindelofDegree X).trans (le_max_left _ (compactCoveringNumber Y))
  refine (almostLindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
  refine select_on_compact_cover X Y (P := fun V z ↦ ∃ v ∈ V, z ∈ closure v)
    (le_max_right _ _) ?_ fun K hK ↦ ?_
  · rintro _ _ h _ ⟨v, hv, hz⟩
    exact ⟨v, h hv, hz⟩
  have := isCompact_iff_compactSpace.mp hK
  obtain ⟨V, hv, hm, hc⟩ := almostLindelofDegree_on_image
    (f := fun p : X × K ↦ (p.1, p.2.val)) (by fun_prop) ho hu
  exact ⟨V, hv, hm.trans ((almostLindelofDegree_prod_le_of_quasiHClosed X
    QuasiHClosedSpace.of_compact).trans (le_max_left ..)), fun x y hy ↦ hc (x, ⟨y, hy⟩)⟩

end TopologyByExample.Cardinals
