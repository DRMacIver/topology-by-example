/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5069: a $T_0$ space with homeomorphism fixed-point property, open orbits, not strongly
locally homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x056OpenOrbitsAndHomeomorphismFixedPointPropertHD3CEB2`.
The witness is the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on $\mathbb{Z}$
and an isolated point. Every homeomorphism fixes the isolated point, since the connected summand
$\mathbb{Z}^u$ cannot be mapped into it; the orbits ($\mathbb{Z}^u$ and the point) are open; strong
local homogeneity of the sum would pass to $\mathbb{Z}^u$, a $T_0$ space with abelian homeomorphism
group that is not discrete.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5069

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5069 holds: the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on
$\mathbb{Z}$ and an isolated point is a $T_0$ space with homeomorphism fixed-point property, open
orbits, not strongly locally homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x056OpenOrbitsAndHomeomorphismFixedPointPropertHD3CEB2 :=
  ⟨ZU.Sp, inferInstance,
    ZU.hfpp,
    ZU.openOrbits,
    ZU.not_slh,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5069
