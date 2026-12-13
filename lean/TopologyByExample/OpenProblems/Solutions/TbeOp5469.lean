/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-!
# TBE-OP-5469: CDH, not homogeneous, linearly orderable, locally compact, not totally disconnected

We prove
`FrontierMined.PolishSpacesRowMUA5x118NotTotallyDisconnectedAndLocallyCompactAndNotHomogHE785A3`
using `ℤ ⊕ ℝ`. The lexicographic sum order `Sum.Lex ℤ ℝ` induces the disjoint-sum topology, so it
is linearly orderable; it is locally compact Polish, not totally disconnected (containing `ℝ`),
not homogeneous (having both isolated and non-isolated points), and countable dense homogeneous.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5469

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5469: `ℤ ⊕ ℝ` is a locally compact, linearly orderable, countable dense homogeneous,
non-homogeneous, non-totally-disconnected Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA5x118NotTotallyDisconnectedAndLocallyCompactAndNotHomogHE785A3 :=
  ⟨ℤ ⊕ ℝ, inferInstance, inferInstance, lexIntReal_cdh, lexIntReal_not_homogeneous,
    lexIntReal_linearlyOrderable, locallyCompact_sum, inferInstance,
    not_totallyDisconnected_sum_right real_not_totallyDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5469
