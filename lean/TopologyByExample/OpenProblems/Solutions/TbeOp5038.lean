/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5038: a $T_0$ space with abelian homeomorphism group, countable dense homogeneous, not
uniquely homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x025AbelianHomeomorphismGroupAndNotUniquelyHomoH115A0F`.
The witness is the upper (right order) topology on $\omega_1$. Homeomorphisms preserve the
specialization order, and $\omega_1$ has no nontrivial order automorphism, so the space is rigid:
its homeomorphism group is trivial and it is not homogeneous; every countable subset of $\omega_1$
is bounded, so no countable set is dense and countable dense homogeneity holds vacuously.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5038

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5038 holds: the upper (right order) topology on $\omega_1$ is a $T_0$ space with abelian
homeomorphism group, countable dense homogeneous, not uniquely homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x025AbelianHomeomorphismGroupAndNotUniquelyHomoH115A0F :=
  ⟨UpperOmegaOne, inferInstance,
    W.abelian,
    upperOmegaOne_cdh,
    inferInstance,
    not_uh_of_not_homogeneous W.not_homogeneous⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5038
