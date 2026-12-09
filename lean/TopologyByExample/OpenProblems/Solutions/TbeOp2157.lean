/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1315

/-!
# Compact zero-dimensional partial two-point sets need not extend

We disprove `Opit1MobiOrderedCpMauldin.MauldinCompactZeroDimPartialTwoPointSetExtendable`: some
compact zero-dimensional subset of the plane meeting each line in at most two points lies in no
set meeting each line in exactly two points. The counterexample is the one of
`TbeOp1315.compact_counterexample`, after J. J. Dijkstra and J. van Mill, *Two point set
extensions — a counterexample*, Proc. Amer. Math. Soc. 125 (1997).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2157

/-- The compact version of Mauldin's question also has a negative answer. -/
theorem disproved : ¬ MauldinCompactZeroDimPartialTwoPointSetExtendable := by
  intro h
  obtain ⟨P, hc, hP, hdim, hM⟩ := TbeOp1315.compact_counterexample
  obtain ⟨M, hPM, hM2⟩ := h P hc hP hdim
  exact hM M hPM hM2

end TopologyByExample.OpenProblems.Solutions.TbeOp2157
