/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5042: a $T_0$ space with not countable dense homogeneous, not homogeneous, open orbits

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x029NotHomogeneousAndOpenOrbitsAndNotCountableDH142ED2`.
The witness is the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on $\mathbb{Z}$
and an isolated point. Homeomorphisms preserve the connected summand and so fix the isolated point;
the orbits ($\mathbb{Z}^u$ and the point) are open; the space is countable and not discrete, so
removing a non-isolated point gives a countable dense set not equivalent to the whole space.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5042

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5042 holds: the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on
$\mathbb{Z}$ and an isolated point is a $T_0$ space with not countable dense homogeneous, not
homogeneous, open orbits. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x029NotHomogeneousAndOpenOrbitsAndNotCountableDH142ED2 :=
  ⟨ZU.Sp, inferInstance,
    ZU.not_cdh,
    ZU.not_homogeneous,
    ZU.openOrbits,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5042
