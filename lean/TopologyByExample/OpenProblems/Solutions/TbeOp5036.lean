/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-!
# TBE-OP-5036: countable homeomorphism group, T₁, not metrizable

We prove
`HomeomorphismGroupsRowMUA3x023CountableHomeomorphismGroupAndT1AndNotMetrizable`.
The witness is the one-point cofinite extension `CofiniteExt.Sp` of `RigidDendrite`, which is
rigid (hence has a countable homeomorphism group), `T₁`, and not `T₂` (hence not metrizable). A
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5036

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5036 holds, witnessed by the one-point cofinite extension of `RigidDendrite`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x023CountableHomeomorphismGroupAndT1AndNotMetrizable :=
  ⟨CofiniteExt.Sp, inferInstance, CofiniteExt.countableHomeo, CofiniteExt.not_metrizable,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5036
