/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5046: a $T_0$ space with homeomorphism group not compact-open topological, countable dense
homogeneous, not strongly 2-homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x033NotCompactOpenHomeoGroupAndNotStrongly2HomoH5815B7`.
The witness is the sum of the upper (right order) topologies on $\omega_1$ and on $\mathbb{Z}$. The
two connected summands are not homeomorphic (the first is compact), so homeomorphisms preserve them
and the space is not homogeneous, hence not strongly 2-homogeneous; the first summand has no
countable dense subset, so neither has the sum and countable dense homogeneity holds vacuously;
inversion is discontinuous in the compact-open topology on the homeomorphisms of $\mathbb{Z}^u$, and
this passes to the sum.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5046

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5046 holds: the sum of the upper (right order) topologies on $\omega_1$ and on
$\mathbb{Z}$ is a $T_0$ space with homeomorphism group not compact-open topological, countable dense
homogeneous, not strongly 2-homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x033NotCompactOpenHomeoGroupAndNotStrongly2HomoH5815B7 :=
  ⟨W.WZ, inferInstance,
    W.wz_not_compactOpen,
    W.wz_cdh,
    not_s2h_of_not_homogeneous W.wz_not_homogeneous,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5046
