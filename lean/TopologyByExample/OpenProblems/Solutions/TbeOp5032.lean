/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-!
# TBE-OP-5032: finite homeomorphism group, T₁, not metrizable

We prove
`HomeomorphismGroupsRowMUA3x019FiniteHomeomorphismGroupAndT1AndNotMetrizable`.
The witness is the one-point cofinite extension `CofiniteExt.Sp` of `RigidDendrite`: open sets
restrict to open sets on `RigidDendrite` and neighbourhoods of the added point are cofinite. It is
`T₁`, not `T₂` (hence not metrizable), and rigid (the added point is the unique point inseparable
from every other point, and `RigidDendrite` is rigid), so its homeomorphism group is finite. A
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5032

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5032 holds, witnessed by the one-point cofinite extension of `RigidDendrite`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x019FiniteHomeomorphismGroupAndT1AndNotMetrizable :=
  ⟨CofiniteExt.Sp, inferInstance, CofiniteExt.finiteHomeo, CofiniteExt.not_metrizable,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5032
