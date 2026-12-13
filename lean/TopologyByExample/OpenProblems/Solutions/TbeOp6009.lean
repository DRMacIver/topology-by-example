/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeqCompactCorkscrewHomeomorphisms
public import TopologyByExample.OpenProblems.CompactOpenQuestions

/-!
# TBE-OP-6009

The construction and proof are in `TopologyByExample.Spaces.SeqCompactCorkscrewHomeomorphisms`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6009

/-- The catalogue statement follows from the space calculation. -/
theorem disproved : ¬ CompactOpenQuestions.CompactOpenGroupSeqCompactTychonoffCorkscrew :=
  not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp6009
