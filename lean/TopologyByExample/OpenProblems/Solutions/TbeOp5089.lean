/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5089: a $T_0$ space with not countable dense homogeneous, not homogeneous, strongly locally
homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x076NotHomogeneousAndStronglyLocallyHomogeneousH0967E9`.
The witness is the sum of the cofinite topology on $\mathbb{N}$ and an isolated point.
Homeomorphisms preserve the connected summand, so the space is not homogeneous; every permutation of
a cofinite space supported in an open set is a homeomorphism, so the sum is strongly locally
homogeneous; the space is countable and not discrete, so it is not countable dense homogeneous.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5089

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5089 holds: the sum of the cofinite topology on $\mathbb{N}$ and an isolated point is a
$T_0$ space with not countable dense homogeneous, not homogeneous, strongly locally homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x076NotHomogeneousAndStronglyLocallyHomogeneousH0967E9 :=
  ⟨CU.Sp, inferInstance,
    CU.not_cdh,
    CU.not_homogeneous,
    CU.slh,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5089
