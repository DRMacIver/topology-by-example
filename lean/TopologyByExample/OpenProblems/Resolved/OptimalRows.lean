/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.JournalFollowUps
public import TopologyByExample.Theorems.Transversal.Optimal.Realization
public import TopologyByExample.Forcing.RowBounds.Certificate
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Optimal realisations below the continuum

The model question TBE-OP-11786 has an affirmative answer. One
hypothesis gives both the strict inequality and the realisations,
with no claim about countable powers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.OptimalRows

open Forcing JournalFollowUps

/-- A single hypothesis implies all parts of the catalogue statement. -/
theorem answer : RowBounds.Hypothesis → OptimalRowIdealsBelowContinuum :=
  fun h ↦ ⟨h.pseudoIntersectionNumber_lt_continuum, fun _ _ _ hc ↦
    Alpha.Triple.realize_of_bounds h hc⟩

/-- Certificate for exactly the hypothesis used above. -/
noncomputable def certificate : ConsistentWithZFC RowBounds.Hypothesis :=
  Classical.choice RowBounds.consistent

assert_standard_axioms answer
assert_standard_axioms certificate

end TopologyByExample.OpenProblems.Resolved.OptimalRows
