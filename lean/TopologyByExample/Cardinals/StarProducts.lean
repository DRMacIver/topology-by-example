/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StarMaps
public import TopologyByExample.Cardinals.CompactNumbers
public import TopologyByExample.Theorems.StarCoverControl
import Mathlib.Tactic.TypeStar

/-!
# Star covering degrees of products

A finite family of rectangles over a compact vertical section
suffices over a horizontal neighbourhood. A small selection of
these neighbourhoods with full star controls the original cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

open StarCover

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {κ : Cardinal.{u}}
  {U : Set (Set (X × Y))} {K : Set Y}

private theorem point_section (hx : weakExtent X ≤ κ) (hy : density Y ≤ κ)
    (hk : IsCompact K) (ho : ∀ u ∈ U, IsOpen u) (hu : ⋃₀ U = univ) :
    ∃ A : Set (X × Y), #A ≤ κ ∧ ∀ x : X, ∀ y ∈ K, (x, y) ∈ star A U := by
  choose B hb hm S hs _ he using fun x ↦ compact_section hk ho hu x
  obtain ⟨D, hd, hn⟩ := exists_dense_mk_le_density Y
  have hκ := (aleph0_le_weakExtent X).trans hx
  obtain ⟨A, ha, hh⟩ := (weakExtent_le_iff hκ).mp hx (range B) (forall_mem_range.mpr hb)
    (by rw [sUnion_range]; exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  let f : A × D → X × Y := fun z ↦ (z.1.val, z.2.val)
  refine ⟨range f, mk_range_le.trans ?_, fun x y hy' ↦ ?_⟩
  · rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' ha (hn.trans hy)).trans_eq (mul_eq_self hκ)
  obtain ⟨i, hi, a, ha', haB⟩ :=
    mem_star_range.mp (hh.symm ▸ mem_univ x : x ∈ star A (range B))
  obtain ⟨W, hw, V, hv, hyv, hv'⟩ := he i y hy'
  obtain ⟨t, ht, ht'⟩ := hd.inter_open_nonempty V hv ⟨y, hyv⟩
  exact mem_star.mpr ⟨W, hs i hw, hv' ⟨hi, hyv⟩, (a, t),
    mem_range_self (f := f) (⟨a, ha'⟩, ⟨t, ht'⟩), hv' ⟨haB, ht⟩⟩

private theorem family_section (hx : starLindelofDegree X ≤ κ)
    (hk : IsCompact K) (ho : ∀ u ∈ U, IsOpen u) (hu : ⋃₀ U = univ) :
    ∃ V : Set (Set (X × Y)), #V ≤ κ ∧ V ⊆ U ∧
      ∀ x : X, ∀ y ∈ K, (x, y) ∈ star (⋃₀ V) U := by
  choose B hb hm S hs hf he using fun x ↦ compact_section hk ho hu x
  have hκ := (aleph0_le_starLindelofDegree X).trans hx
  obtain ⟨A, ha, hv, hh⟩ := (starLindelofDegree_le_iff hκ).mp hx (range B)
    (forall_mem_range.mpr hb)
    (by rw [sUnion_range]; exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  obtain ⟨s, _, hcard, rfl⟩ := lift_subfamily (U := univ) (f := B) (by rwa [image_univ] : A ⊆ _)
  refine ⟨⋃ j : s, S j.val, mk_iUnion_finite_le hκ (hcard.trans ha) (fun j ↦ hf j.val),
    iUnion_subset fun j ↦ hs j.val, fun x y hy ↦ ?_⟩
  obtain ⟨_, ⟨i, rfl⟩, hi, _, ⟨j, hj, rfl⟩, a, ha, ha'⟩ :=
    mem_family_star.mp (hh.symm ▸ mem_univ x : x ∈ star (⋃₀ (B '' s)) (range B))
  obtain ⟨W, hw, _, _, hv, he₁⟩ := he i y hy
  obtain ⟨W', hw', _, _, hv', he₂⟩ := he j y hy
  exact mem_family_star.mpr ⟨W, hs i hw, he₁ ⟨hi, hv⟩, W',
    mem_iUnion.mpr ⟨⟨j, hj⟩, hw'⟩, (a, y), he₁ ⟨ha, hv⟩, he₂ ⟨ha', hv'⟩⟩

variable (X Y)

/-- Compact vertical pieces and a dense set bound the cost in points. -/
theorem weakExtent_prod_le :
    weakExtent (X × Y) ≤ max (weakExtent X) (max (density Y) (compactCoveringNumber Y)) := by
  let κ := max (weakExtent X) (max (density Y) (compactCoveringNumber Y))
  have hκ : ℵ₀ ≤ κ := (aleph0_le_weakExtent X).trans (le_max_left _ _)
  refine (weakExtent_le_iff hκ).mpr fun U ho hu ↦ ?_
  obtain ⟨C, hc, hcov, hm⟩ := (compactCoveringNumber_le_iff hκ).mp
    ((le_max_right _ _).trans (le_max_right _ _))
  choose A ha he using fun K : C ↦ point_section (κ := κ) (le_max_left _ _)
    ((le_max_left _ _).trans (le_max_right _ _)) (hc _ K.property) ho hu
  refine ⟨⋃ K, A K, mk_iUnion_le_of_bounds hκ hm ha, eq_univ_of_forall ?_⟩
  rintro ⟨x, y⟩
  obtain ⟨K, hk, hy⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ y : y ∈ ⋃₀ C)
  exact star_mono (subset_iUnion A ⟨K, hk⟩) (he ⟨K, hk⟩ x y hy)

/-- For a subfamily selection only the number of compact pieces enters the bound. -/
theorem starLindelofDegree_prod_le_compactCoveringNumber :
    starLindelofDegree (X × Y) ≤ max (starLindelofDegree X) (compactCoveringNumber Y) := by
  have hκ := (aleph0_le_starLindelofDegree X).trans (le_max_left _ (compactCoveringNumber Y))
  refine (starLindelofDegree_le_iff hκ).mpr fun U ho hu ↦ ?_
  obtain ⟨C, hc, hcov, hm⟩ := (compactCoveringNumber_le_iff hκ).mp (le_max_right _ _)
  choose V hv hs he using fun K : C ↦ family_section (le_max_left _ (compactCoveringNumber Y))
    (hc _ K.property) ho hu
  refine ⟨⋃ K, V K, mk_iUnion_le_of_bounds hκ hm hv, iUnion_subset hs, eq_univ_of_forall ?_⟩
  rintro ⟨x, y⟩
  obtain ⟨K, hk, hy⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ y : y ∈ ⋃₀ C)
  exact star_mono (sUnion_mono (subset_iUnion V ⟨K, hk⟩)) (he ⟨K, hk⟩ x y hy)

end TopologyByExample.Cardinals
