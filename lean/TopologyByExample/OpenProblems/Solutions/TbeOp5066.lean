/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5066: a $T_0$ space with not countable dense homogeneous, homeomorphism fixed-point
property, strongly locally homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x053HomeomorphismFixedPointPropertyAndStronglyLH10B532`.
The witness is the sum of the cofinite topology on $\mathbb{N}$ and an isolated point. Every
homeomorphism fixes the isolated point; every permutation of a cofinite space supported in an open
set is a homeomorphism, so the sum is strongly locally homogeneous; the space is countable and not
discrete, so removing a non-isolated point gives a countable dense set not equivalent to the whole
space.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5066

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5066 holds: the sum of the cofinite topology on $\mathbb{N}$ and an isolated point is a
$T_0$ space with not countable dense homogeneous, homeomorphism fixed-point property, strongly
locally homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x053HomeomorphismFixedPointPropertyAndStronglyLH10B532 :=
  ⟨CU.Sp, inferInstance,
    CU.not_cdh,
    CU.hfpp,
    CU.slh,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5066
