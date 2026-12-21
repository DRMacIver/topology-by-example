/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedEuler
public import TopologyByExample.Spaces.HigmanAsphericalRealization
public import TopologyByExample.Spaces.DoubleRimEuler
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# Aspherical corrections for marked Euler sums

The Higman complex contributes one. A wedge of two aspherical homology
three-spheres contributes minus one. Both have trivial first homology and
nonabelian fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.IndependentProjection

open CWComplexes

private theorem nonabelian : ¬AbelianFundamentalGroupSpace DoubleRim.Space := by
  intro h
  have := DoubleRim.pathConnected
  have := DoubleRim.trivialFirst
  have := DoubleRim.asph
  have := DoubleRim.cw
  have := DoubleRim.compact
  have : SimplyConnectedSpace DoubleRim.Space :=
    pathConnected_abelianFundamentalGroup_trivialFirstHomology_simplyConnected
  have : AcyclicSpace DoubleRim.Space := cw_compact_simplyConnected_aspherical_acyclic
  have : RationallyAcyclicSpace DoubleRim.Space := acyclic_rationallyAcyclic
  have := DoubleRim.euler.unique (hasEuler_iff_over_rat.mpr HasEulerOver.of_acyclic)
  contradiction

/-- Either sign of a unit Euler correction can be supplied by an aspherical complex
with all the stated simultaneous properties. -/
theorem aspherical_corrections (z : ℤ) (hz : z = 1 ∨ z = -1) :
    ∃ (X : Type) (_ : TopologicalSpace X), Nontrivial X ∧ PathConnectedSpace X ∧
      CompactSpace X ∧ CWComplexSpace X ∧ AsphericalSpace X ∧ TrivialFirstHomologySpace X ∧
      TorsionFreeHomologySpace X ∧ FinitelyManyOrbitsSpace X ∧
      ¬ AbelianFundamentalGroupSpace X ∧ HasEuler X z := by
  rcases hz with rfl | rfl
  · open HigmanAsphericalRealization in
    exact ⟨Space, inferInstance, nontrivial, pathConnected, compact, cw, asph, trivialFirst,
      homology, finitelyManyOrbits, HigmanAsphericalRealization.nonabelian,
      hasEuler_iff_over_rat.mpr (HasEulerOver.of_acyclic (h := rational))⟩
  · open DoubleRim in
    exact ⟨Space, inferInstance, nontrivial, pathConnected, compact, cw, asph, trivialFirst,
      torsionFreeHomology, finitelyManyOrbits, nonabelian, euler⟩

end TopologyByExample.IndependentProjection
