/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-!
# TBE-OP-5082: compact Hausdorff, uncountable homeomorphism group, infinitely many orbits

We prove
`HomeomorphismGroupsRowMUA4x069NotCountableHomeomorphismGroupAndNotFinitelH8EA109`.
The witness is `RigidDendrite ⊕ Circle`. Both summands are compact and Hausdorff, and every
autohomeomorphism preserves the two connected non-homeomorphic summands. Thus `RigidDendrite`
contributes infinitely many orbits and `Circle` contributes an uncountable homeomorphism group.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5082

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5082 holds, witnessed by `RigidDendrite ⊕ Circle`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x069NotCountableHomeomorphismGroupAndNotFinitelH8EA109 :=
  have : CompactSpace RigidDendrite := RigidDendrite.compactSpace
  ⟨DendriteCircle.Sp, inferInstance, inferInstance, DendriteCircle.not_countableHomeo,
    DendriteCircle.not_finitelyManyOrbits, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5082
