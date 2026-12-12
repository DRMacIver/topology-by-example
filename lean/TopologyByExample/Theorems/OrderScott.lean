/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Scott topology on chains and the Baire property of hyperconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

/-- Every nonmeagre hyperconnected space is Baire. -/
theorem baireSpace_of_preirreducible_not_meagre {X : Type*} [TopologicalSpace X]
    [PreirreducibleSpace X] (h : ¬ IsMeagre (univ : Set X)) : BaireSpace X where
  baire_property f ho hd := by
    rw [dense_iff_inter_open]
    intro U hu hne
    have hh := inter_mem (residual_of_dense_open hu (hu.dense hne))
      (countable_iInter_mem.mpr fun n ↦ residual_of_dense_open (ho n) (hd n))
    by_contra! he
    apply h
    simpa [IsMeagre, he] using hh

/-- The upper topology of a linear order is its Scott topology. -/
theorem RightOrderTopologies.scottTopologySpace {X : Type*} [LinearOrder X] :
    ScottTopologySpace (WithUpper X) where
  isOpen_iff_isScottOpenSpec U := by
    have spec {x y : WithUpper X} : SpecLE x y ↔ x ≤ y := by
      rw [specLE_iff_specializes, Topology.IsUpper.specializes_iff]
    constructor
    · intro ho
      refine ⟨IsOpen.isSaturated ho, fun D hn _ x hx hxu ↦ ?_⟩
      rcases IsUpper.exists_Ioi_subset_of_mem_nhds (ho.mem_nhds hxu) with ⟨a, ha, hs⟩ | rfl
      · by_contra h
        exact ha.not_ge (spec.mp (hx.2 a fun d hd ↦
          spec.mpr (le_of_not_gt fun had ↦ h ⟨d, hd, hs had⟩)))
      · simpa using hn
    · rintro ⟨hs, hl⟩
      by_cases he : U = univ
      · exact he.symm ▸ isOpen_univ
      have hn := nonempty_compl.mpr he
      have dir : DirectedOn SpecLE Uᶜ := by
        intro a ha b hb
        rcases le_total a b with h | h
        · exact ⟨b, hb, spec.mpr h, specLE_refl _⟩
        · exact ⟨a, ha, specLE_refl _, spec.mpr h⟩
      refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
      by_contra h
      have lub : IsSpecLUB Uᶜ x := by
        refine ⟨fun y hy ↦ spec.mpr (le_of_not_gt fun hxy ↦
          hy (isSaturated_iff_forall_specLE.mp hs x hx y (spec.mpr hxy.le))), ?_⟩
        intro a ha
        apply spec.mpr
        by_contra! hax
        exact h (mem_of_superset (isOpen_Ioi.mem_nhds hax) fun y hy ↦
          by_contra fun hn' ↦ hy.not_ge (spec.mp (ha y hn')))
      obtain ⟨d, hd, hd'⟩ := hl _ hn dir x lub hx
      exact hd hd'

end TopologyByExample
