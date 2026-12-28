/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Theorems.SigmaGroupPiBase

/-!
# The group clause of the Σ-product π-base problem

Apply the point-countable π-base theorem for topological groups.
The separation hypothesis in the question is unnecessary.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

open QagtPartQ2

/-- TBE-OP-3280. A group embedding as a space into a Σ-product of
first-countable spaces has a point-countable π-base. -/
theorem sigmaGroup3280 : TkachukGroupInSigmaProdFirstCountablePointCountablePiBase := by
  intro G _ _ hG _ h
  obtain ⟨B, ⟨ho, hb⟩, hc⟩ := SigmaGroup.point_countable (G := G) h
  exact ⟨B, ho, hb, hc⟩

end TopologyByExample.OpenProblems.Solutions
