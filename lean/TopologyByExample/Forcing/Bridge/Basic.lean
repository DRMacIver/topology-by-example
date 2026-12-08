/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Soundness

/-!
# Hypotheses certified consistent with, or independent of, ZFC

A Lean proposition `H` (for instance `Cardinal.continuum.{0} = Cardinal.aleph 1`) is not itself a
sentence of set theory, so "consistent with ZFC" does not apply to it directly. This file packages
what the forcing library can certify about such a proposition.

* `ConsistentWithZFC H`: a closed first-order sentence `σ` of set theory, a proof that `σ`, read in
  the ambient universe `Set.univ : Set ZFSet.{0}`, is equivalent to `H` (the sentence is
  *faithful* to `H`), and a countable transitive model of ZFC in which `σ` holds.
* `IndependentOfZFC H`: the same, together with a countable transitive model of ZFC in which `σ`
  fails.
* `SplitByConsistentHypotheses P`: two propositions, each `ConsistentWithZFC`, the first implying
  `P` and the second implying `¬ P`, both by Lean proofs.

What a bundle certifies is a fact about the sentence `σ`: by the soundness of first-order logic
for transitive models, ZFC does not refute `σ` (and, for `IndependentOfZFC`, does not prove it
either). The faithfulness clause pins down which sentence is meant; it is a theorem about Lean's
own universe of sets, and says nothing about other models of set theory.

A bundle says nothing about any proposition other than `H`. In particular, a Lean proof of
`H → P` is a theorem of Lean's type theory, which is stronger than ZFC; it is not a derivation of
a sentence expressing `P` from ZFC together with `σ`. So `ConsistentWithZFC H` and a Lean proof of
`H → P` do not show that a sentence expressing `P` is consistent with ZFC, and
`SplitByConsistentHypotheses P` is not a proof that any sentence expressing `P` is independent of
ZFC.

Faithfulness also does not transfer between models: a sentence can hold in a countable transitive
model and fail in `ZFSet.{0}`. So a `ConsistentWithZFC H` bundle by itself does not show that Lean
cannot refute `H`, and a `SplitByConsistentHypotheses P` does not by itself show that Lean leaves
`P` undecided.

Unprovability statements (`ConsistentWithZFC.not_provable_not`, `IndependentOfZFC.independent`)
refer to the library's Hilbert-style calculus `Provable zfcTheory`, which is proved sound for
transitive models; the library has no completeness theorem for it. The primary content of each
bundle is the existence of the countable transitive models, from which unprovability follows in
any calculus that is sound for transitive models.

## Main definitions

* `ConsistentWithZFC`, `IndependentOfZFC`, `SplitByConsistentHypotheses`.
* `IndependentOfZFC.neg`: independence of `H` gives independence of `¬ H`.
* `ConsistentWithZFC.and`: joint consistency from one model satisfying both sentences.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

/-- The Lean proposition `H` is expressed, in the ambient universe `ZFSet.{0}`, by a closed
first-order sentence of set theory that holds in some countable transitive model of ZFC.

This certifies that the *sentence* is consistent with ZFC (ZFC does not refute it). It certifies
nothing about Lean-level consequences of `H`: a Lean proof of `H → P` is not a derivation from
ZFC plus the sentence. -/
structure ConsistentWithZFC (H : Prop) where
  /-- The set-theoretic sentence expressing `H`. -/
  sentence : ZFFormula
  /-- The sentence has no free variables. -/
  isSentence : sentence.IsSentence
  /-- Faithfulness: read in the universe `ZFSet.{0}`, the sentence says exactly `H`. -/
  faithful : Satisfies (Set.univ : Set ZFSet.{0}) sentence ↔ H
  /-- A countable transitive model of ZFC satisfies the sentence. -/
  model : ∃ M : CTM.{0}, Satisfies M.carrier sentence

/-- The Lean proposition `H` is expressed, in the ambient universe `ZFSet.{0}`, by a closed
first-order sentence of set theory that holds in one countable transitive model of ZFC and fails
in another.

This certifies that the *sentence* is independent of ZFC. It does not certify the independence
of any statement merely proved in Lean to follow from `H` or from `¬ H`. -/
structure IndependentOfZFC (H : Prop) extends ConsistentWithZFC H where
  /-- A countable transitive model of ZFC refutes the sentence. -/
  model_not : ∃ M : CTM.{0}, ¬ Satisfies M.carrier sentence

