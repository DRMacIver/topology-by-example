/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HigmanAsphericalRealization
public import TopologyByExample.Spaces.BeadProfile
public import TopologyByExample.Spaces.PointStar

/-!
# Chains of copies of the four-block order

The aspherical four-block order has nonabelian fundamental group.
The acyclic chain made from it has Euler characteristic one, which
cancels the Euler characteristic of a figure-eight in a disjoint sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.FinitePoset.HigmanAspherical

/-- Fix a marked vertex for the example. -/
noncomputable def hopPoint : hopCode.Space := ⟨0, by decide +kernel⟩

/-- Transport the noncommuting pair from the presentation to the finite order. -/
theorem hop_nonabelian : ¬AbelianFundamentalGroupSpace hopCode.Space := by
  obtain ⟨g, h, hne⟩ := GroupCert.higmanPres_exists_mul_ne_mul
  obtain ⟨x⟩ := (inferInstance : Nonempty hopCode.Space)
  let e := (hopPi1 x).trans GroupCert.higmanPresEquiv.symm
  exact fun ha ↦ hne ((Pi1Cert.abelianFundamentalGroupSpace_iff_of_mulEquiv e).mp ha g h)

/-- Adding a figure-eight makes the Euler characteristic zero. -/
theorem hop_euler_sum (p : hopCode.Space) :
    EulerCharacteristicZeroSpace (BeadChain p ⊕ FigureEight) := by
  have := CWComplexes.acyclic_rationallyAcyclic (h := BeadChain.acyclic p hop_acyclic)
  exact PointStar.figureEight_sum

end TopologyByExample.FinitePoset.HigmanAspherical
