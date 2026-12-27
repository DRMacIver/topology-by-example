/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Basic

/-!
# Properties of transitive models given by a sentence

A property `Q` of transitive models is given by a sentence if some closed formula holds in a
transitive model exactly when the model has the property. If moreover `Q` says in the universe what
the proposition `P` says, then one countable transitive model with the property certifies that `P`
is consistent with ZFC (`HasSentence.consistent`).

To certify a conjunction we need one model for all its members. `M.Witnesses P` says that `M` is a
model for a certificate of `P`, and two such statements about the same model can be combined
(`CTM.Witnesses.and`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- Some closed formula holds in a transitive model if and only if the model has the property. -/
abbrev HasSentence (Q : (K : Set ZFSet.{u}) → [TransitiveModel K] → Prop) : Prop :=
  ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (K : Set ZFSet.{u}) [TransitiveModel K], Satisfies K φ ↔ Q K

namespace HasSentence

/-- The negation of a property given by a sentence is given by a sentence. -/
protected theorem not {Q : (K : Set ZFSet.{u}) → [TransitiveModel K] → Prop}
    (h : HasSentence Q) : HasSentence fun K _ ↦ ¬ Q K := by
  obtain ⟨φ, hs, hφ⟩ := h
  exact ⟨.not φ, hs, fun K _ ↦ not_congr (hφ K)⟩

/-- One countable transitive model with the property certifies consistency. -/
theorem consistent {Q : (K : Set ZFSet.{0}) → [TransitiveModel K] → Prop} {P : Prop}
    (hQ : HasSentence Q) (hu : Q Set.univ ↔ P) (h : ∃ M : CTM.{0}, Q M.carrier) :
    Nonempty (ConsistentWithZFC P) := by
  obtain ⟨φ, hs, hφ⟩ := hQ
  obtain ⟨M, hM⟩ := h
  exact ⟨⟨φ, hs, (hφ _).trans hu, M, (hφ _).mpr hM⟩⟩

end HasSentence

/-- The model satisfies the sentence of a certificate for `P`. -/
@[expose] def CTM.Witnesses (M : CTM.{0}) (P : Prop) : Prop :=
  ∃ h : ConsistentWithZFC P, Satisfies M.carrier h.sentence

namespace CTM.Witnesses

variable {M : CTM.{0}} {P Q : Prop}

/-- One model for two propositions certifies their conjunction. -/
protected theorem and (hP : M.Witnesses P) (hQ : M.Witnesses Q) : M.Witnesses (P ∧ Q) := by
  obtain ⟨p, h⟩ := hP
  obtain ⟨q, k⟩ := hQ
  exact ⟨p.and q ⟨M, h, k⟩, h, k⟩

/-- A model with a property given by a sentence. -/
theorem of_sentence {R : (K : Set ZFSet.{0}) → [TransitiveModel K] → Prop} (hR : HasSentence R)
    (hu : R Set.univ ↔ P) (h : R M.carrier) : M.Witnesses P := by
  obtain ⟨φ, hs, hφ⟩ := hR
  exact ⟨⟨φ, hs, (hφ _).trans hu, M, (hφ _).mpr h⟩, (hφ _).mpr h⟩

/-- A proposition with a witnessing model has a certificate. -/
theorem consistent (h : M.Witnesses P) : Nonempty (ConsistentWithZFC P) :=
  h.elim fun h _ ↦ ⟨h⟩

end CTM.Witnesses

end TopologyByExample.Forcing
