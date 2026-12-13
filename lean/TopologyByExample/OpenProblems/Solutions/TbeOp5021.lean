/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5021: a $T_0$ space with homeomorphism group not compact-open topological, infinitely many
orbits

We prove
`FrontierMined.HomeomorphismGroupsRowMUA2x008NotCompactOpenHomeoGroupAndNotFinitelyManyOrbits`. The
witness is the sum $\mathbb{Z}^u \oplus \mathbb{N}^u$ of the upper (right order) topologies on
$\mathbb{Z}$ and on $\mathbb{N}$. The two connected summands are not homeomorphic ($\mathbb{N}^u$ is
compact, $\mathbb{Z}^u$ is not), so homeomorphisms preserve them; the rigid infinite summand
$\mathbb{N}^u$ gives infinitely many orbits. Inversion is discontinuous in the compact-open topology
on the homeomorphisms of $\mathbb{Z}^u$, and this passes to the sum because $f \mapsto f \oplus
\mathrm{id}$ is a homomorphism whose composite with restriction to the summand is an embedding.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5021

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-- TBE-OP-5021 holds: the sum $\mathbb{Z}^u \oplus \mathbb{N}^u$ of the upper (right order)
topologies on $\mathbb{Z}$ and on $\mathbb{N}$ is a $T_0$ space with homeomorphism group not
compact-open topological, infinitely many orbits. -/
theorem proved :
    FrontierMined.HomeomorphismGroupsRowMUA2x008NotCompactOpenHomeoGroupAndNotFinitelyManyOrbits :=
  ⟨ZN.Sp, inferInstance,
    ZN.not_compactOpen,
    ZN.not_finitelyManyOrbits,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5021
