/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.TbeOp5713

/-!
# TBE-OP-5037: a uniquely homogeneous space with uncountable, non-torsion homeomorphism group

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA3x024NotCountableHomeomorphismGroupAndNotTorsionHDF11B9`.
The witness is the library's real layered space `Spaces.RealLayeredSpace.X`: it is $T_0$, uniquely
homogeneous and has an uncountable homeomorphism group (library facts), and its homeomorphism
group is not torsion (`TbeOp5713.disproved`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5037

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5037 holds, witnessed by the real layered space. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x024NotCountableHomeomorphismGroupAndNotTorsionHDF11B9 :=
  ⟨Spaces.RealLayeredSpace.X, inferInstance,
    Spaces.RealLayeredSpace.not_countableHomeomorphismGroup, Spaces.RealLayeredSpace.t0Space,
    TbeOp5713.disproved, Spaces.RealLayeredSpace.unique⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5037
