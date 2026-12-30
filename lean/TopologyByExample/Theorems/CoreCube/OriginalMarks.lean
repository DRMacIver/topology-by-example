/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.GridMarks
public import TopologyByExample.Theorems.CoreCube.Parameters
public import TopologyByExample.Theorems.CoreBase.Realization

/-!
# The all-rational marking as a special case

Use the row labels and the two distinguished sites of the original
construction. The resulting design is definitionally the same one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoreCube

open CoreBase

variable {F : Type} [TopologicalSpace F] [Countable F] [T0Space F]
  [PathConnectedSpace F] [AlexandrovDiscrete F] (v : F × Grid) (P C Q N u : Bool)

/-- Mark every rational time at every available vertex, using the original activation rule. -/
def originalMarks : GridMarks v P C Q where
  D := CoreBase.Space.marks v P C Q
  count := CoreBase.Space.countable_marks
  rational := Set.Subset.rfl
  axis _ h _ := h
  active := CoreBase.Space.active v P C Q N
  early _ h := Or.inr h
  code := (design (CoreBase.Space.data v P C Q N) false).code
  p := (CoreBase.Space.data v P C Q N).p
  q := (CoreBase.Space.data v P C Q N).q

theorem original_design :
    (originalMarks v P C Q N).design u = design (CoreBase.Space.data v P C Q N) u := rfl

end TopologyByExample.CoreCube
