/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5034: a $T_0$ space with homeomorphism fixed-point property, not metrizable, strongly
locally homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x021HomeomorphismFixedPointPropertyAndStronglyLH7E57D6`.
The witness is the sum of the cofinite topology on $\mathbb{N}$ and an isolated point. Every
homeomorphism fixes the isolated point, since the connected infinite summand cannot be mapped into
it; every permutation of a cofinite space supported in an open set is a homeomorphism, so both
summands, and hence the sum, are strongly locally homogeneous; the cofinite topology on $\mathbb{N}$
is not $T_2$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5034

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5034 holds: the sum of the cofinite topology on $\mathbb{N}$ and an isolated point is a
$T_0$ space with homeomorphism fixed-point property, not metrizable, strongly locally homogeneous.
-/
theorem proved :
    HomeomorphismGroupsRowMUA3x021HomeomorphismFixedPointPropertyAndStronglyLH7E57D6 :=
  ⟨CU.Sp, inferInstance,
    CU.hfpp,
    CU.not_metrizable,
    CU.slh,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5034
