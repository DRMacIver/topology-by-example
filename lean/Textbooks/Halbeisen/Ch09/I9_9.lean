/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.9: many non-principal ultrafilters on `ω`

The item asserts a lower bound of `2 ^ 𝔠` on the number of free ultrafilters over the naturals. The Lean statement
says that the set of non-principal ultrafilters on `ℕ`, that is the `Ultrafilter ℕ` whose filter lies below
`Filter.cofinite`, has cardinality at least `2 ^ 𝔠` in `Cardinal.{0}`. The claim is unconditional, since the book
asserts it without a hypothesis. The book's argument runs through an independent family of infinite subsets of `ω` of cardinality `𝔠`, which the
preceding item supplies. The proof here does not go through that family. It counts the ultrafilters on `ℕ` with
Mathlib's theorem that an infinite type carries `2 ^ 2 ^ #α` ultrafilters, and then discards the countably many
principal (pure) ultrafilters, leaving the non-principal count. The item has a single claim, and no part of it is
deferred.

Reading choice: "there are `2 ^ 𝔠` pairwise distinct" is taken in its literal form, a family of that many
distinct members, so the statement is the inequality `2 ^ 𝔠 ≤ #(non-principal ultrafilters)`. The reverse
inequality, that there are at most `2 ^ 𝔠` ultrafilters on `ℕ`, is not part of the item and is not stated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen 9.9. The cardinality of the set of free ultrafilters on the naturals, those whose filter is below
the cofinite filter, is at least `2 ^ 𝔠`. -/
theorem two_pow_continuum_le_card_nonprincipal_ultrafilters :
    (2 : Cardinal.{0}) ^ Cardinal.continuum ≤
      #{U : Ultrafilter ℕ // (U : Filter ℕ) ≤ Filter.cofinite} := by
  -- Mathlib counts all ultrafilters on `ℕ` as `2 ^ 2 ^ ℵ₀ = 2 ^ 𝔠`.
  have hU : #(Ultrafilter ℕ) = (2 : Cardinal.{0}) ^ Cardinal.continuum := by
    rw [Cardinal.mk_ultrafilter_of_infinite, Cardinal.mk_nat, Cardinal.two_power_aleph0]
  -- Every ultrafilter is either non-principal (below the cofinite filter) or pure, so the
  -- non-principal ones together with the countably many pure ones cover all ultrafilters.
  have hsurj : Function.Surjective
      (Sum.elim (fun U : {U : Ultrafilter ℕ // (U : Filter ℕ) ≤ Filter.cofinite} => U.1)
        (fun n : ℕ => (pure n : Ultrafilter ℕ))) := by
    intro U
    rcases U.le_cofinite_or_eq_pure with h | ⟨a, ha⟩
    · exact ⟨Sum.inl ⟨U, h⟩, rfl⟩
    · exact ⟨Sum.inr a, ha.symm⟩
  have hle : #(Ultrafilter ℕ) ≤
      #{U : Ultrafilter ℕ // (U : Filter ℕ) ≤ Filter.cofinite} + Cardinal.aleph0 := by
    calc #(Ultrafilter ℕ)
        ≤ #({U : Ultrafilter ℕ // (U : Filter ℕ) ≤ Filter.cofinite} ⊕ ℕ) :=
          Cardinal.mk_le_of_surjective hsurj
      _ = #{U : Ultrafilter ℕ // (U : Filter ℕ) ≤ Filter.cofinite} + Cardinal.aleph0 := by
          rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
  by_contra hlt
  have hlt' : #{U : Ultrafilter ℕ // (U : Filter ℕ) ≤ Filter.cofinite} < (2 : Cardinal.{0}) ^ Cardinal.continuum :=
    not_le.mp hlt
  have hc : Cardinal.aleph0 ≤ (2 : Cardinal.{0}) ^ Cardinal.continuum :=
    Cardinal.aleph0_lt_continuum.le.trans (Cardinal.cantor _).le
  have hsum := Cardinal.add_lt_of_lt hc hlt'
    (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _))
  rw [hU] at hle
  exact absurd (lt_of_le_of_lt hle hsum) (lt_irrefl _)

end Halbeisen
