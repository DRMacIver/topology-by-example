/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5080: a $T_0$ space with homeomorphism group not compact-open topological, not connected,
not $T_2$

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x067NotCompactOpenHomeoGroupAndNotT2AndNotConnected`. The
witness is the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on $\mathbb{Z}$ and
an isolated point. Inversion is discontinuous in the compact-open topology on the homeomorphisms of
$\mathbb{Z}^u$, and this passes to the sum because $f \mapsto f \oplus \mathrm{id}$ is a
homomorphism whose composite with restriction to the summand is an embedding; $\mathbb{Z}^u$ is not
$T_1$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5080

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-- TBE-OP-5080 holds: the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on
$\mathbb{Z}$ and an isolated point is a $T_0$ space with homeomorphism group not compact-open
topological, not connected, not $T_2$. -/
theorem proved :
    FrontierMined.HomeomorphismGroupsRowMUA3x067NotCompactOpenHomeoGroupAndNotT2AndNotConnected :=
  ⟨ZU.Sp, inferInstance,
    ZU.not_compactOpen,
    ZU.not_preconnected,
    inferInstance,
    ZU.not_t2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5080
