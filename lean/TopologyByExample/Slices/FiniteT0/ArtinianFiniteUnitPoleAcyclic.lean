/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPoleData
public import TopologyByExample.Slices.FiniteT0.BundlePart11

/-!
# Two equators with Euler characteristic one

The binary icosahedral core is acyclic but cannot be dismantled.
Its suspension therefore separates weak contractibility from
contractibility. The projective plane provides the torsion case.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Poles

open HomologyCert

/-- The acyclic core of the icosahedral example. -/
abbrev Core := Icosahedral.code.Space

/-- The finite face space of the projective plane. -/
abbrev Plane := Examples.ProjectivePlane.code.Space

theorem core_acyclic : AcyclicSpace Core := Icosahedral.agrees.acyclic.mpr rfl

theorem plane_rational : RationallyAcyclicSpace Plane := Examples.projectivePlane_rationallyAcyclic

theorem plane_torsion : ¬ TorsionFreeHomologySpace Plane :=
  Examples.projectivePlane_not_torsionFreeHomology

private def ups := (List.range Icosahedral.code.n).map Icosahedral.code.up

/-- No beat point can be deleted from the acyclic core. -/
theorem core_not_contractible : ¬ ContractibleSpace Core := by
  apply not_contractibleSpace_of_dismantles (Dismantles.refl _)
  · rw [← Code.maskSet_full]
    exact Code.hasNoBeatPointIn_of_coreCheck (ups := ups) (by decide +kernel) (by decide +kernel)
  rw [Finset.card_univ, Code.card_space]
  decide +kernel

end TopologyByExample.FinitePoset.Extended.Poles
