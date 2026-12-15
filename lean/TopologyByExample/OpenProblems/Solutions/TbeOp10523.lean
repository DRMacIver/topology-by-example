/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.MetacompactnessSigmaLocallyFiniteBase

/-!
# No countably metacompact space with a σ-locally finite base fails to be metacompact (TBE-OP-10523)

A countably metacompact space with a σ-locally finite base is metacompact
(`TopologyByExample.metacompactSpace_of_countablyMetacompactSpace_of_sigmaLocallyFiniteBase`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10523

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-10523: no space is countably metacompact, has a σ-locally finite base and fails to be
metacompact. -/
theorem not_curated100Frontier10523 : ¬Curated100Frontier10523 := by
  rintro ⟨X, _, _, _, hX⟩
  exact hX metacompactSpace_of_countablyMetacompactSpace_of_sigmaLocallyFiniteBase

end TopologyByExample.OpenProblems.Solutions.TbeOp10523
