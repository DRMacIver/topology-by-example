/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.omega_construction: the smallest inductive set containing the empty set

The item constructs the smallest inductive set containing the empty set, and says that this set is the
least non-empty limit ordinal. The set is Mathlib's `ZFSet.omega`, the named object `ω` of the glossary
(`IsInductive` and `IsLimitOrdinal` are the glossary's notions). The formal content is the list of
properties that the item asserts of `ω`: it contains `∅`, it is inductive, it is contained in every
inductive set containing `∅`, it is a non-empty limit ordinal that is least among the non-empty limit
ordinals, and it is the union of its own members. Each non-empty member of `ω` is a successor ordinal,
which the item's proof draws as a consequence. The "least" comparison is read in the ordering of
ordinals by membership, which the book uses; for ordinals this agrees with the inclusion ordering. The
book's construction of `ω` through the separation of `I ∩ Ω` and the minimal element of a class of
ordinals is a proof, and is not formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.omega_construction. The empty set is a member of `ω`. -/
theorem empty_mem_omega : ∅ ∈ ZFSet.omega.{u} := by
  sorry

/-- Halbeisen 3.S.omega_construction. The set `ω` is inductive. -/
theorem omega_isInductive : ZFSet.IsInductive ZFSet.omega.{u} := by
  sorry

/-- Halbeisen 3.S.omega_construction. The set `ω` is the smallest inductive set containing the empty
set: every inductive set that contains the empty set includes `ω`. -/
theorem omega_subset_of_inductive (I : ZFSet.{u}) (hI0 : ∅ ∈ I) (hI : ZFSet.IsInductive I) :
    ZFSet.omega.{u} ⊆ I := by
  sorry

/-- Halbeisen 3.S.omega_construction. The set `ω` is a limit ordinal in the book's sense. -/
theorem omega_isLimitOrdinal : IsLimitOrdinal ZFSet.omega.{u} := by
  sorry

/-- Halbeisen 3.S.omega_construction. The set `ω` is non-empty. -/
theorem omega_ne_empty : ZFSet.omega.{u} ≠ ∅ := by
  sorry

/-- Halbeisen 3.S.omega_construction. The union of the members of `ω` is `ω` itself. -/
theorem omega_sUnion_eq_self : ZFSet.sUnion ZFSet.omega.{u} = ZFSet.omega.{u} := by
  sorry

/-- Halbeisen 3.S.omega_construction. Among the non-empty limit ordinals, `ω` is the least: every
non-empty limit ordinal `α` equals `ω` or has `ω` as a member. -/
theorem omega_le_of_nonempty_limit (α : ZFSet.{u}) (hα : IsLimitOrdinal α) (hne : α ≠ ∅) :
    ZFSet.omega.{u} = α ∨ ZFSet.omega.{u} ∈ α := by
  sorry

/-- Halbeisen 3.S.omega_construction. Each member of `ω` other than the empty set is a successor
ordinal. -/
theorem isSuccessorOrdinal_of_mem_omega_ne_empty (α : ZFSet.{u}) (hα : α ∈ ZFSet.omega.{u})
    (hne : α ≠ ∅) : IsSuccessorOrdinal α := by
  sorry

end Halbeisen
