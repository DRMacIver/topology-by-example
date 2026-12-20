/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerConsequences
public import TopologyByExample.OpenProblems.Resolved.MengerProductApplication

/-!
# Miller principle applications to selection problems

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.Miller

open SelectionPrinciples SelectionAndReals

/-- The positive consistency direction of TBE-OP-0145 under the three
jointly certified Miller principles. -/
theorem productive (h : MillerReaping ∧ MillerGrouping ∧ MillerApproximation) :
    MengerConsistentlyProductive :=
  op0145_iff_mengerProductive.mpr (mengerProductive_of_miller h)

/-- The positive consistency direction of TBE-OP-2177 under the same
three hypotheses. -/
theorem additive (h : MillerReaping ∧ MillerGrouping ∧ MillerApproximation) :
    SfinOmegaOmegaConsistentlyAdditive :=
  op2177_of_mengerProductive (mengerProductive_of_miller h)

end TopologyByExample.OpenProblems.Solutions.Miller
