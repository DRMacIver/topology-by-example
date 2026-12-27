/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Forcing.CountableTests.Bridge
public import TopologyByExample.Forcing.CountableTests.Syntax
public import TopologyByExample.Forcing.CountableTests.Extension

/-!
# Consistency of the countable test principle

The sentence asserting the existence of a test array holds in the
extension of a constructible model by ω₂ Cohen reals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.PropertyDCohen

/-- The countable test principle has a countable transitive model. -/
def consistent : ConsistentWithZFC Principle where
  sentence := exists_sentence.choose
  isSentence := exists_sentence.choose_spec.1
  faithful := (exists_sentence.choose_spec.2 Set.univ).trans principle_univ_iff
  model := by
    obtain ⟨M, hCH⟩ := exists_ctm_ch_constructible.{0}
    let P := CohenSymmetry.Add M.carrier
    obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
    exact ⟨M.extend P hG, (exists_sentence.choose_spec.2 _).mpr (principle_extension M hCH hG)⟩

/-- Consistency in propositional form. -/
theorem has_model : Nonempty (ConsistentWithZFC Principle) := ⟨consistent⟩

end TopologyByExample.Forcing.PropertyDCohen
