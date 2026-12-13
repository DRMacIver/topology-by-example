/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5063: a $T_0$ space with not connected, homogeneous, not strongly locally homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x050HomogeneousAndNotStronglyLocallyHomogeneousH837679`.
The witness is the sum of two copies of the upper (right order) topology on $\mathbb{Z}$.
Translations within a copy and the swap of the copies act transitively; strong local homogeneity of
the sum would pass to $\mathbb{Z}^u$, a $T_0$ space with abelian homeomorphism group that is not
discrete.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5063

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5063 holds: the sum of two copies of the upper (right order) topology on $\mathbb{Z}$ is
a $T_0$ space with not connected, homogeneous, not strongly locally homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x050HomogeneousAndNotStronglyLocallyHomogeneousH837679 :=
  ⟨ZZ.Sp, inferInstance,
    ZZ.not_preconnected,
    ZZ.homogeneous,
    ZZ.not_slh,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5063
