/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.18: cardinalities of finite subsets and finite sequences of an infinite ordinal

For an infinite ordinal `α`, meaning `ω ≤ α`, the ordinal read as the set `Set.Iio α` has the same
cardinality as the family of its finite subsets, as the family of its finite lists without
repetitions, and as the family of all its finite lists. The families are the glossary's `finSets`,
`injFiniteSeqs` and `finiteSeqs` applied to `Set.Iio α`, and cardinalities are `Cardinal.mk`. The
three equalities are stated as three theorems, and the existence of an injection from the finite
sequences into `α` is stated as a fourth.

The second sentence of the item asks for one class function, defined uniformly for all infinite
ordinals, whose restriction to each `{α} × seq(α)` induces an injection into `α`. The uniform
choice of these injections is a deferred statement (class DEFERRED_CHOICE: with choice, a
pointwise injection can be picked for each ordinal separately, so the uniformity is not a
mathematical content of the Lean). It is not formalized here. The pointwise injection that the
uniform function would supply is stated as `exists_injective_finiteSeqs_Iio`.

No hypothesis is added and no glossary notion drops a condition that this item uses. The book's
proof is not formalized here; it is deferred to a later stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.18. For an infinite ordinal `α`, the cardinality of `α` equals the cardinality of
the family of its finite subsets. -/
theorem card_Iio_eq_card_finSets {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α) :
    Cardinal.mk (Set.Iio α) = Cardinal.mk (finSets (Set.Iio α)) := by
  sorry

/-- Halbeisen 5.18. For an infinite ordinal `α`, the cardinality of the family of its finite subsets
equals the cardinality of the family of its finite sequences without repetitions. -/
theorem card_finSets_eq_card_injFiniteSeqs_Iio {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α) :
    Cardinal.mk (finSets (Set.Iio α)) = Cardinal.mk (injFiniteSeqs (Set.Iio α)) := by
  sorry

/-- Halbeisen 5.18. For an infinite ordinal `α`, the cardinality of the family of finite sequences
without repetitions over `α` equals the cardinality of the family of all finite sequences over `α`. -/
theorem card_injFiniteSeqs_eq_card_finiteSeqs_Iio {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α) :
    Cardinal.mk (injFiniteSeqs (Set.Iio α)) = Cardinal.mk (finiteSeqs (Set.Iio α)) := by
  sorry

/-- Halbeisen 5.18 (pointwise form of the injection statement). For an infinite ordinal `α`, there is
an injection from the family of finite sequences over `α` into `α`. -/
theorem exists_injective_finiteSeqs_Iio {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α) :
    ∃ f : finiteSeqs (Set.Iio α) → Set.Iio α, Function.Injective f := by
  sorry

end Halbeisen
