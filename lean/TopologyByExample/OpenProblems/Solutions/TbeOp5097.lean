/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.TbeOp5609
public import TopologyByExample.Theorems.TriageBatch9Theorems

/-!
# TBE-OP-5097: a disconnected T₀, non-T₁ space without open orbits, non-abelian homeomorphisms

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x084NotAbelianHomeomorphismGroupAndNotOpenOrbitHBC8751`.
The witness is the library's `FortissimoSierpinski` space. Its homeomorphism group is not abelian
(`TbeOp5609.disproved`). By library facts it is not connected and not $R_0$ (so not $T_1$), and it
is almost discrete (exactly one non-isolated point), hence scattered and $T_0$, and an almost
discrete space does not have open orbits (a library theorem).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5097

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5097 holds, witnessed by the fortissimo–Sierpiński space. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x084NotAbelianHomeomorphismGroupAndNotOpenOrbitHBC8751 := by
  have : AlmostDiscreteSpace FortissimoSierpinski := FortissimoSierpinski.almostDiscreteSpace
  have : ScatteredSpace FortissimoSierpinski := AlmostDiscreteSpace.scatteredSpace
  exact ⟨FortissimoSierpinski, inferInstance, TbeOp5609.disproved,
    FortissimoSierpinski.not_preconnectedSpace, almostDiscrete_not_openOrbits, inferInstance,
    fun _ ↦ FortissimoSierpinski.not_r0Space inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5097
