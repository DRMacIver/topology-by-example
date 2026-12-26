/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.Basic

/-!
# Hypotheses which hold in one model

To certify that several hypotheses are consistent together, one needs a single model which
satisfies the sentences of all of them. Here `Witnessed M P` says that the countable transitive
model `M` satisfies the sentence of some certificate for `P`. This is closed under conjunctions for
a fixed `M` (`Witnessed.and`), it follows from the truth in `M` of a property which a sentence
expresses (`Witnessed.of_sentence`), and it gives the consistency of `P` with ZFC
(`Witnessed.consistent`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing

/-- The model `M` satisfies the sentence of a certificate for `P`. -/
def Witnessed (M : CTM.{0}) (P : Prop) : Prop :=
  ∃ h : ConsistentWithZFC P, Satisfies M.carrier h.sentence

theorem Witnessed.and {M : CTM.{0}} {P Q : Prop} (hp : Witnessed M P) (hq : Witnessed M Q) :
    Witnessed M (P ∧ Q) := by
  obtain ⟨p, h⟩ := hp
  obtain ⟨q, k⟩ := hq
  exact ⟨p.and q ⟨M, h, k⟩, h, k⟩

/-- A property of models which a sentence expresses, and which holds in `M`. -/
theorem Witnessed.of_sentence {M : CTM.{0}} {P : Prop}
    {Q : (K : Set ZFSet.{0}) → [TransitiveModel K] → Prop}
    (hQ : ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ (K : Set ZFSet.{0}) [TransitiveModel K], Satisfies K φ ↔ Q K)
    (hu : Q Set.univ ↔ P) (h : Q M.carrier) : Witnessed M P := by
  obtain ⟨φ, hs, hφ⟩ := hQ
  exact ⟨⟨φ, hs, (hφ _).trans hu, M, (hφ _).mpr h⟩, (hφ _).mpr h⟩

theorem Witnessed.consistent {M : CTM.{0}} {P : Prop} (hp : Witnessed M P) :
    Nonempty (ConsistentWithZFC P) :=
  hp.elim fun h _ ↦ ⟨h⟩

end TopologyByExample.Forcing
