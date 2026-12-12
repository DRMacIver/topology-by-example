/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness
public import TopologyByExample.OpenProblems.Solutions.TbeOp5560

/-!
# TBE-OP-5561: Collapsed Bernstein set is not weakly locally compact

`CollapsedBernstein.Space` is Lindelöf (`CollapsedBernstein.lindelofSpace`). If it were weakly
locally compact, then it would be σ-compact, contradicting TBE-OP-5560. This is a short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5561

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5561: `CollapsedBernstein.Space` is not weakly locally compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchCollapsedBernsteinSetHasWeaklyLocallyCompact := by
  intro h
  have : WeaklyLocallyCompactSpace CollapsedBernstein.Space := h
  have : LindelofSpace CollapsedBernstein.Space := CollapsedBernstein.lindelofSpace
  exact TbeOp5560.disproved sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5561
