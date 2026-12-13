/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5017: a $T_0$ space with countable homeomorphism group, not abelian, not torsion

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x004CountableHomeomorphismGroupAndNotAbelianHomH1D3651`.
The witness is the sum of the upper (right order) topology on $\mathbb{Z}$ and a three-point
discrete space. Homeomorphisms preserve the connected summand, so the group is $\mathbb{Z} \times
S_3$ (translations times permutations): countable, not abelian, and the translations have infinite
order.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5017

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5017 holds: the sum of the upper (right order) topology on $\mathbb{Z}$ and a three-point
discrete space is a $T_0$ space with countable homeomorphism group, not abelian, not torsion. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x004CountableHomeomorphismGroupAndNotAbelianHomH1D3651 :=
  ⟨ZF.Sp, inferInstance,
    ZF.not_abelian,
    ZF.countableHomeo,
    inferInstance,
    ZF.not_torsion⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5017
