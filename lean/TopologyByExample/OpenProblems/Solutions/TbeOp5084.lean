/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5084: a $T_0$ space with finite, not connected, homeomorphism fixed-point property

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x071HomeomorphismFixedPointPropertyAndNotConnecH83A94F`.
The witness is the sum of the Sierpiński space and an isolated point. Homeomorphisms preserve the
connected two-point summand, and both summands are rigid, so the space is rigid, and a rigid
nonempty space has the fixed-point property.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5084

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5084 holds: the sum of the Sierpiński space and an isolated point is a $T_0$ space with
finite, not connected, homeomorphism fixed-point property. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x071HomeomorphismFixedPointPropertyAndNotConnecH83A94F :=
  ⟨PU.Sp, inferInstance,
    PU.not_preconnected,
    inferInstance,
    PU.hfpp,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5084
