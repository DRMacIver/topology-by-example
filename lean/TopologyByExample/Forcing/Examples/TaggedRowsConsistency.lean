/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.TaggedRowsBridge
public import TopologyByExample.Forcing.Examples.TaggedRowsModel
public import TopologyByExample.Forcing.Examples.TaggedRowsExtension
public import TopologyByExample.Forcing.Certificates.Basic

/-!
# A consistency certificate for the large family of rows

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.TaggedRows

open _root_.TopologyByExample.Forcing.ThinBranch

open TopologyByExample.TaggedRows

/-- A forcing model with the stated family of rows on ω₂. -/
def consistent : ConsistentWithZFC Principle where
  sentence := statement_sentence.choose
  isSentence := statement_sentence.choose_spec.1
  faithful := (statement_sentence.choose_spec.2 Set.univ).trans statement_iff
  model := by
    obtain ⟨M, hm⟩ := ground
    obtain ⟨N, hn⟩ := extension hm
    exact ⟨N, (statement_sentence.choose_spec.2 N.carrier).mpr hn⟩

/-- The consistency certificate in propositional form. -/
theorem has_model : Nonempty (ConsistentWithZFC Principle) := ⟨consistent⟩

end TopologyByExample.Forcing.TaggedRows
