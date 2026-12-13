/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5027: a $T_0$ space with homeomorphism fixed-point property, open orbits, not $T_2$

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x014OpenOrbitsAndHomeomorphismFixedPointPropertH421487`.
The witness is the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on $\mathbb{Z}$
and an isolated point. Every homeomorphism fixes the isolated point, since the connected
two-point-or-more summand $\mathbb{Z}^u$ cannot be mapped into it; the orbits are $\mathbb{Z}^u$ (on
which the translations act transitively) and the point, both open; and $\mathbb{Z}^u$ is not $T_1$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5027

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5027 holds: the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on
$\mathbb{Z}$ and an isolated point is a $T_0$ space with homeomorphism fixed-point property, open
orbits, not $T_2$. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x014OpenOrbitsAndHomeomorphismFixedPointPropertH421487 :=
  ⟨ZU.Sp, inferInstance,
    ZU.hfpp,
    ZU.openOrbits,
    inferInstance,
    ZU.not_t2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5027
