/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import TopologyByExample.OpenProblems.Resolved.GapTightness
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The locally convex version of the tightness embedding problem

The counterexample to TBE-OP-1094 given by Evgenii Pavlov using a
coherent gap also settles TBE-OP-2281. Forget local convexity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.ConvexGap

/-- No such representation exists even among general real topological vector spaces. -/
theorem op2281 :
    ¬ Opit1MobiOrderedCpMauldin.CountableTightnessClosedInCountablyTightLctvs := by
  intro h
  apply FrechetGap.op1094
  intro X _ ht hc
  obtain ⟨E, a, m, t, e, he, hct, hf⟩ := h X ht hc
  exact ⟨E, a, m, t, e, he.1, hct, hf⟩

assert_standard_axioms op2281

end TopologyByExample.OpenProblems.Resolved.ConvexGap
