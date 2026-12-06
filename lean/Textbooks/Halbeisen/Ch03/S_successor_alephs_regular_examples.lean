/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.successor_alephs_regular_examples: successor alephs with small indices are regular

The item gives three examples of regular cardinals, the alephs `ω₁`, `ω₁₇` and `ω_{ω+5}`, and justifies
each by writing it as the successor of the preceding aleph. The Lean statements record the three
successor identities and the three regularity claims as separate theorems. Regularity is Basic's
`Halbeisen.IsRegularCardinal` (an infinite cardinal whose cofinality is itself), and the alephs are
Mathlib's `Cardinal.aleph`, indexed by the Mathlib ordinals `1`, `17` and `ω + 5`. The book's
justification that successor cardinals are regular is a separate item (Proposition 3.29) and is not
restated here; the regularity claims are stated as the book's conclusions, with no hypothesis added. The successor
identities come from Mathlib's `Cardinal.succ_aleph` and ordinal arithmetic; each regularity claim is
the successor-of-an-infinite-cardinal fact `Cardinal.isRegular_succ`, bridged through `isRegularCardinal_iff`.
Nothing in this item is left unformalized, and the item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.successor_alephs_regular_examples. The aleph with index `1` is the successor of
the aleph with index `0`. -/
theorem aleph_one_eq_succ_aleph_zero_example :
    Cardinal.aleph 1 = Order.succ (Cardinal.aleph 0 : Cardinal.{u}) := by
  rw [Cardinal.succ_aleph, zero_add]

/-- Halbeisen 3.S.successor_alephs_regular_examples. The aleph with index `17` is the successor of
the aleph with index `16`. -/
theorem aleph_seventeen_eq_succ_aleph_sixteen :
    Cardinal.aleph 17 = Order.succ (Cardinal.aleph 16 : Cardinal.{u}) := by
  rw [Cardinal.succ_aleph]
  norm_num

/-- Halbeisen 3.S.successor_alephs_regular_examples. The aleph with index `ω + 5` is the successor of
the aleph with index `ω + 4`. -/
theorem aleph_omega_add_five_eq_succ_aleph_omega_add_four :
    Cardinal.aleph (Ordinal.omega0 + 5) =
      Order.succ (Cardinal.aleph (Ordinal.omega0 + 4) : Cardinal.{u}) := by
  rw [Cardinal.succ_aleph, add_assoc]
  norm_num

/-- Halbeisen 3.S.successor_alephs_regular_examples. The aleph with index `1`, that is `ω₁`, is
regular. -/
theorem aleph_one_isRegular : IsRegularCardinal (Cardinal.aleph 1 : Cardinal.{u}) := by
  rw [isRegularCardinal_iff]
  exact Cardinal.isRegular_aleph_one

/-- Halbeisen 3.S.successor_alephs_regular_examples. The aleph with index `17`, that is `ω₁₇`, is
regular. -/
theorem aleph_seventeen_isRegular : IsRegularCardinal (Cardinal.aleph 17 : Cardinal.{u}) := by
  rw [isRegularCardinal_iff, aleph_seventeen_eq_succ_aleph_sixteen]
  exact Cardinal.isRegular_succ (Cardinal.aleph0_le_aleph _)

/-- Halbeisen 3.S.successor_alephs_regular_examples. The aleph with index `ω + 5`, that is
`ω_{ω+5}`, is regular. -/
theorem aleph_omega_add_five_isRegular :
    IsRegularCardinal (Cardinal.aleph (Ordinal.omega0 + 5) : Cardinal.{u}) := by
  rw [isRegularCardinal_iff, aleph_omega_add_five_eq_succ_aleph_omega_add_four]
  exact Cardinal.isRegular_succ (Cardinal.aleph0_le_aleph _)

end Halbeisen
