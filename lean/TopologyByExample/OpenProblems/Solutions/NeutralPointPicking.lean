/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.Theorems.GameNeutral

/-!
# A countable Hausdorff space with a neutral point-picking game

The space and its properties are in `TopologyByExample.Theorems.GameNeutral`; this file applies the
result to the catalogue statement.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.NeutralPointPicking

/-- TBE-OP-0624. In ZFC neither player has a winning strategy on this space. -/
public theorem op0624 : PearlTopologyProceedings1.PearlY01NeutralPointPickingGameZfc :=
  BranchGame.exists_neutral_space

end TopologyByExample.OpenProblems.Solutions.NeutralPointPicking