/-- `P` follows, by Lean proofs, from one hypothesis certified consistent with ZFC, and `¬ P`
follows from another.

This is **not** a proof that any set-theoretic sentence expressing `P` is independent of ZFC: the
implications `pos → P` and `neg → ¬ P` are theorems of Lean's type theory, whose logic is
stronger than ZFC, about Lean's one universe; they are not ZFC derivations. -/
structure SplitByConsistentHypotheses (P : Prop) where
  /-- The hypothesis from which `P` follows. -/
  pos : Prop
  /-- The hypothesis from which `¬ P` follows. -/
  neg : Prop
  /-- The first hypothesis is certified consistent with ZFC. -/
  posConsistent : ConsistentWithZFC pos
  /-- The second hypothesis is certified consistent with ZFC. -/
  negConsistent : ConsistentWithZFC neg
  /-- The Lean proof that the first hypothesis implies `P`. -/
  of_pos : pos → P
  /-- The Lean proof that the second hypothesis implies `¬ P`. -/
  not_of_neg : neg → ¬ P

/-! ### Soundness corollaries -/

/-- A sentence satisfied by some countable transitive model is not refuted by the library's
calculus from `zfcTheory`. This is `not_provable_zfc_not_of_ctm` of
`TopologyByExample.Forcing.AxiomConsistency`, restated so that this file need not import that
module. -/
theorem not_provable_not_of_exists_ctm {φ : ZFFormula}
    (h : ∃ M : CTM.{0}, Satisfies M.carrier φ) : ¬ Provable zfcTheory (.not φ) := by
  intro hprov
  obtain ⟨M, hM⟩ := h
  exact (hprov.satisfies_of_sentences isSentence_zfcTheory satisfies_zfcTheory :
    ¬ Satisfies M.carrier φ) hM

/-- A sentence refuted by some countable transitive model is not proved by the library's
calculus from `zfcTheory`. This is `not_provable_zfc_of_ctm` of
`TopologyByExample.Forcing.AxiomConsistency`, restated so that this file need not import that
module. -/
theorem not_provable_of_exists_ctm_not {φ : ZFFormula}
    (h : ∃ M : CTM.{0}, ¬ Satisfies M.carrier φ) : ¬ Provable zfcTheory φ := by
  intro hprov
  obtain ⟨M, hM⟩ := h
  exact hM (hprov.satisfies_of_sentences isSentence_zfcTheory satisfies_zfcTheory)

/-! ### `ConsistentWithZFC` -/

namespace ConsistentWithZFC

variable {H H₁ H₂ : Prop}

/-- The model of a `ConsistentWithZFC` bundle satisfies every axiom of `zfcTheory` and the
sentence. -/
theorem exists_model_zfc (h : ConsistentWithZFC H) :
    ∃ M : CTM.{0}, (∀ ψ ∈ zfcTheory, Satisfies M.carrier ψ) ∧ Satisfies M.carrier h.sentence :=
  let ⟨M, hM⟩ := h.model
  ⟨M, fun _ hψ => satisfies_zfcTheory _ hψ, hM⟩

/-- ZFC does not refute the sentence of a `ConsistentWithZFC` bundle. -/
theorem not_provable_not (h : ConsistentWithZFC H) : ¬ Provable zfcTheory (.not h.sentence) :=
  not_provable_not_of_exists_ctm h.model

/-- Transport a bundle along a Lean equivalence of propositions. -/
def congr (h : ConsistentWithZFC H₁) (e : H₁ ↔ H₂) : ConsistentWithZFC H₂ where
  sentence := h.sentence
  isSentence := h.isSentence
  faithful := h.faithful.trans e
  model := h.model

@[simp]
theorem congr_sentence (h : ConsistentWithZFC H₁) (e : H₁ ↔ H₂) :
    (h.congr e).sentence = h.sentence :=
  rfl

