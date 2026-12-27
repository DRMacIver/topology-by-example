/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionThresholds
public import TopologyByExample.Spaces.ThinDeletionSelection
public import TopologyByExample.Spaces.ThinDeletionMetric
public import TopologyByExample.Spaces.DeletionNoncompact

/-!
# Profiles for the countable and full bounds

Select the consequences of the cardinal thresholds at the two
endpoints, and record lower bounds carried by the original space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement CoverGames

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem countable_below (h : κ = ℵ₀) : κ < 𝔠 := h.trans_lt aleph0_lt_continuum

theorem full_large (h : 𝔠 ≤ κ) : ℵ₀ < κ := aleph0_lt_continuum.trans_le h

theorem hereditary_small [HereditarilyLindelofSpace X] (h : κ = ℵ₀) :
    HereditarilyLindelofSpace (Space X κ) := h.symm ▸ hereditary

theorem strategic_small [SigmaCompactSpace X] [T2Space X] [PerfectSpace X] (h : κ = ℵ₀) :
    Wins .compact .fin .history (Space X κ) := h.symm ▸ strategic

theorem no_menger [Nonempty X] [IsCompletelyMetrizableSpace X] [NowhereLocallyCompactSpace X] :
    ¬Wins .point .fin .sequence (Space X κ) :=
  fun h ↦ CountableDeletion.not_menger (CountableDeletion.point_refined (point_original h))

theorem nonempty [Nonempty X] : Nonempty (Space X κ) :=
  toBase.nonempty

theorem nontrivial [Nontrivial X] : Nontrivial (Space X κ) :=
  toBase.nontrivial

variable [PolishSpace X] [Uncountable X]

theorem weight_small (h : κ = ℵ₀) : WeightAtMostContinuum (Space X κ) :=
  h.symm ▸ small_weight

theorem full_tight (h : 𝔠 ≤ κ) : CountablyTightSpace (Space X κ) :=
  tightness_bound.mpr h

theorem full_nodec (h : 𝔠 ≤ κ) : NodecSpace (Space X κ) := nodec_bound.mpr h

theorem full_gdelta (h : 𝔠 ≤ κ) : GDeltaSpace (Space X κ) := gdelta_bound.mpr h

theorem no_nodec (h : κ < 𝔠) : ¬NodecSpace (Space X κ) :=
  fun hn ↦ h.not_ge (nodec_bound.mp hn)

end TopologyByExample.ThinDeletion
