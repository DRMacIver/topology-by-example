/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.BaireClosed
public import TopologyByExample.Spaces.ColourGraph.Choquet
public import TopologyByExample.Spaces.ColourGraph.CoverValues
public import TopologyByExample.Theorems.ColourGraph.Cozero
public import TopologyByExample.Spaces.ColourGraph.Dimension
public import TopologyByExample.Theorems.VolterraSpaces

/-!
# Category and cozero properties of the interval graph

The graph is completely Baire and cozero complemented. The fibre at
zero is a nonempty nowhere dense Gδ with no isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open Cardinal

/-- Closed subspaces of the dense colour graph are Baire. -/
theorem completely_baire : CompletelyBaire Space :=
  full.completely_baire base_nodec CompletelyBaire.of_complete

/-- Every graph open set contains a relatively dense cozero subset. -/
theorem dense_cozero {U : Set Space} (ho : IsOpen U) :
    ∃ V ⊆ U, IsCozero V ∧ U ⊆ closure V := by
  have := completely_normal
  have hc : Nonempty (unitInterval ↪ (ℕ → Bool)) := by
    apply (le_def _ _).mp
    rw [mk_unitInterval,mk_arrow,mk_bool,mk_nat,lift_id,lift_id,two_power_aleph0]
  exact full.dense_cozero base_clopen hc.some interval_no_isolated ho

/-- Apply the dense cozero result to the open exterior of the given set. -/
theorem cozero_complemented : CozeroComplementedSpace Space := by
  refine ⟨fun U _ ↦ ?_⟩
  obtain ⟨V,hs,hv,ht⟩ := dense_cozero (isClosed_closure (s := U)).isOpen_compl
  refine ⟨V,hv,disjoint_left.mpr fun _ hx hy ↦ hs hy (subset_closure hx),fun x ↦ ?_⟩
  by_cases h : x ∈ closure U
  · exact closure_mono subset_union_left h
  exact closure_mono subset_union_right (ht h)

/-- A fibre is a nonempty nowhere dense Gδ set. -/
theorem thin_fibre (t : unitInterval) :
    (graph.value ⁻¹' {t}).Nonempty ∧ IsGδ (graph.value ⁻¹' {t}) ∧
    IsNowhereDense (graph.value ⁻¹' {t}) := by
  obtain ⟨x,-,hx⟩ := full _ isOpen_univ univ_nonempty t
  refine ⟨⟨x,hx⟩,isClosed_singleton.isGδ.preimage graph.continuous_value,
    (isClosed_singleton.preimage graph.continuous_value).isNowhereDense_iff.mpr
      (not_nonempty_iff_eq_empty.mp ?_)⟩
  rintro ⟨y,hy⟩
  have he : graph.value '' interior (graph.value ⁻¹' {t}) = {t} :=
    subset_antisymm (image_subset_iff.mpr interior_subset)
      (singleton_subset_iff.mpr ⟨y,hy,interior_subset hy⟩)
  exact interval_no_isolated ⟨_,he ▸ full.open_value _ isOpen_interior⟩

/-- The graph is not an almost P-space. -/
theorem not_almost_p : ¬ AlmostPSpace Space := by
  intro h
  obtain ⟨hn,hg,hth⟩ := thin_fibre 0
  have he := (isClosed_singleton.preimage graph.continuous_value).isNowhereDense_iff.mp hth
  exact not_nonempty_iff_eq_empty.mpr he (h _ hg hn)

/-- A nonempty nowhere dense Gδ cannot be discrete here, since that
would give singleton Gδ sets. -/
theorem not_nodec : ¬ NodecSpace Space := by
  intro h
  obtain ⟨⟨x,hx⟩,hg,hth⟩ := thin_fibre 0
  have hd := NodecSpace.iff_discrete.mp h _ hth
  obtain ⟨U,ho,he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  exact no_gdelta_point x (he ▸ ho.isGδ.inter hg)

end TopologyByExample.ColourGraph
