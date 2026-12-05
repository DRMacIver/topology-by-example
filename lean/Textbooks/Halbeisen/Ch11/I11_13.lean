/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.13: P-points, Q-points and Ramsey ultrafilters through functions

The item characterises three kinds of free ultrafilter on `ω` by a condition on functions `ω → ω`. A
function `f` is finite-to-one when each of its fibres is finite. The restriction of `f` to a set `x` is
constant, finite-to-one, or one-to-one according to the usual condition on the values `f n` for `n ∈ x`. The
three parts are stated as three separate theorems, each a biconditional between a glossary predicate
(`IsPPointUltrafilter`, `IsQPointUltrafilter`, `IsRamseyUltrafilter`) and a condition on functions.

The restriction is written with `∃ c, ∀ n ∈ x, f n = c` (constant), `IsFiniteToOneOn f x` (finite-to-one) and
`Set.InjOn f x` (one-to-one). Membership in the ultrafilter is `x ∈ U`. The ultrafilter is free, as the item
assumes; the freeness hypothesis is kept as an explicit hypothesis of each theorem, since the right-hand side
of each biconditional holds for a principal ultrafilter. The function in part (b) is required to be
finite-to-one, as the book states it. The book's proof uses Fact 11.10 and is not restated here; the proofs
are pending in this formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.13(a). A free ultrafilter `U` on `ω` is a P-point exactly when every map `f : ω → ω` becomes
constant or finite-to-one on some member of `U`. -/
theorem isPPointUltrafilter_iff_exists_const_or_finiteToOneOn (U : Ultrafilter ℕ)
    (hU : IsFreeUltrafilter U) :
    IsPPointUltrafilter U ↔
      ∀ f : ℕ → ℕ, ∃ x ∈ U, (∃ c : ℕ, ∀ n ∈ x, f n = c) ∨ IsFiniteToOneOn f x := by
  sorry

/-- Halbeisen 11.13(b). A free ultrafilter `U` on `ω` is a Q-point exactly when each finite-to-one map
`f : ω → ω` is injective on some member of `U`. -/
theorem isQPointUltrafilter_iff_exists_injOn_of_finiteToOne (U : Ultrafilter ℕ)
    (hU : IsFreeUltrafilter U) :
    IsQPointUltrafilter U ↔
      ∀ f : ℕ → ℕ, IsFiniteToOne f → ∃ x ∈ U, Set.InjOn f x := by
  sorry

/-- Halbeisen 11.13(c). A free ultrafilter `U` on `ω` is Ramsey exactly when every map `f : ω → ω` becomes
constant or injective on some member of `U`. -/
theorem isRamseyUltrafilter_iff_exists_const_or_injOn (U : Ultrafilter ℕ)
    (hU : IsFreeUltrafilter U) :
    IsRamseyUltrafilter U ↔
      ∀ f : ℕ → ℕ, ∃ x ∈ U, (∃ c : ℕ, ∀ n ∈ x, f n = c) ∨ Set.InjOn f x := by
  sorry

end Halbeisen
