/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableOrdinalSpaces

/-!
# The ordinal space up to the second limit ordinal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OrdinalSpace

/-- The order type of the closed interval from zero through the second limit ordinal. -/
abbrev secondLimitSuccessor : Ordinal.{0} := Ordinal.omega0 * 2 + 1

theorem secondLimit_countable : Countable (Set.Iio secondLimitSuccessor) := by
  refine (Cardinal.countable_Iio_of_lt_omega_one ?_).to_subtype
  rw [secondLimitSuccessor, Ordinal.mul_two]
  have h := Ordinal.omega0_lt_omega_one.{0}
  exact Ordinal.isPrincipal_add_omega 1 (Ordinal.isPrincipal_add_omega 1 h h)
    (Ordinal.one_lt_omega0.trans h)

theorem omega_lt_secondLimitSuccessor : Ordinal.omega0 < secondLimitSuccessor :=
  omega0_lt_omega0_mul_two.trans (Order.lt_add_one_iff.mpr le_rfl)

theorem secondLimitSuccessor_not_limit : ¬Order.IsSuccLimit secondLimitSuccessor := by
  rw [secondLimitSuccessor, ← Order.succ_eq_add_one]
  exact Order.not_isSuccLimit_succ _

end TopologyByExample.OrdinalSpace
