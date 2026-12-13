/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5049: a $T_0$ space with compact-open topological homeomorphism group, countable dense
homogeneous, not $T_2$

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x036CompactOpenHomeoGroupAndCountableDenseHomogH7ABCA2`.
The witness is the upper (right order) topology on $\omega_1$. Homeomorphisms preserve the
specialization order, and $\omega_1$ has no nontrivial order automorphism, so the space is rigid and
its (trivial) homeomorphism group is a topological group; no countable set is dense, so countable
dense homogeneity holds vacuously; upper topologies are not $T_1$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5049

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5049 holds: the upper (right order) topology on $\omega_1$ is a $T_0$ space with
compact-open topological homeomorphism group, countable dense homogeneous, not $T_2$. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x036CompactOpenHomeoGroupAndCountableDenseHomogH7ABCA2 :=
  ⟨UpperOmegaOne, inferInstance,
    W.compactOpen,
    upperOmegaOne_cdh,
    inferInstance,
    W.not_t2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5049
