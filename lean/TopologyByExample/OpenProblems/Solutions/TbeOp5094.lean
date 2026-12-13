/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5094: a $T_0$ space with not compact, finite homeomorphism group, homeomorphism fixed-point
property, not rigid, $T_1$

We prove
`FrontierMined.HomeomorphismGroupsRowMUA5x081NotRigidAndFiniteHomeomorphismGroupAndHomeoH5EA7D9`.
The witness is the sum of the rigid open dendrite and a two-point discrete space. Homeomorphisms
preserve the connected summand, which is rigid, so the group is that of the two-point space: finite
and nontrivial; every homeomorphism fixes the dendrite pointwise; the open dendrite is not compact.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5094

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5094 holds: the sum of the rigid open dendrite and a two-point discrete space is a $T_0$
space with not compact, finite homeomorphism group, homeomorphism fixed-point property, not rigid,
$T_1$. -/
theorem proved :
    HomeomorphismGroupsRowMUA5x081NotRigidAndFiniteHomeomorphismGroupAndHomeoH5EA7D9 :=
  ⟨DB.Sp, inferInstance,
    DB.not_compact,
    DB.finiteHomeo,
    DB.hfpp,
    DB.not_rigid,
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5094
