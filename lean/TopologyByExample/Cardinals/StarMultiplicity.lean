/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StarDegrees
public import TopologyByExample.Cardinals.CoverReduction
public import TopologyByExample.Theorems.Refinements
import Mathlib.Tactic.TypeStar

/-!
# Lindelöf degree from small multiplicity refinements

A point-countable refinement recovers Lindelöf degree from weak
extent. A locally countable refinement suffices to recover it from
star-Lindelöf degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal hiding univ
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Cardinals

open StarCover

universe u

variable {X : Type u} [TopologicalSpace X] {𝒰 𝒱 : Set (Set X)} {κ : Cardinal.{u}}

private theorem reduce_refinement (hr : OpenRefinement 𝒰 𝒱)
    (S : Set (Set X)) (hs : S ⊆ 𝒱) (hk : #S ≤ κ) (hc : ∀ x, ∃ V ∈ S, x ∈ V) :
    ∃ T ⊆ 𝒰, #T ≤ κ ∧ ⋃₀ T = univ := by
  choose f hf hm using fun V : S ↦ hr.refines V.val (hs V.property)
  refine ⟨range f, forall_mem_range.mpr hf, mk_range_le.trans hk, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨V, hv, hx⟩ := hc x
  exact mem_sUnion.mpr ⟨_, mem_range_self (⟨V, hv⟩ : S), hm _ hx⟩

/-- Weak extent controls Lindelöf degree for meta-Lindelöf spaces. -/
theorem lindelofDegree_le_weakExtent_of_metaLindelof (X : Type u) [TopologicalSpace X]
    [hp : MetaLindelofSpace X] : lindelofDegree X ≤ weakExtent X := by
  have hk := aleph0_le_weakExtent X
  refine (lindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
  obtain ⟨V, hv, hm⟩ := hp.refineCover U ho hu
  obtain ⟨D, hd, he⟩ := (weakExtent_le_iff hk).mp le_rfl _ (hv 0).isOpen (hv 0).cover
  refine reduce_refinement (hv 0) (⋃ x : D, {v ∈ V 0 | x.val ∈ v})
    (iUnion_subset fun _ ↦ sep_subset _ _) (mk_iUnion_le_of_bounds hk hd fun x ↦
      (le_aleph0_iff_set_countable.mpr (hm x)).trans hk) (fun y ↦ ?_)
  obtain ⟨v, hv, hy, x, hx, h⟩ :=
    mem_star.mp (he.symm ▸ mem_univ y : y ∈ star D (V 0))
  exact ⟨v, mem_iUnion.mpr ⟨⟨x, hx⟩, hv, h⟩, hy⟩

/-- Star-Lindelöf degree controls Lindelöf degree for para-Lindelöf spaces. -/
theorem lindelofDegree_le_starLindelofDegree_of_paraLindelof (X : Type u) [TopologicalSpace X]
    [hp : ParaLindelofSpace X] : lindelofDegree X ≤ starLindelofDegree X := by
  have hk := aleph0_le_starLindelofDegree X
  refine (lindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
  obtain ⟨V, hv, hl⟩ := hp.refineCover U ho hu
  choose v hm hx using covered (hv 0).cover
  choose t ht hs using hl
  choose W hw hw' hmem using fun x ↦
    mem_nhds_iff.mp (inter_mem (((hv 0).isOpen _ (hm x)).mem_nhds (hx x)) (ht x))
  obtain ⟨A, ha, ha', he⟩ := (starLindelofDegree_le_iff hk).mp le_rfl (range W)
    (forall_mem_range.mpr hw')
    (by rw [sUnion_range]; exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, hmem x⟩)
  choose f hf using fun a : A ↦ (show ∃ x, W x = a.val from ha' a.property)
  refine reduce_refinement (hv 0) (⋃ a : A, {w ∈ V 0 | (w ∩ t (f a)).Nonempty})
    (iUnion_subset fun _ ↦ sep_subset _ _) (mk_iUnion_le_of_bounds hk ha fun a ↦
      (le_aleph0_iff_set_countable.mpr (hs (f a))).trans hk) (fun y ↦ ?_)
  obtain ⟨_, ⟨z, rfl⟩, hy, w, hwA, p, hp, hp'⟩ :=
    mem_family_star.mp (he.symm ▸ mem_univ y : y ∈ star (⋃₀ A) (range W))
  let a : A := ⟨w, hwA⟩
  have hpw : p ∈ W (f a) := by rw [hf]; exact hp'
  exact ⟨v z, mem_iUnion.mpr ⟨a, hm z, p, (hw z hp).1, (hw _ hpw).2⟩, (hw z hy).1⟩

end TopologyByExample.Cardinals
