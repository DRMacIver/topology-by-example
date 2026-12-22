/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MillerSolutions
public import TopologyByExample.Theorems.MillerConsequencesFree
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.Resolved.SelectionAndReals

/-!
# Menger invariance among M-equivalent Lindelöf spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.Miller

open CoverGames SelectionPrinciples SpmAndArxivSurveys

/-- Menger productivity among separable metrizable spaces rules out
a pair of M-equivalent Lindelöf Tychonoff spaces differing on Menger. -/
theorem invariant_of_productive (hp : MengerProductive) :
    ¬ SpmMengerNotMInvariantLindelof := by
  rintro ⟨X, Y, _, _, _, _, _, _, ⟨G, _, _, _, _, i, j, hi, _, hx, hy⟩, hm, hn⟩
  exact hn (TbeOp0145.isMengerSpace_iff_wins.mpr
    (hp.menger_of_markov hi.continuous hx hy (TbeOp0145.isMengerSpace_iff_wins.mp hm)))

/-- TBE-OP-3439, the negative direction under the jointly consistent
Miller principles. -/
theorem invariant (h : MillerReaping ∧ MillerGrouping ∧ MillerApproximation) :
    ¬ SpmMengerNotMInvariantLindelof :=
  invariant_of_productive (mengerProductive_of_miller h)

end TopologyByExample.OpenProblems.Solutions.Miller
