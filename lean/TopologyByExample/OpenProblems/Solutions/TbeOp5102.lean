/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-!
# TBE-OP-5102: compact, T₁, infinite homeomorphism group, infinitely many orbits

We prove
`HomeomorphismGroupsRowMUA4x089NotFiniteHomeomorphismGroupAndNotFinitelyMaH77A1A0`.
The witness is `RigidDendrite ⊕ Circle`, which is compact and Hausdorff (hence `T₁`), has
infinitely many homeomorphism orbits, and has an infinite (in fact uncountable) homeomorphism
group. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5102

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5102 holds, witnessed by `RigidDendrite ⊕ Circle`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x089NotFiniteHomeomorphismGroupAndNotFinitelyMaH77A1A0 :=
  have : CompactSpace RigidDendrite := RigidDendrite.compactSpace
  ⟨DendriteCircle.Sp, inferInstance, inferInstance, DendriteCircle.not_finiteHomeo,
    DendriteCircle.not_finitelyManyOrbits, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5102
