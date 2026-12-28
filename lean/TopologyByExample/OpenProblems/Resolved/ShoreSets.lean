/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShoreSets.Obstruction
public import TopologyByExample.OpenProblems.Opit2Ch18To37

/-!
# Disjoint closed shore sets need not have a shore union

The negative answer is due to Bobok, Marciňa, Pyrih and Vejnar,
*Union of shore sets in a dendroid*, Topology Appl. 161 (2014), 206–214.
Here we give a direct construction using a quotient of a family of intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set TopologyByExample.ShoreSets

namespace TopologyByExample.OpenProblems.Solutions.ShoreSetsExample

/-- The quotient of the family of intervals is a dendroid. -/
theorem dendroid : IsDendroid Space := by
  have h : IsContinuum Space := ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩
  exact ⟨⟨h, inferInstance⟩, arcConnected, h, fun _ _ ha hb ↦
    hereditarilyUnicoherent ha.1 ha.2.isPreconnected hb.1 hb.2.isPreconnected⟩

/-- The two disjoint marked levels refute the union assertion of TBE-OP-3336. -/
theorem not_union : ¬ Opit2Ch18To37.IllanesUnionTwoDisjointClosedShoreSetsIsShore := by
  let _ := ShoreSets.metric
  intro h
  exact not_isShoreSet_union (h Space dendroid (marks false) (marks true)
    (isClosed_marks false) (isClosed_marks true) disjoint_marks
    (isShoreSet_marks false) (isShoreSet_marks true))

end TopologyByExample.OpenProblems.Solutions.ShoreSetsExample
