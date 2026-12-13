/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.TbeOp5699
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
public import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Three consequences of interchanging points in a composant of the pseudo-arc

Bing's chain construction already interchanges pairs in distinct composants. The
remaining swaps in a single composant would yield bihomogeneity of both the pseudo-arc
and its countable power, and exhibit a totally path disconnected bihomogeneous Polish
space that fails countable dense homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcSwaps

open FrontierMined PolishSpaces PseudoArcConstruction TopologicalSpace

/-- The swaps needed for the pseudo-arc are precisely the ones inside a composant. -/
theorem bihomogeneous_iff_swaps_in_composants :
    PartialMatchPseudoArcHasBihomogeneous ↔
      ∀ x y : Space, y ∈ composant x → ∃ h : Space ≃ₜ Space, h x = y ∧ h y = x := by
  constructor
  · exact fun h x y _ => h.out x y
  · intro h
    refine ⟨fun x y => ?_⟩
    by_cases hxy : y ∈ composant x
    · exact h x y hxy
    · exact pseudoArc_homeomorph_of_not_mem_composant hxy (fun hyx => hxy (mem_composant_symm hyx))

/-- Bihomogeneity of the pseudo-arc passes to its countable power. -/
theorem countablePower_bihomogeneous (h : PartialMatchPseudoArcHasBihomogeneous) :
    PartialMatchCountablePowerPseudoArcHasBihomogeneous := by
  have : BihomogeneousSpace Space := h
  exact piNat_bihomogeneous

/-- A bihomogeneous pseudo-arc would witness the Polish existence question. -/
theorem polish_witness (h : PartialMatchPseudoArcHasBihomogeneous) :
    PolishSpacesRowMUA3x029TotallyPathDisconnectedAndBihomogeneousAndNotCountH2ABE74 := by
  have : IsCompletelyMetrizableSpace Space :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  exact ⟨Space, inferInstance, h, inferInstance,
    fun _ => not_locallyConnectedSpace connected_locallyCompact_polish_cdh_locallyConnected,
    inferInstance, totallyPathDisconnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.PseudoArcSwaps
