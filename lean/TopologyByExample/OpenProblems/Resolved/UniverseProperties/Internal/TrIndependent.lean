/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Internal.TrReflection
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Internal.Reals.TrModels

/-!
# Independence of triviality for the Stone–Čech remainder

The two witnessing models have the same universe profile and agree on the size of the
continuum. We use the same sentence in both models and in the universe.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Tr

/-- ZFC neither proves nor refutes the sentence asserting triviality of all
autohomeomorphisms of the Stone–Čech remainder of the natural numbers. -/
noncomputable def independent : IndependentOfZFC UniverseProperty.Tr where
  sentence := exists_sentence.{0}.choose
  isSentence := exists_sentence.{0}.choose_spec.1
  faithful := (exists_sentence.{0}.choose_spec.2 _).trans univ_iff
  model := by
    obtain ⟨M, -, -, h⟩ := exists_model.{0} true true true
    exact ⟨M, (exists_sentence.choose_spec.2 _).mpr (h.mpr rfl)⟩
  model_not := by
    obtain ⟨M, -, -, h⟩ := exists_model.{0} true true false
    exact ⟨M, fun hs ↦ Bool.false_ne_true (h.mp ((exists_sentence.choose_spec.2 _).mp hs))⟩

assert_standard_axioms independent

end TopologyByExample.Forcing.Internal.Tr
