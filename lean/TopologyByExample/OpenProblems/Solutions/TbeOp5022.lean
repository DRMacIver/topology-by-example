/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.TbeOp5020
public import TopologyByExample.OpenProblems.Solutions.TbeOp5599

/-!
# TBE-OP-5022: a CDH, not strongly locally homogeneous space, uncountably many homeomorphisms

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA3x009NotCountableHomeomorphismGroupAndNotStronglHF9ADD9`.
The witness is the either-or space (the sum of the open extension of the discrete reals and a
two-point discrete space): it is $T_0$, countable dense homogeneous and not strongly locally
homogeneous (`TbeOp5020.cdh_eitherOr`, `TbeOp5020.not_slh_eitherOr`), and its homeomorphism group
is uncountable (`TbeOp5599.disproved`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5022

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5022 holds, witnessed by the either-or space. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x009NotCountableHomeomorphismGroupAndNotStronglHF9ADD9 :=
  ⟨_, inferInstance, TbeOp5020.cdh_eitherOr, TbeOp5599.disproved, TbeOp5020.not_slh_eitherOr,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5022
