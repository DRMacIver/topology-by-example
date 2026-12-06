/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.17: a nonzero ordinal and its leading Cantor normal form term are in bijection

For every nonzero ordinal `α`, the set of ordinals below `α` (the book's `α` as a set, `Set.Iio α`) is in
bijection with the set of ordinals below `cnf₀(α)` (the glossary's `cnfZero α`, the first term of the Cantor
normal form of `α`). The statement asks for the existence of such a bijection as `Nonempty` of an equivalence.

The book takes `α > 0` for `cnf₀`; the Lean `cnfZero` is total with junk value `0` at `α = 0`, so the
hypothesis `0 < α` is restored explicitly. The book's proof uses its Lemma 5.16, which is an item of its own
with a given proof; the statement here does not depend on it, so no Cited hypothesis is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Splitting a nonzero ordinal at its leading power of `ω`: the leading term `cnf₀(α)` followed by the
remainder `α % ω^e`, which lies below `ω^e` and so below `cnf₀(α)`. -/
private theorem cnfZero_add_mod {α : Ordinal.{u}} (hα : α ≠ 0) :
    α = cnfZero α + α % Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α := by
  rw [cnfZero_eq_of_ne_zero hα]
  exact (Ordinal.div_add_mod _ _).symm

/-- The remainder of a division by a power of `ω` lies below that power. -/
private theorem mod_lt_opow (α e : Ordinal.{u}) :
    α % Ordinal.omega0 ^ e < Ordinal.omega0 ^ e :=
  Ordinal.mod_lt α (Ordinal.opow_ne_zero e Ordinal.omega0_ne_zero)

/-- A nonzero ordinal and its leading term `cnf₀(α)` have the same cardinality. The argument: if the
leading exponent is `0`, then `cnf₀(α) = α`; otherwise the leading term is infinite and bounds the
remainder, so adding the remainder does not change the cardinality. -/
private theorem card_eq_card_cnfZero {α : Ordinal.{u}} (hα : α ≠ 0) :
    α.card = (cnfZero α).card := by
  rcases eq_or_ne (Ordinal.log Ordinal.omega0 α) 0 with h0 | h0
  · have h : cnfZero α = α := by
      rw [cnfZero_eq_of_ne_zero hα, h0]
      simp
    rw [h]
  · have hωe : Ordinal.omega0 ≤ Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α := by
      calc Ordinal.omega0 = Ordinal.omega0 ^ (1 : Ordinal.{u}) := (Ordinal.opow_one _).symm
        _ ≤ Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α :=
          Ordinal.opow_le_opow_right Ordinal.omega0_pos (Order.one_le_iff_ne_zero.2 h0)
    have hk : α / Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α ≠ 0 := by
      intro hk
      have h1 := Ordinal.div_add_mod α (Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α)
      rw [hk, mul_zero, zero_add] at h1
      have h2 := Ordinal.opow_log_le_self Ordinal.omega0 hα
      have h3 := mod_lt_opow α (Ordinal.log Ordinal.omega0 α)
      rw [h1] at h3
      exact absurd h2 (not_le.2 h3)
    have hb : Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α ≤ cnfZero α := by
      rw [cnfZero_eq_of_ne_zero hα]
      calc Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α
          = Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α * 1 := (mul_one _).symm
        _ ≤ Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α *
              (α / Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α) :=
          mul_le_mul_right (Order.one_le_iff_ne_zero.2 hk) _
    have hr : α % Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α ≤ cnfZero α :=
      (mod_lt_opow α (Ordinal.log Ordinal.omega0 α)).le.trans hb
    have hinf : Ordinal.omega0 ≤ cnfZero α := hωe.trans hb
    calc α.card = (cnfZero α + α % Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α).card :=
          congrArg Ordinal.card (cnfZero_add_mod hα)
      _ = (cnfZero α).card + (α % Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α).card :=
          Ordinal.card_add _ _
      _ = (cnfZero α).card := by
          apply Cardinal.add_eq_left
          · rw [← Ordinal.card_omega0]
            exact Ordinal.card_le_card hinf
          · exact Ordinal.card_le_card hr

/-- Halbeisen 5.17. For every nonzero ordinal `α`, there is a bijection between the ordinals below `α`
and the ordinals below the leading Cantor normal form term `cnf₀(α)`. -/
theorem nonempty_equiv_iio_cnfZero {α : Ordinal.{u}} (hα : 0 < α) :
    Nonempty (Set.Iio α ≃ Set.Iio (cnfZero α)) := by
  have h : Cardinal.mk (Set.Iio α) = Cardinal.mk (Set.Iio (cnfZero α)) := by
    rw [Ordinal.cardinalMk_Iio, Ordinal.cardinalMk_Iio, card_eq_card_cnfZero hα.ne']
  exact Cardinal.eq.1 h

end Halbeisen
