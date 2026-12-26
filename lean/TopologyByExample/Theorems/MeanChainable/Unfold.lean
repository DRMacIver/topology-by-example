/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.Fold
import Mathlib.Tactic.Linarith

/-!
# Unfolding the three legs

Truncate a coordinate at the four turning points. A linear combination
of the truncated readings changes the sign on alternate legs while
leaving the two tails constant. The construction has uniformly small
jumps even if the finer reading has nontrivial fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MeanChainable

namespace Levels

variable {X : Type*} (Q : Levels X) (s : X → ℝ)

/-- Replace the part to the left of `a` by its reading at `a`. -/
def clip (a x : X) : ℝ := if s x ≤ s a then Q.q a else Q.q x

theorem clip_left {a x : X} (h : s x ≤ s a) : Q.clip s a x = Q.q a := ite_eq_left h

theorem clip_right {a x : X} (h : s a < s x) : Q.clip s a x = Q.q x := ite_eq_right h.not_ge

theorem clip_close {δ : ℝ}
    (hc : ∀ x y, |s x - s y| < δ → |Q.q x - Q.q y| ≤ 1 / 3)
    {x y : X} (h : |s x - s y| < δ) (a : X) :
    |Q.clip s a x - Q.clip s a y| ≤ 1 / 3 := by
  rw [abs_lt] at h
  unfold clip
  split_ifs
  · norm_num
  all_goals apply hc; rw [abs_lt]; constructor <;> linarith

end Levels

namespace Fold

variable {X : Type*} {Q : Levels X} {s : X → ℝ} (F : Fold Q s)

/-- Height of the central excursion. -/
def R := Q.q F.c - Q.q F.b

theorem height : 98 < F.R := by unfold R; linarith [F.low, F.high, Q.gap']

/-- Change signs at the trough and peak and freeze both tails. -/
def p (x : X) : ℝ :=
  Q.q F.b - Q.clip s F.a x + 2 * (Q.clip s F.b x - Q.q F.b) -
    2 * (Q.clip s F.c x - Q.q F.c) + (Q.clip s F.d x - Q.q F.d)

theorem p_close (h : Q.Controls s) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x y, |s x - s y| < δ → |F.p x - F.p y| ≤ 2 := by
  obtain ⟨δ, hδ, hc⟩ := h
  refine ⟨δ, hδ, fun x y he ↦ ?_⟩
  have hd (u : X) := abs_le.mp (Q.clip_close s hc he u)
  rw [abs_le]
  unfold p
  constructor <;> linarith [hd F.a, hd F.b, hd F.c, hd F.d]

theorem p_left {x : X} (h : s x ≤ s F.a) : F.p x = Q.q F.b - Q.q F.a := by
  have hb := h.trans F.ab
  have hc := hb.trans F.bc
  rw [p, Q.clip_left s h, Q.clip_left s hb, Q.clip_left s hc, Q.clip_left s (hc.trans F.cd)]
  linarith

theorem p_first {x : X} (h : s F.a < s x) (hb : s x ≤ s F.b) :
    F.p x = Q.q F.b - Q.q x := by
  have hc := hb.trans F.bc
  rw [p, Q.clip_right s h, Q.clip_left s hb, Q.clip_left s hc, Q.clip_left s (hc.trans F.cd)]
  linarith

theorem p_middle {x : X} (h : s F.b < s x) (hc : s x ≤ s F.c) :
    F.p x = Q.q x - Q.q F.b := by
  rw [p, Q.clip_right s (F.ab.trans_lt h), Q.clip_right s h, Q.clip_left s hc,
    Q.clip_left s (hc.trans F.cd)]
  linarith

theorem p_last {x : X} (h : s F.c < s x) (hd : s x ≤ s F.d) :
    F.p x = 2 * F.R + Q.q F.b - Q.q x := by
  have hb := F.bc.trans_lt h
  rw [p, Q.clip_right s (F.ab.trans_lt hb), Q.clip_right s hb, Q.clip_right s h,
    Q.clip_left s hd, R]
  linarith

theorem p_right {x : X} (h : s F.d < s x) : F.p x = 2 * F.R + Q.q F.b - Q.q F.d := by
  have hc := F.cd.trans_lt h
  have hb := F.bc.trans_lt hc
  rw [p, Q.clip_right s (F.ab.trans_lt hb), Q.clip_right s hb, Q.clip_right s hc,
    Q.clip_right s h, R]
  linarith

theorem p_low : F.p F.a ≤ -F.R + 1 := by
  rw [F.p_left le_rfl, R]
  linarith [F.peak]

theorem p_high (h : Q.Controls s) : 2 * F.R - 1 ≤ F.p F.d := by
  have hcd : s F.c < s F.d := by
    obtain ⟨δ, hδ, hc⟩ := h
    apply lt_of_le_of_ne F.cd
    intro he
    have ht := abs_le.mp (hc F.c F.d (by simpa [he] using hδ))
    linarith [F.trough, F.high, F.low, Q.gap']
  rw [F.p_last hcd le_rfl]
  linarith [F.trough]

end Fold

end TopologyByExample.MeanChainable
