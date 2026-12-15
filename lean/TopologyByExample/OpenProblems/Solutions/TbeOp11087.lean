/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.LexicographicPlaneGroup

/-!
# Resolution of `TBE-OP-11087`

The lexicographic plane `ℝ ×ₗ ℝ` (`TopologyByExample.LexicographicPlane.X`) is a linearly orderable
topological group without a countable dispersion set, which resolves `TBE-OP-11087` affirmatively
in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.OpenProblems.FrontierMined TopologyByExample.LexicographicPlane

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11087

/-- Resolution of `TBE-OP-11087`: the lexicographic plane `ℝ ×ₗ ℝ` is a linearly orderable
topological group without a countable dispersion set. -/
theorem curated100Frontier11087 : Curated100Frontier11087 :=
  ⟨X, productTopology, admitsTopologicalGroupStructure_X, linearlyOrderable_X,
    not_hasCountableDispersionSet_X⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11087
