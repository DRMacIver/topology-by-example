/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OldReals.Principles
public import TopologyByExample.Forcing.OldReals.Lift
public import TopologyByExample.Forcing.OldReals.OldSentence
public import TopologyByExample.Forcing.OldReals.Universe
public import TopologyByExample.Forcing.OldReals.GroundTransfer
public import TopologyByExample.Forcing.Certificates.Sentence
import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A joint certificate for the random extension

The sentence about the family of old reals holds in the very model
witnessing the cardinal equations and inequality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OldReals

open TransitiveModel CardinalCharacteristics CTM.Witnesses
open scoped Cardinal

theorem exists_model :
    ∃ N : CTM.{u}, OldIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      ¬BoundingNumberEqAleph1In N.carrier ∧ NullUniformityEqAleph1In N.carrier := by
  obtain ⟨M, N, hs, hd, hl, h⟩ := extensions.{u}
  exact ⟨N, OldIn.of_extension hs (hs (powersetIn_mem omega_mem)) (hs omegaFunsIn_mem) hd hl, h⟩

/-- The four sentences witnessed by the same model. -/
theorem witnesses {N : CTM.{0}} (ho : OldIn N.carrier) (hc : ContinuumEqAleph2In N.carrier)
    (hb : ¬BoundingNumberEqAleph1In N.carrier) (hn : NullUniformityEqAleph1In N.carrier) :
    N.Witnesses Alpha.RandomPrinciples := by
  have h₁ : N.Witnesses (∃ D, Basis D) :=
    of_sentence OldIn.hasSentence OldIn.univ_iff ho
  have h₂ : N.Witnesses ((𝔠 : Cardinal.{0}) = ℵ_ 2) :=
    of_sentence (R := fun K _ ↦ ContinuumEqAleph2In K)
      ⟨_, isSentence_continuumEqAleph2Sentence, fun _ _ ↦ satisfies_continuumEqAleph2Sentence_iff⟩
      continuumEqAleph2In_univ_iff hc
  have h₃ : N.Witnesses (ℵ₁ < boundingNumber) := by
    have h : HasSentence.{0} BoundingNumberEqAleph1In :=
      ⟨_, isSentence_boundingNumberEqAleph1Sentence,
        fun _ _ ↦ satisfies_boundingNumberEqAleph1Sentence_iff⟩
    exact of_sentence h.not ((not_congr boundingNumberEqAleph1In_univ_iff).trans
      ⟨fun h ↦ lt_of_le_of_ne aleph_one_le_boundingNumber (Ne.symm h), fun h ↦ h.ne'⟩) hb
  have h₄ : N.Witnesses (nullUniformityNumber = ℵ₁) :=
    of_sentence (R := NullUniformityEqAleph1In) NullUniformityEqAleph1In.exists_sentence
      nullUniformityEqAleph1In_univ_iff hn
  exact h₁.and (h₂.and (h₃.and h₄))

/-- Relative consistency in the project's countable transitive model framework. -/
theorem consistent : Nonempty (ConsistentWithZFC Alpha.RandomPrinciples) := by
  obtain ⟨N, ho, hc, hb, hn⟩ := exists_model.{0}
  exact (witnesses ho hc hb hn).consistent

assert_standard_axioms consistent

end TopologyByExample.Forcing.OldReals
