/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Theorems.PseudoArcExtensionPower
public import TopologyByExample.Theorems.PseudoArcExtensionSwaps
public import TopologyByExample.Theorems.PolishSpacesOperators
import Mathlib.Tactic.TypeStar

/-!
# Bihomogeneity and fixed points for the pseudo-arc and its countable power

* The pseudo-arc is bihomogeneous (`PseudoArcConstruction.bihomogeneousSpace`). Points in
  different composants are interchanged by Bing's chain construction
  (`PolishSpaces.pseudoArc_homeomorph_of_not_mem_composant`). Two points in one composant are
  interchanged by a homeomorphism that fixes a point outside that composant
  (`OpenProblems.Solutions.PseudoArcExtension.swap_with_fixed_point`).
* Hence its countable power is bihomogeneous (`piNat_bihomogeneous`).
* The countable power of an arc-like metric continuum has the fixed-point property
  (`OpenProblems.Solutions.PseudoArcExtension.fixedPointProperty_power`), so the countable power
  of the pseudo-arc has it.

These are the results of the open-problem solutions TBE-OP-5697, TBE-OP-5586 and TBE-OP-5587,
which now apply the statements here. The case split on composants follows
`OpenProblems/Resolved/MultiCatLayer015.lean` (written by Codex, OpenAI's AI model, working under
the direction of David R. MacIver) and `MultiCatLayer016.lean` (written by Codex working under the
direction of Lucas Wiman).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.PseudoArcExtension TopologyByExample.PseudoArcChains

namespace TopologyByExample

namespace PseudoArcConstruction

open PolishSpaces

/-- The pseudo-arc is bihomogeneous. -/
theorem bihomogeneousSpace : BihomogeneousSpace Space := by
  refine ⟨fun x y ↦ ?_⟩
  by_cases hxy : y ∈ composant x
  · obtain ⟨z, hz⟩ : ∃ z, z ∉ composant x := by
      by_contra! h
      exact pseudoArc_indecomposable.composant_ne_univ x (eq_univ_of_forall h)
    obtain ⟨g, hg, hg', _⟩ := swap_with_fixed_point hasNestedSubcontinua fineChains_pseudoArc
      pseudoArc_indecomposable hxy hz
    exact ⟨g, hg, hg'⟩
  · exact pseudoArc_homeomorph_of_not_mem_composant hxy
      (fun hyx ↦ hxy (mem_composant_symm hyx))

/-- The countable power of the pseudo-arc is bihomogeneous. -/
theorem countablePower_bihomogeneousSpace : BihomogeneousSpace (ℕ → Space) :=
  have : BihomogeneousSpace Space := bihomogeneousSpace
  piNat_bihomogeneous

/-- The countable power of the pseudo-arc has the fixed-point property. -/
theorem countablePower_fixedPointProperty : FixedPointProperty (ℕ → Space) :=
  fixedPointProperty_power arc_like

end PseudoArcConstruction

end TopologyByExample
