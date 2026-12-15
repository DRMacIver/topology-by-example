/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.ParacompactSigmaLocallyFinite

/-!
# TBE-OP-10524

No space is countably paracompact, has a σ-locally
finite base, and is not paracompact.

The lemmas are in `TopologyByExample.ParacompactSigmaLocallyFinite`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.ParacompactSigmaLocallyFinite

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10524

/-- Resolution of `TBE-OP-10524` (negative): no space is countably paracompact, has a σ-locally
finite base, and is not paracompact. -/
theorem not_curated100Frontier10524 : ¬ Curated100Frontier10524 := by
  rintro ⟨X, _, hcp, hσ, hnp⟩
  exact hnp paracompactSpace_of_sigmaLocallyFiniteBase

end TopologyByExample.OpenProblems.Solutions.TbeOp10524
