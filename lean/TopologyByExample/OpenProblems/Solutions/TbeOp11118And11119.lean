/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.SupercontinuumPointwiseInt

/-!
# Resolution of `TBE-OP-11118` and `TBE-OP-11119`

Thin wrapper applying `TopologyByExample.SupercontinuumPointwiseInt` to settle `TBE-OP-11118`
and `TBE-OP-11119`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11118And11119

/-- Resolution of `TBE-OP-11118`: the upper-set Alexandrov space on `Set ℝ → ℤ` is
homogeneous, hyperconnected, and has weight exceeding `𝔠`. -/
theorem curated100Frontier11118 : Curated100Frontier11118 :=
  ⟨SupercontinuumPointwiseInt.Space, SupercontinuumPointwiseInt.topology,
    SupercontinuumPointwiseInt.homogeneousSpace,
    SupercontinuumPointwiseInt.preirreducibleSpace,
    SupercontinuumPointwiseInt.not_weightAtMostContinuum⟩

/-- Resolution of `TBE-OP-11119`: the same space is homogeneous, ultraconnected, and has weight
exceeding `𝔠`. -/
theorem curated100Frontier11119 : Curated100Frontier11119 :=
  ⟨SupercontinuumPointwiseInt.Space, SupercontinuumPointwiseInt.topology,
    SupercontinuumPointwiseInt.homogeneousSpace,
    SupercontinuumPointwiseInt.ultraconnectedSpace,
    SupercontinuumPointwiseInt.not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11118And11119
