/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWStar

/-!
# Shifting the spokes of a countable star

Index the spokes by the integers. Translation moves each tip through an infinite orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CWStar

/-- Translating an integer labelling of the spokes gives an element of infinite order. -/
theorem countableStar_not_torsion : ¬TorsionHomeomorphismGroup CountableStar := by
  intro ht
  let e := Equiv.intEquivNat
  let f := permHomeo (e.symm.trans ((Equiv.addRight (1 : ℤ)).trans e))
  let a (i : ℤ) := tip (e i)
  have step (i : ℤ) : f (a i) = a (i + 1) := by
    simp [a, f, tip_eq, permHomeo]
  obtain ⟨n, hn, he⟩ := ht.out f
  have iter (m : ℕ) : (f : CountableStar → CountableStar)^[m] (a 0) = a m := by
    induction m with
    | zero => simp
    | succ m ih => rw [Function.iterate_succ_apply', ih, step, Nat.cast_succ]
  have h : a n = a 0 := (iter n).symm.trans (congrFun he (a 0))
  simp only [a, tip_eq, pt.injEq, Equiv.apply_eq_iff_eq, Int.natCast_eq_zero] at h
  exact hn.ne' h.1

end TopologyByExample.CWStar
