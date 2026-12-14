/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.Spaces.DiagonalSequenceLine

/-!
# A locally compact submetrizable space failing countable metacompactness

The diagonal sequence line `TopologyByExample.DiagonalSequenceLine` is functionally
Hausdorff and locally compact but not countably metacompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open TopologyByExample.DiagonalSequenceLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6724

/-- A functionally Hausdorff locally compact space failing countable metacompactness. -/
theorem op6724 : FrontierMined.Curated100Frontier6724 :=
  ⟨DiagonalSequenceLine, inferInstance, functionallyHausdorffSpace, locallyCompactSpace,
    not_countablyMetacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6724
