/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5052: a $T_0$ space with uncountable homeomorphism group, no homeomorphism fixed-point
property, not metrizable, not strongly locally homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA4x039NotCountableHomeomorphismGroupAndNotHomeomoHEE0411`.
The witness is the sum of the upper (right order) topology on $\mathbb{Z}$ and a countably infinite
discrete space. All permutations of the discrete summand are homeomorphisms; a translation on
$\mathbb{Z}^u$ together with a fixed-point-free permutation of $\mathbb{N}$ has no fixed point;
$\mathbb{Z}^u$ is not $T_1$; strong local homogeneity of the sum would pass to $\mathbb{Z}^u$, a
$T_0$ space with abelian homeomorphism group that is not discrete.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5052

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5052 holds: the sum of the upper (right order) topology on $\mathbb{Z}$ and a countably
infinite discrete space is a $T_0$ space with uncountable homeomorphism group, no homeomorphism
fixed-point property, not metrizable, not strongly locally homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x039NotCountableHomeomorphismGroupAndNotHomeomoHEE0411 :=
  ⟨ZD.Sp, inferInstance,
    ZD.not_countableHomeo,
    ZD.not_hfpp,
    ZD.not_metrizable,
    ZD.not_slh,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5052
