/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.ZFSentence

/-!
# From an internal statement to a certificate

An interpretation fixes one sentence, explains how to read it in *every* transitive
model of ZF, and identifies its reading in the full universe. Model constructions can then
stay in ordinary mathematics. A joint certificate takes a single model of both
internal statements. A proof about the ambient proposition alone cannot supply it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

/-- One closed sentence for a model-relative assertion and its ambient reading. -/
structure Interpretation (Q : ZFProperty.{0}) (P : Prop) extends Statement Q where
  /-- Its interpretation in the ambient universe, via the internal assertion. -/
  univ_iff : Q Set.univ ↔ P

namespace Interpretation

variable {Q R : ZFProperty.{0}} {P S : Prop}

/-- Choose a sentence once, before supplying any models. -/
def of_sentence (h : HasSentenceZF Q) (hu : Q Set.univ ↔ P) : Interpretation Q P :=
  ⟨h.statement, hu⟩

/-- Faithfulness of the chosen sentence. -/
theorem faithful (i : Interpretation Q P) :
    Satisfies (Set.univ : Set ZFSet.{0}) i.sentence ↔ P :=
  (i.iff_satisfies _).trans i.univ_iff

/-- Negate both readings of a sentence. -/
protected def not (i : Interpretation Q P) : Interpretation (fun M _ ↦ ¬ Q M) (¬ P) :=
  ⟨i.toStatement.not, not_congr i.univ_iff⟩

/-- Conjoin both readings. The two predicates are evaluated in the same model. -/
protected def and (i : Interpretation Q P) (j : Interpretation R S) :
    Interpretation (fun M _ ↦ Q M ∧ R M) (P ∧ S) where
  toStatement := i.toStatement.and j.toStatement
  univ_iff := and_congr i.univ_iff j.univ_iff

/-- Certify consistency by exhibiting a single model of the internal assertion. -/
def consistent (i : Interpretation Q P) (h : ∃ M : CTM.{0}, Q M.carrier) :
    ConsistentWithZFC P where
  sentence := i.sentence
  isSentence := i.closed
  faithful := i.faithful
  model := let ⟨M, hM⟩ := h; ⟨M, (i.iff_satisfies M.carrier).mpr hM⟩

/-- Keep the identity of a witnessing model, for use with other certificates. -/
theorem witnesses (i : Interpretation Q P) {M : CTM.{0}} (h : Q M.carrier) : M.Witnesses P :=
  ⟨i.consistent ⟨M, h⟩, (i.iff_satisfies M.carrier).mpr h⟩

/-- Certify independence using the very same sentence in the two models. -/
def independent (i : Interpretation Q P)
    (hp : ∃ M : CTM.{0}, Q M.carrier) (hn : ∃ N : CTM.{0}, ¬ Q N.carrier) :
    IndependentOfZFC P where
  toConsistentWithZFC := i.consistent hp
  model_not := let ⟨N, hN⟩ := hn; ⟨N, fun h ↦ hN ((i.iff_satisfies N.carrier).mp h)⟩

end Interpretation

end TopologyByExample.Forcing
