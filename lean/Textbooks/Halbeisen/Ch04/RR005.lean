/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen, Related Result 5: Finite colourings of ℚ

This file records the claims the Related Result makes about finite colourings of the rational numbers. The first
is that an explicit 2-colouring of the pairs of rationals, built from an enumeration of `ℚ`, has no infinite
homogeneous set order-isomorphic to `ℚ`. The second is that for each positive `n` there is a least number `t_n`
such that every finite colouring of `[ℚ]^n` has an infinite subset order-isomorphic to `ℚ` on which `[X]^n` takes
at most `t_n` colours, together with the recurrence the Related Result gives for these numbers. The recurrence is
stated conditionally on the existence of the least numbers, so that the value of the auxiliary `sInf` is never
read on its own. The identification of the numbers with the tangent numbers (a pointer to an integer sequence in
the literature) is not stated, since the glossary has no definition of tangent numbers. The citations of Devlin
and Vuksanović are not formalised.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

open Classical in
-- LOCAL DEF
/-- Halbeisen, Related Result 5. The colouring of the finite subsets of `ℚ` built from an enumeration `e`
of `ℚ`: a finite set gets colour `0` when every two of its elements that are in increasing order also
have increasing indices under `e`, and colour `1` otherwise. On two-element sets this is the colouring of
pairs described in the Related Result; its values on other finite sets play no role in the claim. -/
noncomputable def enumColouring (e : ℕ ≃ ℚ) : Finset ℚ → Fin 2 :=
  fun x => if ∀ a ∈ x, ∀ b ∈ x, a < b → e.symm a < e.symm b then 0 else 1

-- LOCAL DEF
/-- Halbeisen, Related Result 5. A number `t` is a colour bound for `n` when every finite colouring
(with any number of colours) of `[ℚ]^n` has an infinite subset `X` order-isomorphic to `ℚ` such that
`[X]^n` takes at most `t` colours. -/
def IsColourBound (n t : ℕ) : Prop :=
  ∀ (r : ℕ) (π : Finset ℚ → Fin r), ∃ X : Set ℚ, Nonempty (X ≃o ℚ) ∧
    (π '' finSubsets X n).encard ≤ (t : ENat)

-- LOCAL DEF
/-- Halbeisen, Related Result 5. The number `t_n`, the least colour bound for `n`, taken as an infimum.
Its identification with the least colour bound is the claim `RelatedResult.colour_bound_least`. -/
noncomputable def colourBoundNumber (n : ℕ) : ℕ :=
  sInf {t | IsColourBound n t}

/-- Halbeisen, Related Result 5. For the enumeration `e` of `ℚ`, the colouring `enumColouring e` has no
infinite homogeneous set order-isomorphic to `ℚ`. -/
def RelatedResult.enum_colouring_no_homogeneous_copy : Prop :=
  ∀ e : ℕ ≃ ℚ, ∀ H : Set ℚ, Nonempty (H ≃o ℚ) → ¬ IsHomogeneous (enumColouring e) 2 H

/-- Halbeisen, Related Result 5. For every positive `n`, the least colour bound `t_n` for `n` exists,
that is, `t_n` is the least `t` such that `IsColourBound n t`. -/
def RelatedResult.colour_bound_least : Prop :=
  ∀ n : ℕ, 0 < n → IsLeast {t | IsColourBound n t} (colourBoundNumber n)

/-- Halbeisen, Related Result 5. Assuming the least colour bounds exist, `t_1 = 1` and, for `n ≥ 2`,
`t_n` is the sum over `i` from `1` to `n - 1` of the binomial coefficient `C(2n - 2, 2i - 1)` times
`t_i · t_{n - i}`. -/
def RelatedResult.colour_bound_recurrence : Prop :=
  (∀ n : ℕ, 0 < n → IsLeast {t | IsColourBound n t} (colourBoundNumber n)) →
    colourBoundNumber 1 = 1 ∧ ∀ n : ℕ, 2 ≤ n →
      colourBoundNumber n = ∑ i ∈ Finset.Icc 1 (n - 1),
        Nat.choose (2 * n - 2) (2 * i - 1) * colourBoundNumber i * colourBoundNumber (n - i)

end Halbeisen
