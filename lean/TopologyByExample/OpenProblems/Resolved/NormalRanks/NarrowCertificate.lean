/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.NarrowAmbient
public import TopologyByExample.OpenProblems.Resolved.NormalRanks.NarrowGeneric
public import TopologyByExample.OpenProblems.Resolved.NormalRanks.NarrowSentence

/-!
# Consistency of small-set guessing at the successor of ℵω

The sentence representing the principle holds in the extension by
the small-set forcing over a constructible model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Narrow

/-- Consistency of small-set guessing together with the stated cardinal arithmetic. -/
def consistent : ConsistentWithZFC Principle :=
  Classical.choice (HasSentence.consistent (Q := InModel) exists_sentence inModel_univ_iff
    exists_ctm_narrow)

end TopologyByExample.Forcing.Narrow
