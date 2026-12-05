/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03
import Halbeisen.Ch03.I3_15

/-!
# Halbeisen 3.17: the real numbers are uncountable

Halbeisen 3.17. The set of real numbers is not countable. The real line is Lean's `ℝ`, and the claim is
about the whole carrier, `Set.univ : Set ℝ`, with "countable" read as in the glossary (finite or countably
infinite, Mathlib's `Set.Countable`), so "uncountable" is its negation. The statement is at type level and
adds no hypothesis.

The proof follows the book. If the reals were countable, then by the cardinality identity of 3.15 the
subsets of the naturals would be countable too. A countable nonempty set is the image of the naturals under a
surjection, and a diagonal argument shows that no map from the naturals onto the subsets of the naturals
exists: the set of naturals `n` that are missing from the `n`-th set in the list is not in the list. The
subsets of the naturals are identified with the functions from the naturals to two-element sets, as in the
book, so the diagonal set is the function that flips each value on the diagonal; this is Mathlib's Cantor
diagonal theorem for `Set ℕ`.

The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 3.17. The set of all real numbers is not countable. -/
theorem univ_real_not_countable : ¬ (Set.univ : Set ℝ).Countable := by
  intro h
  have hR : Countable ℝ := Set.countable_univ_iff.mp h
  have hle : Cardinal.mk (Set ℕ) ≤ Cardinal.aleph0 := by
    rw [← mk_real_eq_mk_set_nat]
    exact Cardinal.mk_le_aleph0_iff.mpr hR
  have hS : Countable (Set ℕ) := Cardinal.mk_le_aleph0_iff.mp hle
  obtain ⟨g, hg⟩ := exists_surjective_nat (Set ℕ)
  exact Function.cantor_surjective g hg

end Halbeisen
