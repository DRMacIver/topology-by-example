/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin037
import all TopologyByExample.Spaces.SparseTwin037
import Mathlib.Order.CountableDenseLinearOrder

/-!
# Symmetries of rational intervals

An order automorphism of the rationals acts faithfully on intervals.
A decomposition of the rational order as a lexicographic sum supplies
independent translations on countably many convex pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace

private def act (e : ℚ ≃o ℚ) : Interval ≃ₜ Interval where
  toFun x := ⟨e x.l, e x.r, e.strictMono x.lt⟩
  invFun x := ⟨e.symm x.l, e.symm x.r, e.symm.strictMono x.lt⟩
  left_inv _ := endpoints (e.symm_apply_apply _) (e.symm_apply_apply _)
  right_inv _ := endpoints (e.apply_symm_apply _) (e.apply_symm_apply _)
  continuous_toFun := cont_of_mono fun _ _ h ↦ ⟨e.monotone h.1, e.monotone h.2⟩
  continuous_invFun := cont_of_mono fun _ _ h ↦ ⟨e.symm.monotone h.1, e.symm.monotone h.2⟩

private def move (a : ℕ → ℚ) : ℕ ×ₗ ℚ ≃o ℕ ×ₗ ℚ where
  toFun x := toLex ((ofLex x).1, (ofLex x).2 + a (ofLex x).1)
  invFun x := toLex ((ofLex x).1, (ofLex x).2 - a (ofLex x).1)
  left_inv _ := by simp
  right_inv _ := by simp
  map_rel_iff' := by
    intro x y
    simp only [Equiv.coe_fn_mk, Prod.Lex.le_iff, ofLex_toLex]
    by_cases h : (ofLex x).1 = (ofLex y).1 <;> simp [h]

/-- Independent translations on countably many convex pieces of the rational
order induce uncountably many distinct homeomorphisms. -/
theorem not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup Interval := by
  intro h
  have := h.out
  have : Countable (ℕ ×ₗ ℚ) := ofLex.injective.countable
  obtain ⟨e⟩ := Order.iso_of_countable_dense (ℕ ×ₗ ℚ) ℚ
  let f (a : ℕ → ℚ) := act (e.symm.trans ((move a).trans e))
  have hi : Function.Injective f := by
    intro a b he
    funext n
    let x := e (toLex (n, 0))
    let i : Interval := ⟨x, x + 1, by linarith⟩
    have hh := congrArg (fun g : Interval ≃ₜ Interval ↦ (g i).l) he
    change e (move a (e.symm x)) = e (move b (e.symm x)) at hh
    have hs := congrArg (fun p : ℕ ×ₗ ℚ ↦ (ofLex p).2) (e.injective hh)
    simpa [x, move] using hs
  have := hi.countable
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → ℚ)
  obtain ⟨n, hn⟩ := hg fun n ↦ g n n + 1
  have := congrFun hn n
  linarith

/-- Translation by one moves the left endpoint of every interval. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty Interval := by
  intro h
  obtain ⟨x, hx⟩ := h.out (act (OrderIso.addRight (1 : ℚ)))
  have : x.l + 1 = x.l := congrArg Interval.l hx
  linarith

private def reflect (x : Interval) : Interval := ⟨-x.r, -x.l, neg_lt_neg x.lt⟩

private theorem reflect_involutive : Function.Involutive reflect :=
  fun _ ↦ endpoints (neg_neg _) (neg_neg _)

private theorem continuous_reflect : Continuous reflect :=
  cont_of_mono fun _ _ h ↦ ⟨neg_le_neg h.2, neg_le_neg h.1⟩

/-- Reflection fixes the interval with endpoints minus one and one. -/
theorem not_uniquelyHomogeneousSpace : ¬UniquelyHomogeneousSpace Interval := by
  intro h
  let e : Interval ≃ₜ Interval :=
    ⟨⟨reflect, reflect, reflect_involutive, reflect_involutive⟩,
      continuous_reflect, continuous_reflect⟩
  let x : Interval := ⟨-1, 1, by norm_num⟩
  have hx : e x = x := endpoints rfl (neg_neg _)
  have he : e = Homeomorph.refl Interval := (h.out x x).unique hx rfl
  have hn : (-1 : ℚ) = 0 := congrArg
    (fun g : Interval ≃ₜ Interval ↦ (g ⟨0, 1, zero_lt_one⟩).l) he
  norm_num at hn

end TopologyByExample.Spaces.RationalIntervalsUpperSetSpace
