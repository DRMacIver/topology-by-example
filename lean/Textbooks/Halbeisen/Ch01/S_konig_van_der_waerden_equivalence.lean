/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.konig_van_der_waerden_equivalence: Van der Waerden's Theorem and infinite colourings

This item records, without proof, a claim attributed to König: that the finite Van der Waerden statement is
logically equivalent to a statement about finite colourings of the positive integers and monochromatic progressions
of every finite length. The book gives no proof and cites the literature, so the claim is a `Cited` proposition,
not a theorem.

Two local notions are needed, since the glossary has no entry for either. `IsVanDerWaerdenTheorem` is the finite
statement: for every number of colours and every length there is a bound `N` such that every colouring of the
integers from `1` to `N` has a monochromatic arithmetic progression of that length inside them. The progressions
are the glossary's `IsArithmeticProgression`, which are non-constant. `HasArbitrarilyLongMonochromaticProgressions`
is the infinite statement: every finite colouring of the positive integers has a monochromatic progression of
each length, all of whose terms are positive integers. Colourings are total functions `ℕ → Fin r`, and only their
values on the positive integers matter. Every finite number of colours is quantified over, and a colouring with
zero colours does not exist, so no degenerate-case hypothesis is needed.

The claim itself is `Cited.van_der_waerden_iff_arbitrarily_long_monochromatic`. The book's reference to the
Unendlichkeitslemma is a pointer to the proof method only and is not a separate claim here. Nothing in this file
is proved.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 1.S.konig_van_der_waerden_equivalence (local notion). Van der Waerden's Theorem: for every number
`r` of colours and every length `n` there is a bound `N` such that every colouring of the natural numbers with
colours in `Fin r` has a monochromatic arithmetic progression of length `n` whose terms all lie between `1` and
`N`. -/
def IsVanDerWaerdenTheorem : Prop :=
  ∀ r n : ℕ, ∃ N : ℕ, ∀ c : ℕ → Fin r,
    ∃ A : Set ℕ, IsArithmeticProgression n A ∧ A ⊆ Set.Icc 1 N ∧ ∃ i : Fin r, ∀ x ∈ A, c x = i

-- LOCAL DEF
/-- Halbeisen 1.S.konig_van_der_waerden_equivalence (local notion). Arbitrarily long monochromatic progressions
in the positive integers: for every finite colouring of the positive integers and every length `n` there is a
monochromatic arithmetic progression of length `n` all of whose terms are positive integers. -/
def HasArbitrarilyLongMonochromaticProgressions : Prop :=
  ∀ r : ℕ, ∀ c : ℕ → Fin r, ∀ n : ℕ,
    ∃ A : Set ℕ, IsArithmeticProgression n A ∧ A ⊆ Set.Ici 1 ∧ ∃ i : Fin r, ∀ x ∈ A, c x = i

/-- Halbeisen 1.S.konig_van_der_waerden_equivalence (cited, not proved in the book). Van der Waerden's Theorem
holds exactly when every finite colouring of the positive integers admits arbitrarily long monochromatic
arithmetic progressions. -/
def Cited.van_der_waerden_iff_arbitrarily_long_monochromatic : Prop :=
  IsVanDerWaerdenTheorem ↔ HasArbitrarilyLongMonochromaticProgressions

end Halbeisen
