/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5081: a $T_0$ space with not connected, infinitely many orbits, not $T_1$

We prove `FrontierMined.HomeomorphismGroupsRowMUA3x068NotFinitelyManyOrbitsAndNotT1AndNotConnected`.
The witness is the sum $\mathbb{Z}^u \oplus \mathbb{N}^u$ of the upper (right order) topologies on
$\mathbb{Z}$ and on $\mathbb{N}$. The two connected summands are not homeomorphic ($\mathbb{N}^u$ is
compact, $\mathbb{Z}^u$ is not), so homeomorphisms preserve them, and the rigid infinite summand
$\mathbb{N}^u$ gives infinitely many orbits; upper topologies are not $T_1$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5081

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-- TBE-OP-5081 holds: the sum $\mathbb{Z}^u \oplus \mathbb{N}^u$ of the upper (right order)
topologies on $\mathbb{Z}$ and on $\mathbb{N}$ is a $T_0$ space with not connected, infinitely many
orbits, not $T_1$. -/
theorem proved :
    FrontierMined.HomeomorphismGroupsRowMUA3x068NotFinitelyManyOrbitsAndNotT1AndNotConnected :=
  ⟨ZN.Sp, inferInstance,
    ZN.not_preconnected,
    ZN.not_finitelyManyOrbits,
    inferInstance,
    ZN.not_t1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5081
