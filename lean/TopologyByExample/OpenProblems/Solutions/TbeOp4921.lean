/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
public import TopologyByExample.Theorems.CdhSigmaCompactLocallyCompact

/-!
# Thin wrapper for TBE-OP-4921 importing `CdhSigmaCompactLocallyCompact`
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4921

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-4921: every σ-compact, second-countable Hausdorff countable dense homogeneous space is
locally compact. -/
theorem proved : SharpnessSigmaCompactSecondCountableT2CdhLocallyCompactNoBaire :=
  fun _ _ _ _ _ _ ↦ TopologyByExample.CdhLocallyCompact.locallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp4921
