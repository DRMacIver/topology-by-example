/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.bernstein_proof: an iterated-image proof of Cantor–Bernstein

Halbeisen 3.S.bernstein_proof. Given two injections `f : A → B` and `g : B → A`, the item builds two
decreasing chains of sets `A_n` and `B_n` by applying the composite `g ∘ f` repeatedly, starting from
`A_0 = A` and `B_0 = g[B]`, and sets `D` to be the intersection of the chain `A_n`. It states three
properties of these sets (a), (b) and (c), which the book leaves to the reader, and then concludes that
`|A_0| = |B_0|` by regrouping the union in (b).

The sets live in the types `α` and `β` of `A` and `B`: the chain is a chain of subsets of `α`, the
functions are total Lean functions, and the injection hypotheses are the book's, rendered as
`Set.MapsTo` together with `Set.InjOn`. The iterates `A_n` and `B_n` are `Nat.iterate` of the
image under `g ∘ f`, the set `D` is the intersection over all `n`, and the infinite unions written
with the ellipses in (a) and (b) are unions over all `n` of the listed pieces. Each of (a), (b) and (c)
is its own theorem, and the conclusion `|A_0| = |B_0|` is a theorem whose proof is expected to use
them. Only the injectivity and mapping hypotheses are used; no further hypothesis is added.

The item has no deferred parts. Mathlib's Schröder–Bernstein theorem is a different route to the
equality of cardinalities and is not used here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF
/-- Halbeisen 3.S.bernstein_proof (construction). One step of the construction: the image of a set
under the composite `g ∘ f`. -/
def bernsteinStep {α β : Type u} (f : α → β) (g : β → α) (S : Set α) : Set α :=
  (fun x => g (f x)) '' S

-- LOCAL DEF
/-- Halbeisen 3.S.bernstein_proof (construction). The set `A_n`: the `n`-th iterate of the step
applied to `A`, so `A_0 = A` and `A_(n+1) = (g ∘ f)[A_n]`. -/
def bernsteinA {α β : Type u} (f : α → β) (g : β → α) (A : Set α) (n : ℕ) : Set α :=
  (bernsteinStep f g)^[n] A

-- LOCAL DEF
/-- Halbeisen 3.S.bernstein_proof (construction). The set `B_n`: the `n`-th iterate of the step
applied to `g[B]`, so `B_0 = g[B]` and `B_(n+1) = (g ∘ f)[B_n]`. -/
def bernsteinB {α β : Type u} (f : α → β) (g : β → α) (B : Set β) (n : ℕ) : Set α :=
  (bernsteinStep f g)^[n] (g '' B)

-- LOCAL DEF
/-- Halbeisen 3.S.bernstein_proof (construction). The set `D`, the intersection of all the sets
`A_n`. -/
def bernsteinD {α β : Type u} (f : α → β) (g : β → α) (A : Set α) : Set α :=
  ⋂ n : ℕ, bernsteinA f g A n

/-- Halbeisen 3.S.bernstein_proof (a). The set `A_0` is the union of `D`, of the pieces `A_n \ B_n`
and of the pieces `B_n \ A_(n+1)`, over all `n`. -/
theorem bernsteinA_zero_eq_bernsteinD_union {α β : Type u} (A : Set α) (B : Set β) (f : α → β)
    (g : β → α) (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A) (hg : Set.MapsTo g B A)
    (hg' : Set.InjOn g B) :
    bernsteinA f g A 0 =
      bernsteinD f g A ∪ (⋃ n : ℕ, (bernsteinA f g A n \ bernsteinB f g B n)) ∪
        (⋃ n : ℕ, (bernsteinB f g B n \ bernsteinA f g A (n + 1))) := by
  sorry

/-- Halbeisen 3.S.bernstein_proof (b). The set `B_0` is the union of `D`, of the pieces
`B_n \ A_(n+1)` and of the pieces `A_(n+1) \ B_(n+1)`, over all `n`. -/
theorem bernsteinB_zero_eq_bernsteinD_union {α β : Type u} (A : Set α) (B : Set β) (f : α → β)
    (g : β → α) (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A) (hg : Set.MapsTo g B A)
    (hg' : Set.InjOn g B) :
    bernsteinB f g B 0 =
      bernsteinD f g A ∪ (⋃ n : ℕ, (bernsteinB f g B n \ bernsteinA f g A (n + 1))) ∪
        (⋃ n : ℕ, (bernsteinA f g A (n + 1) \ bernsteinB f g B (n + 1))) := by
  sorry

/-- Halbeisen 3.S.bernstein_proof (c). For every `n`, the set `A_n \ B_n` has the same cardinality as
`A_(n+1) \ B_(n+1)`. -/
theorem card_bernsteinA_diff_eq_succ {α β : Type u} (A : Set α) (B : Set β) (f : α → β)
    (g : β → α) (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A) (hg : Set.MapsTo g B A)
    (hg' : Set.InjOn g B) (n : ℕ) :
    Cardinal.mk (bernsteinA f g A n \ bernsteinB f g B n : Set α) =
      Cardinal.mk (bernsteinA f g A (n + 1) \ bernsteinB f g B (n + 1) : Set α) := by
  sorry

/-- Halbeisen 3.S.bernstein_proof (proof step). The pieces used in the regrouping of the proof are
pairwise disjoint: the layers `A_n \ B_n` and `B_n \ A_(n+1)` are disjoint from one another for
distinct indices and across the two families, and the set `D` is disjoint from every layer. -/
theorem bernstein_pieces_pairwise_disjoint {α β : Type u} (A : Set α) (B : Set β) (f : α → β)
    (g : β → α) (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A) (hg : Set.MapsTo g B A)
    (hg' : Set.InjOn g B) :
    (∀ m n : ℕ, m ≠ n →
      Disjoint (bernsteinA f g A m \ bernsteinB f g B m) (bernsteinA f g A n \ bernsteinB f g B n)) ∧
    (∀ m n : ℕ, m ≠ n →
      Disjoint (bernsteinB f g B m \ bernsteinA f g A (m + 1))
        (bernsteinB f g B n \ bernsteinA f g A (n + 1))) ∧
    (∀ m n : ℕ,
      Disjoint (bernsteinA f g A m \ bernsteinB f g B m)
        (bernsteinB f g B n \ bernsteinA f g A (n + 1))) ∧
    (∀ n : ℕ, Disjoint (bernsteinD f g A) (bernsteinA f g A n \ bernsteinB f g B n)) ∧
    (∀ n : ℕ, Disjoint (bernsteinD f g A) (bernsteinB f g B n \ bernsteinA f g A (n + 1))) := by
  sorry

/-- Halbeisen 3.S.bernstein_proof (conclusion). The cardinality of `A_0` equals that of `B_0`, that
is, `|A| = |g[B]|`. This is the claim the item's proof reaches by regrouping the union in (b) and
using (c). -/
theorem card_bernsteinA_zero_eq_card_bernsteinB_zero {α β : Type u} (A : Set α) (B : Set β)
    (f : α → β) (g : β → α) (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A)
    (hg : Set.MapsTo g B A) (hg' : Set.InjOn g B) :
    Cardinal.mk (bernsteinA f g A 0 : Set α) = Cardinal.mk (bernsteinB f g B 0 : Set α) := by
  sorry

end Halbeisen
