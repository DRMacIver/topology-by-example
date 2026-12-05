/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen, Related Result 18: the hierarchy of alephs

This related result records two constructions. The first is the hierarchy of alephs, given on the ordinals
by three clauses: the aleph of index zero is the cardinality of the natural numbers, the aleph of a successor
index is the Hartogs aleph of its predecessor (`hartogsAleph`, glossary Chapter 5), and the aleph of a
non-zero limit index is the supremum of the earlier alephs. The book's infinite limit ordinals are the
non-zero limit ordinals (`Order.IsSuccLimit`), since every non-zero limit ordinal is infinite. A union of
an increasing family of cardinals is read as its supremum. The claim stated is that exactly one function on
the ordinals satisfies the three clauses, which is what the book's "by induction we define" asserts.

The second construction takes, for an ordinal index `α`, a set `A` of cardinality `ℵ_α` with a well-ordering
of order type `γ₀`, and sets `ω_α` to be the intersection of the ordinals `γ` with `γ ∈ γ₀ + 1` and
`|γ| = ℵ_α`. Such ordinals exist, since `γ₀` is one of them. The intersection of a non-empty set of ordinals
is its least element, so `ω_α` is rendered as Mathlib's `sInf` of that set. The two claims stated are that
this value is well defined (it is the same for every choice of `A` and of the well-ordering) and that it is an
ordinal of cardinality `ℵ_α`. The book's `ℵ_α` is the value of the hierarchy, so the claims are made for an
arbitrary function satisfying the three clauses.

The definitions of the book are not proved here; the two claims are stated as propositions. The auxiliary
notions `IsAlephHierarchy` and `alephCandidates` are local to this file. Both are on Mathlib's ordinals and
cardinals at universe zero, as the glossary's `hartogsAleph` is at a general universe that is specialised here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Halbeisen, Related Result 18 (local). `IsAlephHierarchy f` says that the function `f` from the ordinals to
the cardinals satisfies the three clauses of the hierarchy of alephs: `f 0` is the cardinality of `ℕ`, each
successor clause is the Hartogs aleph of the previous value, and each non-zero limit gives the supremum of the
earlier values. new. -/
def IsAlephHierarchy (f : Ordinal.{0} → Cardinal.{0}) : Prop :=
  f 0 = Cardinal.mk ℕ ∧
    (∀ α : Ordinal.{0}, f (α + 1) = hartogsAleph (f α)) ∧
    ∀ lim : Ordinal.{0}, Order.IsSuccLimit lim → f lim = ⨆ α : Set.Iio lim, f α.1

-- LOCAL DEF
/-- Halbeisen, Related Result 18 (local). For a cardinal `κ` and a well-ordering `r` of a type `A`,
`alephCandidates κ r` is the set of ordinals `γ` with `γ ∈ γ₀ + 1`, where `γ₀` is the order type of `r`, and
with cardinality `κ`. These are the ordinals whose intersection is the book's `ω_α` when `κ = ℵ_α`. new. -/
def alephCandidates {A : Type} (κ : Cardinal.{0}) (r : A → A → Prop) [IsWellOrder A r] :
    Set Ordinal.{0} :=
  {γ | γ < Ordinal.type r + 1 ∧ Ordinal.card γ = κ}

/-- Halbeisen, Related Result 18. There is exactly one function on the ordinals that satisfies the three
clauses of the hierarchy of alephs. Stated with the local notion `IsAlephHierarchy` and Chapter 5's
`hartogsAleph`, at universe zero. -/
def RelatedResult.aleph_hierarchy_exists_unique : Prop :=
  ∃! f : Ordinal.{0} → Cardinal.{0}, IsAlephHierarchy f

/-- Halbeisen, Related Result 18. Let `f` satisfy the hierarchy clauses, let `α` be an ordinal, and let `A`
be a set with cardinality `f α` with a well-ordering `r` of order type `γ₀`. Then `γ₀` has cardinality `f α`,
the set of ordinals in `γ₀ + 1` of cardinality `f α` is non-empty, and its intersection, rendered as its
least element `sInf`, is an ordinal of cardinality `f α`. This is the book's `ω_α`. -/
def RelatedResult.omega_alpha_defined : Prop :=
  ∀ f : Ordinal.{0} → Cardinal.{0}, IsAlephHierarchy f → ∀ (α : Ordinal.{0}) (A : Type) (r : A → A → Prop)
    [IsWellOrder A r], Cardinal.mk A = f α →
      Ordinal.card (Ordinal.type r) = f α ∧ (alephCandidates (f α) r).Nonempty ∧
        Ordinal.card (sInf (alephCandidates (f α) r)) = f α

/-- Halbeisen, Related Result 18. In the setting of the previous claim, the value `ω_α` does not depend on
the choice of the set `A` or of its well-ordering: any other set `B` of cardinality `f α` with any
well-ordering `s` gives the same least element. -/
def RelatedResult.omega_alpha_independent_of_choice : Prop :=
  ∀ f : Ordinal.{0} → Cardinal.{0}, IsAlephHierarchy f → ∀ (α : Ordinal.{0}) (A : Type) (r : A → A → Prop)
    [IsWellOrder A r], Cardinal.mk A = f α →
      ∀ (B : Type) (s : B → B → Prop) [IsWellOrder B s], Cardinal.mk B = f α →
        sInf (alephCandidates (f α) s) = sInf (alephCandidates (f α) r)

end Halbeisen
