/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen, Related Result 93: van der Waerden numbers

This file records the definition of the van der Waerden number, which is the content of Related Result 93,
and the literature pointer about its asymptotic lower bounds. The number is the least positive integer `N` with
a monochromatic-progression property for colourings of the integers from `1` to `N`. The property and the number
are not in the glossary and only this item uses them, so both are local notions here. The claim stated is that
the number is the least positive integer with the property, for every positive number of colours and every
family of positive lengths; the existence of such an integer is part of that claim, since the book's wording
"least" presupposes it. The arithmetic progressions are the glossary's non-constant progressions.

The colourings are total functions on `ℕ`, as the chapter's convention requires; only their values on the
integers from `1` to `N` matter for the property.

The asymptotic lower bounds of Brown, Landman and Robertson are a literature pointer without a precise
statement in the book, so they are not formalised here. Nothing in this file is proved.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen, Related Result 93 (local notion). For `r` colours and lengths `l : Fin r → ℕ`, the number `N` has
the van der Waerden property when every colouring of `ℕ` with colours in `Fin r` has, for some colour `i`, a
non-constant arithmetic progression of length `l i` inside the integers from `1` to `N` all of whose terms have
colour `i`. -/
def IsVanDerWaerdenBound (r : ℕ) (l : Fin r → ℕ) (N : ℕ) : Prop :=
  ∀ c : ℕ → Fin r, ∃ i : Fin r, ∃ A : Set ℕ,
    IsArithmeticProgression (l i) A ∧ A ⊆ Set.Icc 1 N ∧ ∀ x ∈ A, c x = i

-- LOCAL DEF
/-- Halbeisen, Related Result 93 (local notion). The van der Waerden number for `r` colours and lengths `l`: the
least positive integer with the van der Waerden property, taken as the infimum of the set of such integers. -/
noncomputable def vanDerWaerdenNumber (r : ℕ) (l : Fin r → ℕ) : ℕ :=
  sInf {N : ℕ | 0 < N ∧ IsVanDerWaerdenBound r l N}

/-- Halbeisen, Related Result 93, the van der Waerden numbers. For every positive number `r` of colours and every
family of positive lengths `l_1, …, l_r`, the van der Waerden number is the least positive integer with the van
der Waerden property for `r` and the lengths. -/
def RelatedResult.van_der_waerden_number_isLeast : Prop :=
  ∀ r : ℕ, 0 < r → ∀ l : Fin r → ℕ, (∀ i, 0 < l i) →
    IsLeast {N : ℕ | 0 < N ∧ IsVanDerWaerdenBound r l N} (vanDerWaerdenNumber r l)

end Halbeisen
