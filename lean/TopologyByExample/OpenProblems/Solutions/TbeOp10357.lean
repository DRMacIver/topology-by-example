/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.CoarseBetaSpace

/-!
# TBE-OP-10357

The coarsened `βℕ` is locally relatively compact,
sequentially discrete, and not Baire.

The witness and lemmas are in `TopologyByExample.CoarseBetaSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.CoarseBetaSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10357

/-- `Curated100Frontier10357` holds: the coarsened `βℕ` is locally relatively compact,
sequentially discrete, and not Baire. -/
theorem curated100Frontier10357 : OpenProblems.FrontierMined.Curated100Frontier10357 :=
  ⟨CoarseBeta, inferInstance, locallyRelativelyCompactSpace, inferInstance, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10357
