/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.aleph_one_small_subsets: an uncountable well-orderable subset of ℵ₁ whose small subsets are countable

The item asserts that the set ℵ₁ has an uncountable well-orderable subset A with the following property: each
subset B of A whose cardinal is below the cardinal of A is itself countable. The set ℵ₁ is rendered as the set of ordinals below the
initial ordinal ω₁ (Basic's convention for an ordinal used as a set), and the subsets are Set Ordinal.{0}.
Well-orderability is Chapter 3's `IsWellOrderableSet`, uncountability is the negation of `Set.Countable`, and
cardinalities are `Cardinal.mk`. The statement is an existential, with the set A not named; the book's
"say A" introduces only a name for the witness. No hypothesis is added, and no claim is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- The cardinality of the set of ordinals below `ω₁` is `ℵ₁`, lifted to universe `1`. -/
private theorem mk_Iio_omegaOne : Cardinal.mk (Set.Iio omegaOne) = Cardinal.aleph.{1} 1 := by
  rw [Ordinal.cardinalMk_Iio, card_omegaOne, Cardinal.lift_aleph, Ordinal.lift_one]

/-- The set of ordinals below `ω₁` is well-orderable: it carries the restriction of the ordinal order,
which is a well-ordering. -/
private theorem isWellOrderableSet_Iio_omegaOne : IsWellOrderableSet (Set.Iio omegaOne) := by
  refine ⟨{p : Ordinal.{0} × Ordinal.{0} | p.1 < p.2}, ?_⟩
  rw [isWellOrderingOn_iff]
  have h : IsWellOrder (Set.Iio omegaOne) (· < ·) := inferInstance
  exact h

/-- A subset of `ω₁` (as a set of ordinals) of cardinality below `ℵ₁` is countable: if it were
uncountable, its cardinality would be above `ℵ₀`, hence at least its successor `ℵ₁`. -/
private theorem countable_of_mk_lt_mk_Iio_omegaOne {B : Set Ordinal.{0}}
    (h : Cardinal.mk B < Cardinal.mk (Set.Iio omegaOne)) : B.Countable := by
  by_contra hB
  have h1 : Cardinal.aleph0.{1} < Cardinal.mk B :=
    not_le.1 fun hle => hB (Cardinal.le_aleph0_iff_set_countable.1 hle)
  have h2 : Cardinal.aleph.{1} 1 ≤ Cardinal.mk B := by
    rw [← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt h1
  rw [mk_Iio_omegaOne] at h
  exact absurd h (not_lt.2 h2)

/-- Halbeisen 5.S.aleph_one_small_subsets. There is a well-orderable, uncountable subset `A` of ℵ₁ such that
every subset of `A` of strictly smaller cardinality is countable. -/
theorem exists_uncountable_wellorderable_subset_aleph_one_small_countable :
    ∃ A : Set Ordinal.{0}, A ⊆ Set.Iio omegaOne ∧ IsWellOrderableSet A ∧ ¬ A.Countable ∧
      ∀ B : Set Ordinal.{0}, B ⊆ A → Cardinal.mk B < Cardinal.mk A → B.Countable := by
  refine ⟨Set.Iio omegaOne, subset_rfl, isWellOrderableSet_Iio_omegaOne,
    not_countable_Iio_omegaOne, fun B _ hB => ?_⟩
  exact countable_of_mk_lt_mk_Iio_omegaOne hB

end Halbeisen
