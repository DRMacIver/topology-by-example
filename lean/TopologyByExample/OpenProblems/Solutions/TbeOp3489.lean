/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2252

/-!
# TBE-OP-3489: nearly metacompact on a fixed dense set does not force compactness

We disprove `QagtPartQ2.TartirNearlyMetacompactOnDenseCountablyCompactIsCompact`. The
countably compact Hausdorff space of `TbeOp2252` (a refinement of a product of cubes) is nearly
metacompact on one dense set, the points whose first coordinate has finite support, for every
open cover, and it is not compact. The space is Hausdorff but not regular, which the question as
stated allows. The construction was proposed by OpenAI's Codex; no published source recording
this answer was found. It is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of Lucas
Wiman (lucaswiman), as a corollary of a construction written by OpenAI's Codex (GPT-6.2 Astra);
the proof was checked by Claude agents and by Lean.
-/

public section

open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3489

/-- A countably compact Hausdorff space nearly metacompact on a fixed dense set need not be
compact. -/
theorem disproved : ¬ TartirNearlyMetacompactOnDenseCountablyCompactIsCompact := by
  intro h
  obtain ⟨Y, _, hT2, hcc, hD, hnc⟩ := TbeOp2252.exists_nearlyMetacompactOn_not_compactSpace
  exact hnc (h Y hT2 hcc hD)

end TopologyByExample.OpenProblems.Solutions.TbeOp3489
