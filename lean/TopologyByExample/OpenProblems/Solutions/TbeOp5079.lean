/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5079: a $T_0$ space with not abelian, compact-open topological homeomorphism group, no
homeomorphism fixed-point property, not $T_1$

We prove
`FrontierMined.HomeomorphismGroupsRowMUA4x066NotAbelianHomeomorphismGroupAndCompactOpenHH857A1E`.
The witness is the product of a three-point discrete space and the Sierpiński space. Permutations of
the discrete factor give homeomorphisms, so the group contains the non-abelian group $S_3$ and a
fixed-point-free rotation; the homeomorphism group of a finite $T_0$ space is a topological group in
the compact-open topology; the Sierpiński space is not $T_1$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5079

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5079 holds: the product of a three-point discrete space and the Sierpiński space is a
$T_0$ space with not abelian, compact-open topological homeomorphism group, no homeomorphism
fixed-point property, not $T_1$. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x066NotAbelianHomeomorphismGroupAndCompactOpenHH857A1E :=
  ⟨FP.Sp, inferInstance,
    FP.not_abelian,
    FP.compactOpen,
    FP.not_hfpp,
    inferInstance,
    FP.not_t1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5079
