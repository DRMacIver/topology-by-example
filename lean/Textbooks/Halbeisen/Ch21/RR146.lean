/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch21
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen, Related Result 146: Axiom A for forcing notions

This file records the claims of the Related Result that introduces a strengthening of properness, called here
`SatisfiesAxiomA`. The notion is not in the glossary and only this item uses it, so it is a local definition. A
preorder satisfies it when it carries a family of relations `≤_n`, indexed by the natural numbers, each reflexive and
not required to be transitive (only transitivity is relaxed from an ordering), with three clauses: a stronger
relation at level `n + 1` implies the weaker relation at level `n` and the forcing order; every sequence that climbs
through the levels has a common bound; and every antichain can be approached, at each level, by an extension that
meets only countably many members of the antichain.

The Related Result makes two claims in the text, both stated here: every σ-closed forcing notion satisfies this
notion, and so does every forcing notion satisfying the countable chain condition. The Chapter 15 notion
`IsSigmaClosed` and the Chapter 14 notion `CCC` are used unchanged, so this file imports the Chapter 15 glossary
as well as the Chapter 21 one. The other claim of the item, that every forcing notion satisfying the notion is
proper but not conversely, depends on the definition of properness, which the book gives in terms of elementary
submodels; it is recorded as a deferred part and is not stated here.

Forcing notions are taken to be preorders in the sense of Chapter 14, with the order `≤` meaning that the larger
condition is the stronger one. Nothing in this file is proved.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 146 (local notion). A preorder `P` satisfies the notion when there is a sequence
of relations `le n` on `P`, each reflexive and not required to be transitive, such that: a relation at level `n + 1`
between `q` and `p` gives the relation at level `n` and the forcing order `q ≤ p`; every sequence with `p n` related
to `p (n + 1)` at level `n` has a common bound `q` related to each `p n` at level `n`; and for each antichain `A`,
each `p` and each `n` there is `q` with `p` related to `q` at level `n` such that the members of `A` compatible with
`q` form a countable set. -/
def SatisfiesAxiomA (P : Type u) [Preorder P] : Prop :=
  ∃ le : ℕ → P → P → Prop,
    (∀ (n : ℕ) (p : P), le n p p) ∧
    (∀ (n : ℕ) (p q : P), le (n + 1) q p → le n q p ∧ q ≤ p) ∧
    (∀ f : ℕ → P, (∀ n : ℕ, le n (f n) (f (n + 1))) → ∃ q : P, ∀ n : ℕ, le n (f n) q) ∧
    (∀ A : Set P, Halbeisen.IsForcingAntichain (· ≤ ·) A → ∀ (p : P) (n : ℕ), ∃ q : P,
      le n p q ∧ {r ∈ A | Halbeisen.Compatible (· ≤ ·) r q}.Countable)

/-- Halbeisen, Related Result 146. Every σ-closed preorder satisfies the notion of Axiom A. This is the book's
claim that σ-closed forcing notions satisfy the axiom, read for every preorder `P` in the universe of the
forcing notion. -/
def RelatedResult.sigma_closed_satisfies_axiomA : Prop :=
  ∀ (P : Type u) [Preorder P], Halbeisen.IsSigmaClosed P → SatisfiesAxiomA P

/-- Halbeisen, Related Result 146. Every preorder satisfying the countable chain condition satisfies the notion of
Axiom A. This is the book's claim that forcing notions with the ccc satisfy the axiom, read for every preorder `P`
in the universe of the forcing notion. -/
def RelatedResult.ccc_satisfies_axiomA : Prop :=
  ∀ (P : Type u) [Preorder P], Halbeisen.CCC P → SatisfiesAxiomA P

end Halbeisen