/-- Joint consistency: if one countable transitive model satisfies both sentences, the
conjunction of the hypotheses is `ConsistentWithZFC`, through the conjunction of the
sentences. -/
def and (h₁ : ConsistentWithZFC H₁) (h₂ : ConsistentWithZFC H₂)
    (hM : ∃ M : CTM.{0}, Satisfies M.carrier h₁.sentence ∧ Satisfies M.carrier h₂.sentence) :
    ConsistentWithZFC (H₁ ∧ H₂) where
  sentence := .and h₁.sentence h₂.sentence
  isSentence := by
    change max _ _ = 0
    rw [h₁.isSentence, h₂.isSentence]
    rfl
  faithful := and_congr h₁.faithful h₂.faithful
  model := hM

@[simp]
theorem and_sentence (h₁ : ConsistentWithZFC H₁) (h₂ : ConsistentWithZFC H₂)
    (hM : ∃ M : CTM.{0}, Satisfies M.carrier h₁.sentence ∧ Satisfies M.carrier h₂.sentence) :
    (h₁.and h₂ hM).sentence = .and h₁.sentence h₂.sentence :=
  rfl

end ConsistentWithZFC

/-! ### `IndependentOfZFC` -/

namespace IndependentOfZFC

variable {H H₁ H₂ : Prop}

/-- ZFC does not prove the sentence of an `IndependentOfZFC` bundle. -/
theorem not_provable (h : IndependentOfZFC H) : ¬ Provable zfcTheory h.sentence :=
  not_provable_of_exists_ctm_not h.model_not

/-- ZFC does not refute the sentence of an `IndependentOfZFC` bundle. -/
theorem not_provable_not (h : IndependentOfZFC H) : ¬ Provable zfcTheory (.not h.sentence) :=
  h.toConsistentWithZFC.not_provable_not

/-- The sentence of an `IndependentOfZFC` bundle is neither provable nor refutable from
`zfcTheory` in the library's calculus. -/
theorem independent (h : IndependentOfZFC H) :
    ¬ Provable zfcTheory h.sentence ∧ ¬ Provable zfcTheory (.not h.sentence) :=
  ⟨h.not_provable, h.not_provable_not⟩

/-- Independence of `H` gives independence of `¬ H`, through the negated sentence. -/
def neg (h : IndependentOfZFC H) : IndependentOfZFC (¬ H) where
  sentence := .not h.sentence
  isSentence := h.isSentence
  faithful := not_congr h.faithful
  model := h.model_not
  model_not := let ⟨M, hM⟩ := h.model; ⟨M, fun hn => hn hM⟩

@[simp]
theorem neg_sentence (h : IndependentOfZFC H) : h.neg.sentence = .not h.sentence :=
  rfl

/-- The negation of an independent hypothesis is `ConsistentWithZFC`. -/
def consistentNot (h : IndependentOfZFC H) : ConsistentWithZFC (¬ H) :=
  h.neg.toConsistentWithZFC

/-- Transport a bundle along a Lean equivalence of propositions. -/
def congr (h : IndependentOfZFC H₁) (e : H₁ ↔ H₂) : IndependentOfZFC H₂ where
  toConsistentWithZFC := h.toConsistentWithZFC.congr e
  model_not := h.model_not

@[simp]
theorem congr_sentence (h : IndependentOfZFC H₁) (e : H₁ ↔ H₂) :
    (h.congr e).sentence = h.sentence :=
  rfl

end IndependentOfZFC

/-! ### `SplitByConsistentHypotheses` -/

namespace SplitByConsistentHypotheses

variable {P H : Prop}

/-- Lean proofs of `H → P` and `¬ H → ¬ P`, for an `H` certified independent of ZFC, give a split
of `P`. As for every split, this is not a proof that a sentence expressing `P` is independent of
ZFC. -/
def ofIndependent (h : IndependentOfZFC H) (hp : H → P) (hn : ¬ H → ¬ P) :
    SplitByConsistentHypotheses P where
  pos := H
  neg := ¬ H
  posConsistent := h.toConsistentWithZFC
  negConsistent := h.consistentNot
  of_pos := hp
  not_of_neg := hn

/-- A split of `P` gives a split of `¬ P`, exchanging the two hypotheses. -/
def not (h : SplitByConsistentHypotheses P) : SplitByConsistentHypotheses (¬ P) where
  pos := h.neg
  neg := h.pos
  posConsistent := h.negConsistent
  negConsistent := h.posConsistent
  of_pos := h.not_of_neg
  not_of_neg := fun hp hn => hn (h.of_pos hp)

end SplitByConsistentHypotheses

end TopologyByExample.Forcing
