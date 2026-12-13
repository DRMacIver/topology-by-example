/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5070: a $T_0$ space with not homogeneous, not metrizable, open orbits

We prove `FrontierMined.HomeomorphismGroupsRowMUA3x057NotHomogeneousAndOpenOrbitsAndNotMetrizable`.
The witness is the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on $\mathbb{Z}$
and an isolated point. Homeomorphisms preserve the connected summand and so fix the isolated point;
the orbits ($\mathbb{Z}^u$ and the point) are open; $\mathbb{Z}^u$ is not $T_1$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5070

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-- TBE-OP-5070 holds: the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on
$\mathbb{Z}$ and an isolated point is a $T_0$ space with not homogeneous, not metrizable, open
orbits. -/
theorem proved :
    FrontierMined.HomeomorphismGroupsRowMUA3x057NotHomogeneousAndOpenOrbitsAndNotMetrizable :=
  ⟨ZU.Sp, inferInstance,
    ZU.not_homogeneous,
    ZU.not_metrizable,
    ZU.openOrbits,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5070
