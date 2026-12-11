/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Solutions.TbeOp2737

/-!
# The omega-modification of a scattered Sokolov compactum

Evgenii Pavlov's solution of TBE-OP-2737 applies to every scattered compact
Hausdorff space, so the Sokolov hypothesis in TBE-OP-3890 can be dropped.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.ProblemImplications

open QagtPartQ2

/-- Tkachuk's Problem 53 follows from Problem 51 by dropping the Sokolov hypothesis. -/
public theorem op3890 : TkachukScatteredSokolovCompactOmegaModMonotonicallySokolov :=
  fun K _ hcompact hHausdorff hscattered _ ↦ TbeOp2737.proved K hcompact hHausdorff hscattered

end TopologyByExample.OpenProblems.Solutions.ProblemImplications
