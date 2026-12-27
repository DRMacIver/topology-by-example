/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphSmall
public import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Subsets of the plane with the Baire property

On either side of the graph, agreement with an open set modulo a
meagre set implies meagreness. First restrict to a dense Gδ where
the agreement holds exactly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace Example

variable (A : Example)

theorem meagre_of_analytic {C : Set Plane} (hc : MeasureTheory.AnalyticSet C)
    (h : C ⊆ A.graph ∨ C ⊆ A.graphᶜ) : IsMeagre C := by
  have hs : IsMeagre (Prod.fst '' C) := by
    have ht : IsMeagre (⋃ x ∈ Prod.fst '' C, {x}) :=
      isMeagre_biUnion (A.small_projection hc h) fun x _ ↦
        (isClosed_singleton.isNowhereDense_iff.mpr (interior_singleton x)).isMeagre
    exact ht.mono fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, rfl⟩
  exact (hs.preimage_of_isOpenMap continuous_fst isOpenMap_fst).mono (subset_preimage_image _ _)

/-- The category property for both the graph and its complement. -/
theorem meagre_of_baire_property {C : Set Plane} (hc : BaireMeasurableSet C)
    (h : C ⊆ A.graph ∨ C ⊆ A.graphᶜ) : IsMeagre C := by
  obtain ⟨U, ho, he⟩ := hc.residualEq_isOpen
  rw [Filter.eventuallyEqSet_iff, eventually_residual] at he
  obtain ⟨T, ht, hd, he⟩ := he
  have hs : T ∩ U ⊆ C := fun x hx ↦ (he x hx.1).mpr hx.2
  have hm := A.meagre_of_analytic (ht.measurableSet.inter ho.measurableSet).analyticSet
    (h.imp hs.trans hs.trans)
  have ht' : IsMeagre Tᶜ := by
    rw [IsMeagre, compl_compl]
    exact residual_of_dense_Gδ ht hd
  apply (hm.union ht').mono
  intro x hx
  exact or_iff_not_imp_right.mpr fun hn ↦ ⟨not_not.mp hn, (he _ (not_not.mp hn)).mp hx⟩

end Example

end TopologyByExample.JonesGraph
