/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5033: a $T_0$ space with not connected, open orbits, not strongly locally homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x020OpenOrbitsAndNotStronglyLocallyHomogeneousAHD322EA`.
The witness is the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on $\mathbb{Z}$
and an isolated point. The orbits are $\mathbb{Z}^u$ and the isolated point, both open; strong local
homogeneity of the sum would pass to $\mathbb{Z}^u$, a $T_0$ space with abelian homeomorphism group
that is not discrete.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5033

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5033 holds: the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on
$\mathbb{Z}$ and an isolated point is a $T_0$ space with not connected, open orbits, not strongly
locally homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x020OpenOrbitsAndNotStronglyLocallyHomogeneousAHD322EA :=
  ⟨ZU.Sp, inferInstance,
    ZU.not_preconnected,
    ZU.openOrbits,
    ZU.not_slh,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5033
