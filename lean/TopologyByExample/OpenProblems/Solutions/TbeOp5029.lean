/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

/-!
# TBE-OP-5029: a $T_0$ space with homeomorphism group not compact-open topological, not connected,
not metrizable

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x016NotCompactOpenHomeoGroupAndNotConnectedAndNHC278E7`.
The witness is the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on $\mathbb{Z}$
and an isolated point. Inversion is discontinuous in the compact-open topology on the homeomorphisms
of $\mathbb{Z}^u$, and this passes to the sum because $f \mapsto f \oplus \mathrm{id}$ is a
homomorphism whose composite with restriction to the summand is an embedding; the sum of two
nonempty spaces is disconnected; $\mathbb{Z}^u$ is not $T_1$.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5029

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
open TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5029 holds: the sum $\mathbb{Z}^u \oplus 1$ of the upper (right order) topology on
$\mathbb{Z}$ and an isolated point is a $T_0$ space with homeomorphism group not compact-open
topological, not connected, not metrizable. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x016NotCompactOpenHomeoGroupAndNotConnectedAndNHC278E7 :=
  ⟨ZU.Sp, inferInstance,
    ZU.not_compactOpen,
    ZU.not_preconnected,
    ZU.not_metrizable,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5029
