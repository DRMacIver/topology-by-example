/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.Spaces.OrientationSelection
public import TopologyByExample.Spaces.OrientationDegrees

/-!
# Closed pseudocharacter in almost hereditarily Lindelöf spaces

For TBE-OP-2548 take the space of finite orientations with one plain
vertex for each subset of the power set of the natural numbers. The
closed pseudocharacter exceeds the continuum at every vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal hiding univ
open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Resolved

/-- A Hausdorff almost hereditarily Lindelöf space can have closed pseudocharacter
strictly above the continuum, refuting the bound of TBE-OP-2548. -/
theorem not_bellaAlmostHereditarilyLindelofClosedPseudocharLeC :
    ¬ BellaAlmostHereditarilyLindelofClosedPseudocharLeC := by
  intro h
  let A := Set (Set ℕ)
  let X := OrientationSpace A
  have hbound : topClosedPseudocharacter X ≤ 𝔠 :=
    h X inferInstance OrientationSpace.almostHereditarilyLindelof
  have hle : Cardinals.closedPseudocharacter X ≤ 𝔠 :=
    max_le aleph0_le_continuum hbound
  have hlarge : 𝔠 < #A := by
    rw [show A = Set (Set ℕ) from rfl, mk_set, mk_set_nat]
    exact cantor _
  exact hlarge.not_ge (OrientationSpace.mk_le_closedPseudocharacter.trans hle)

end TopologyByExample.OpenProblems.Resolved
