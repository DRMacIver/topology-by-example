/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ThinSetFrames
public import TopologyByExample.Forcing.Certificates.Sentence
import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Forcing.MarkedTree.Model
import TopologyByExample.Forcing.ThinSets.Sentence
import TopologyByExample.Forcing.ThinSets.Universe

/-!
# The joint certificate for Lindelöf frames

The marked tree iteration gives both the thin set principle and the strict
tower bound in a single model, starting from a constructible ground.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.ThinSetFrames

open Forcing

private theorem witnessed : ∃ M : CTM.{0}, M.Witnesses Hypotheses := by
  obtain ⟨M, -, hti, ht⟩ := Forcing.MarkedTree.exists_model.{0}
  exact ⟨M, .and
    ⟨towerNumberEqAleph1IndependentOfZFC.consistentNot,
      mt satisfies_towerNumberEqAleph1Sentence_iff.mp ht⟩
    (.of_sentence ThinSetPrincipleIn.exists_sentence ThinSetPrincipleIn.univ_iff hti)⟩

/-- Certificate for the positive side of TBE-OP-1463. -/
noncomputable def consistent : ConsistentWithZFC Hypotheses :=
  Classical.choice (let ⟨_, h⟩ := witnessed; h.consistent)

end TopologyByExample.OpenProblems.Resolved.ThinSetFrames
