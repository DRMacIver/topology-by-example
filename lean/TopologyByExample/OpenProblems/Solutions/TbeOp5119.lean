/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5119: a $T_0$ space with abelian homeomorphism group, not connected, not $T_2$

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x106AbelianHomeomorphismGroupAndNotT2AndNotConnected`. The
witness is the sum of the Sierpiński space and an isolated point. Homeomorphisms preserve the
connected two-point summand, and both summands are rigid, so the space is rigid and its
homeomorphism group trivial; the Sierpiński space is not $T_1$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5119

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-- TBE-OP-5119 holds: the sum of the Sierpiński space and an isolated point is a $T_0$ space with
abelian homeomorphism group, not connected, not $T_2$. -/
theorem proved :
    FrontierMined.HomeomorphismGroupsRowMUA3x106AbelianHomeomorphismGroupAndNotT2AndNotConnected :=
  ⟨PU.Sp, inferInstance,
    PU.abelian,
    PU.not_preconnected,
    inferInstance,
    PU.not_t2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5119
