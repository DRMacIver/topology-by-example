/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5059: a $T_0$ space with homeomorphism fixed-point property, $T_1$, not $T_2$

We prove `FrontierMined.HomeomorphismGroupsRowMUA3x046HomeomorphismFixedPointPropertyAndT1AndNotT2`.
The witness is the sum of the cofinite topology on $\mathbb{N}$ and an isolated point. Every
homeomorphism fixes the isolated point, since the connected infinite summand cannot be mapped into
it; both summands are $T_1$; the cofinite topology on $\mathbb{N}$ is not $T_2$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5059

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-- TBE-OP-5059 holds: the sum of the cofinite topology on $\mathbb{N}$ and an isolated point is a
$T_0$ space with homeomorphism fixed-point property, $T_1$, not $T_2$. -/
theorem proved :
    FrontierMined.HomeomorphismGroupsRowMUA3x046HomeomorphismFixedPointPropertyAndT1AndNotT2 :=
  ⟨CU.Sp, inferInstance,
    CU.hfpp,
    inferInstance,
    inferInstance,
    CU.not_t2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5059
