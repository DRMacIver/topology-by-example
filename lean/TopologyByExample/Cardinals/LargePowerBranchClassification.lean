/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerBranchFamily
public import TopologyByExample.Cardinals.LargePowerBranchMerge
public import TopologyByExample.Cardinals.LargePowerLayerSpaceRank

/-!
# Exact classification of the Classic Six under GCH

A family with simultaneous high splits provides the missing first-countable
space. Thus under GCH every order satisfying the necessary inequalities and
the arithmetic restrictions occurs, without any further combinatorial
assumption.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Coverage

/-- The branch construction needs only arithmetic at and below the continuum. -/
theorem smallDegree_of_arithmetic (h : BranchTests.Selection.Arithmetic) :
    Realised smallDegree := by
  obtain ⟨f⟩ := BranchTests.exists_family_of_arithmetic h
  exact BranchTests.rank_of_scheme (BranchTests.scheme f)

/-- First countability with c = L = 𝔠 strictly smaller than d = w = |X|. -/
theorem smallDegree_of_gch (h : GCH.{0}) : Realised smallDegree :=
  smallDegree_of_arithmetic (BranchTests.Selection.arithmetic_of_gch h)

/-- Under GCH the 304 candidates are exactly the orders of infinite Hausdorff spaces. -/
theorem gch_classification (h : GCH.{0}) :
    realisedRows.ncard = 304 ∧ ∀ r : Rank8, Realised r ↔ r ∈ gchCandidates :=
  ⟨(core_exact h).mpr (smallDegree_of_gch h), fun _ ↦ realised_iff h (smallDegree_of_gch h)⟩

assert_standard_axioms smallDegree_of_arithmetic
assert_standard_axioms gch_classification

end TopologyByExample.Cardinals.Coverage
