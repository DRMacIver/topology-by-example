/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Stagger
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Opening a gap between the two fans

A small shrinkage of the depth leaves room for distinct horizontal
offsets. One part of the offset separates the arms of one fan. The
other part keeps the two fans apart even when the ideal depths agree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn

/-- Horizontal shift, before multiplying by the small common factor. -/
def shift (n : ℕ) (b : Bool) (d : Arm) (t : ℝ) :=
  (if b then 7 else 1) + (d.val : ℝ) * ((ticks n : ℝ) - t) / ticks n

/-- Adjusted horizontal position. -/
def position (n : ℕ) (η : ℝ) (b : Bool) (d : Arm) (t : ℝ) :=
  (1 - 12 * η) * level n d t + η * shift n b d t

/-- The point of the intermediate drawing. -/
def tracePoint (n : ℕ) (η : ℝ) (b : Bool) (d : Arm) (t : ℝ) : Plane :=
  (position n η b d t, altitude n η b t)

variable {t u η : ℝ} {n : ℕ}

theorem shift_bounds (b : Bool) (d : Arm) (ht : t ∈ Icc (0 : ℝ) (ticks n)) :
    shift n b d t ∈ Icc (if b then 7 else 1) ((if b then 7 else 1) + 4) := by
  have h : 0 < (ticks n : ℝ) := by linarith [ticks_bound n]
  have hd : (d.val : ℝ) ≤ 4 := by exact_mod_cast (show d.val ≤ 4 by omega)
  have hh : 0 ≤ (ticks n : ℝ) - t := sub_nonneg.mpr ht.2
  refine ⟨le_add_of_nonneg_right (by positivity), add_le_add le_rfl ?_⟩
  exact (div_le_iff₀ h).mpr (mul_le_mul hd (sub_le_self _ ht.1) hh (by norm_num))

private theorem shift_range (b : Bool) (d : Arm) (ht : t ∈ Icc (0 : ℝ) (ticks n)) :
    shift n b d t ∈ Icc 1 11 := by
  obtain ⟨hl, hu⟩ := shift_bounds b d ht
  cases b <;> simp at hl hu <;> constructor <;> linarith

theorem position_mem (hη : 0 < η) (hu : 12 * η < 1) (b : Bool) (d : Arm)
    (ht : t ∈ Icc (0 : ℝ) (ticks n)) :
    position n η b d t ∈ Ioo (0 : ℝ) (lead n) := by
  obtain ⟨hl, hr⟩ := shift_range b d ht
  obtain ⟨ha, hb⟩ := level_mem d ht
  have hc : 0 < 1 - 12 * η := sub_pos.mpr hu
  refine ⟨add_pos_of_nonneg_of_pos (mul_nonneg hc.le ha)
    (mul_pos hη (zero_lt_one.trans_le hl)), ?_⟩
  have he := mul_le_mul_of_nonneg_left hb hc.le
  have hd := mul_le_mul_of_nonneg_left (lead_bound n) hη.le
  unfold position
  linarith [mul_le_mul_of_nonneg_left hr hη.le]

theorem position_near (hη : 0 < η) (b : Bool) (d : Arm)
    (ht : t ∈ Icc (0 : ℝ) (ticks n)) :
    |position n η b d t - level n d t| ≤ η * (12 * lead n + 11) := by
  obtain ⟨hl, hr⟩ := shift_range b d ht
  obtain ⟨ha, hb⟩ := level_mem d ht
  have hp := mul_nonneg hη.le ha
  have hu := mul_le_mul_of_nonneg_left hb hη.le
  have hk := mul_le_mul_of_nonneg_left hl hη.le
  have hv := mul_le_mul_of_nonneg_left hr hη.le
  unfold position
  exact abs_le.mpr ⟨by linarith, by linarith⟩

theorem position_lt (hη : 0 < η) (hl : 12 * η < 1) (d e : Arm)
    (ht : t ∈ Icc (0 : ℝ) (ticks n)) (hu : u ∈ Icc (0 : ℝ) (ticks n))
    (he : altitude n η false t = altitude n η true u) :
    position n η false d t < position n η true e u := by
  have h₁ : shift n false d t ≤ 1 + 4 := (shift_bounds false d ht).2
  have h₂ : 7 ≤ shift n true e u := (shift_bounds true e hu).1
  have h₃ : 0 ≤ 1 - 12 * η := (sub_pos.mpr hl).le
  have h₄ := mul_le_mul_of_nonneg_left h₁ hη.le
  have h₅ := mul_le_mul_of_nonneg_left h₂ hη.le
  unfold position
  rcases altitude_order hη d e hu he with h | h
  · linarith [mul_le_mul_of_nonneg_left h h₃]
  have hh := mul_le_of_le_one_left (level_mem d ht).1 (show 1 - 12 * η ≤ 1 by linarith)
  linarith [mul_nonneg h₃ (level_mem e hu).1]

theorem tracePoint_ne (hη : 0 < η) (hl : 12 * η < 1) (d e : Arm)
    (ht : t ∈ Icc (0 : ℝ) (ticks n)) (hu : u ∈ Icc (0 : ℝ) (ticks n)) :
    tracePoint n η false d t ≠ tracePoint n η true e u := by
  intro h
  obtain ⟨hx, hy⟩ := Prod.mk.inj h
  exact (position_lt hη hl d e ht hu hy).ne hx

end TopologyByExample.HoehnCopies
