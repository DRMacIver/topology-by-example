/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.TbeOp5642

/-!
# TBE-OP-5643: K-modified Hewitt corkscrew is not σ-compact

By TBE-OP-5642, `KModifiedHewittCorkscrew.Space` is not Lindelöf, so it cannot be σ-compact. This
is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5643

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5643: `KModifiedHewittCorkscrew.Space` is not σ-compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchKModifiedHewittCorkscrewHasSigmaCompact := by
  intro h
  have : SigmaCompactSpace KModifiedHewittCorkscrew.Space := h
  exact TbeOp5642.not_lindelofSpace inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5643
