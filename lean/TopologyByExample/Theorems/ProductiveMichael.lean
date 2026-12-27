/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorCopies
public import TopologyByExample.Theorems.ProductivelyLindelof
public import TopologyByExample.Spaces.MichaelRetained
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Productive Lindelöfness and countable compacta

Isolating the image of a totally imperfect separable metrizable
space inside the Hilbert cube supplies a Lindelöf Michael partner.
The product can be Lindelöf only for a countable space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.ProductivelyLindelof

open MichaelModification

/-- If a subset has Lindelöf complement and contains no uncountable
subset closed in the ambient space, productive Lindelöfness implies
countability. -/
theorem countable_of_closed_subsets {K : Type} [TopologicalSpace K] [T2Space K]
    {S : Set K} [LindelofSpace (Sᶜ : Set K)] (h : ProductivelyLindelof S)
    (hc : ∀ F ⊆ S, IsClosed F → F.Countable) : S.Countable := by
  have hd : Concentrated Sᶜ S := by
    intro V ho hv
    have hm : Vᶜ ⊆ S := compl_subset_comm.mp (by simpa using hv)
    exact (hc _ hm ho.isClosed_compl).mono fun _ h ↦ h.2
  have : LindelofSpace (Space Sᶜ S) := MichaelModification.lindelof hd
  by_contra hu
  have hn : ¬ (S ∩ S).Countable := by simpa using hu
  exact product_not_lindelof disjoint_compl_right hn h.prod_lindelof

variable {X : Type*} [TopologicalSpace X]

/-- A productively Lindelöf metrizable space is countable if every
compact subset is countable. -/
theorem countable_of_compactSetsCountable [MetrizableSpace X] (h : ProductivelyLindelof X)
    (hc : CompactSetsCountable X) : Countable X := by
  have := h.lindelof
  let := metrizableSpaceMetric X
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := X)
  have hr : ProductivelyLindelof (range e) :=
    h.image he.continuous.rangeFactorization rangeFactorization_surjective
  have hu : (range e).Countable := by
    refine countable_of_closed_subsets hr (fun F hf hm ↦ ?_)
    have hK : IsCompact (e ⁻¹' F) := by
      rw [he.isInducing.isCompact_iff, image_preimage_eq_of_subset hf]
      exact hm.isCompact
    exact image_preimage_eq_of_subset hf ▸ (hc _ hK).image e
  exact countable_univ_iff.mp (by simpa using hu.preimage he.injective)

/-- An uncountable productively Lindelöf metrizable space contains
a Cantor copy. -/
theorem containsCantorSet [MetrizableSpace X] (h : ProductivelyLindelof X)
    (hu : ¬ Countable X) : ContainsCantorSet X := by
  by_contra hn
  exact hu (h.countable_of_compactSetsCountable (CompactSetsCountable.of_no_cantor hn))

end TopologyByExample.ProductivelyLindelof
