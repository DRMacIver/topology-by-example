/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.20: the order type of a well-ordered set is a unique ordinal

Let `A` be a set and `R` a well-ordering of its members. The item introduces the order type `o.t.(R)`
as an ordinal set, together with a bijection onto `A` that carries membership between members of the
ordinal to the relation `R` between their images, and says that this ordinal is unique with that
property. The named object is the glossary's `ZFSet.orderType`, so the first statement is about it,
and the second says that the ordinal set with the property is unique. The statements are made on
`ZFSet`, since they concern which set an ordinal is. A well-ordering is Mathlib's `IsWellOrder` on the
members of `A`, as in the glossary.

No hypothesis is added. The empty case is covered by the empty ordinal and the empty bijection.

The book's proof is not formalized here; it is left for the proof stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.20. The order type of a well-ordering of a set is an ordinal, and it is in bijection
with the set so that membership corresponds to the well-ordering. -/
theorem orderType_isOrdinal_and_iso (A : ZFSet.{u}) (R : ↥A → ↥A → Prop) [IsWellOrder ↥A R] :
    (ZFSet.orderType A R).IsOrdinal ∧
      ∃ w : ↥(ZFSet.orderType A R) ≃ ↥A,
        ∀ a b : ↥(ZFSet.orderType A R), a.1 ∈ b.1 ↔ R (w a) (w b) := by
  sorry

/-- Halbeisen 3.20 (uniqueness). For a well-ordering of a set, there is exactly one ordinal set that is
in bijection with the set so that membership corresponds to the well-ordering. -/
theorem exists_unique_ordinal_iso (A : ZFSet.{u}) (R : ↥A → ↥A → Prop) [IsWellOrder ↥A R] :
    ∃! o : ZFSet.{u}, o.IsOrdinal ∧
      ∃ w : ↥o ≃ ↥A, ∀ a b : ↥o, a.1 ∈ b.1 ↔ R (w a) (w b) := by
  sorry

end Halbeisen
