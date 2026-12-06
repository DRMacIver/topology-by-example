/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.omega_one_cardinality: cardinality of the first uncountable ordinal

The item records two consequences of the description of `ω₁` as the least uncountable ordinal: the
set of ordinals below `ω₁` has cardinality `ℵ₁`, and every member of `ω₁` is countable. The first is
stated as written, with `ω₁` the glossary's `omegaOne` and `ℵ₁` as `Cardinal.aleph 1`.

The book's statement of the second part says that every `β ∈ ω₁` has cardinality exactly `ℵ₀`, which
fails for the finite ordinals (for `β = 0` the set of smaller ordinals is empty). The book's own
proof uses the test to separate the countable ordinals from the uncountable ones, so we assume the
intended claim is `|β| ≤ ℵ₀`. (Restricting to infinite `β` and keeping `|β| = ℵ₀` says the same
thing about ordinals below `ω₁`.)

The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 5.S.omega_one_cardinality. The set of ordinals below `ω₁` has cardinality `ℵ₁`. -/
theorem mk_Iio_omegaOne_eq_aleph_one : Cardinal.mk (Set.Iio omegaOne) = Cardinal.aleph 1 := by
  rw [Ordinal.cardinalMk_Iio, card_omegaOne, Cardinal.lift_aleph, Ordinal.lift_one]

/-- Halbeisen 5.S.omega_one_cardinality (repaired, see the module docstring). Every member `β` of
`ω₁`, read as the set of ordinals below `β`, has cardinality at most `ℵ₀`. -/
theorem mk_Iio_le_aleph0_of_mem_Iio_omegaOne :
    ∀ β ∈ Set.Iio omegaOne, Cardinal.mk (Set.Iio β) ≤ Cardinal.aleph0 := by
  intro β hβ
  have hβ' : β < omegaOne := hβ
  unfold omegaOne at hβ'
  rw [Cardinal.ord_aleph] at hβ'
  exact Cardinal.le_aleph0_iff_set_countable.2 (Cardinal.countable_Iio_of_lt_omega_one hβ')

end Halbeisen
