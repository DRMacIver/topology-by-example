/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.WindingOrder
import Mathlib.Tactic.Linarith

/-!
# Wrapping an entire strip injectively

A small positive radial displacement increasing with depth and height
separates all positions with equal direction. The wrapped strip
remains arbitrarily close to the prescribed passages along the fan.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn

/-- The closed strip of depth and height parameters. -/
def strip (n : ℕ) : Set Plane :=
  Icc (0 : ℝ) (lead n) ×ˢ Icc (-3 : ℝ) ((ticks n : ℝ) + 2)

/-- A strictly positive displacement, smaller than the spacing of turns. -/
def offset (n : ℕ) (q y : ℝ) := 1 + q + (y + 3) / ((ticks n : ℝ) + 6)

/-- Radius after separating the successive turns. -/
def height (n : ℕ) (δ q y : ℝ) := profile q (rise n y) + δ * offset n q y

/-- The winding map on the strip. -/
def wind (n : ℕ) (δ : ℝ) (w : Plane) :=
  polar (heading n δ w.1 w.2) (height n δ w.1 w.2)

variable {n : ℕ} {q r y z δ : ℝ}

theorem strip_compact (n : ℕ) : IsCompact (strip n) := isCompact_Icc.prod isCompact_Icc

theorem offset_bounds (h : (q, y) ∈ strip n) : 1 + q ≤ offset n q y ∧ offset n q y ≤ q + 2 := by
  have hl : -3 ≤ y := h.2.1
  have hu : y ≤ (ticks n : ℝ) + 2 := h.2.2
  have hd : 0 < (ticks n : ℝ) + 6 := by positivity
  constructor
  · exact le_add_of_nonneg_right (div_nonneg (by linarith) hd.le)
  have h' : (y + 3) / ((ticks n : ℝ) + 6) ≤ 1 := (div_le_one hd).mpr (by linarith)
  unfold offset
  linarith

theorem height_pos (hδ : 0 < δ) (h : (q, y) ∈ strip n) : 0 < height n δ q y :=
  add_pos_of_nonneg_of_pos (profile_nonneg _ (rise_nonneg n _))
    (mul_pos hδ ((add_pos_of_pos_of_nonneg zero_lt_one h.1.1).trans_le (offset_bounds h).1))

theorem height_strict (hδ : 0 < δ) (n : ℕ) (q : ℝ) : StrictMono (height n δ q) := by
  intro y z h
  exact add_lt_add_of_le_of_lt (profile_mono q (rise_mono n h.le))
    (mul_lt_mul_of_pos_left (add_lt_add_right (div_lt_div_of_pos_right
      (add_lt_add_left h _) (by positivity)) _) hδ)

theorem wind_cont (n : ℕ) (hδ : 0 < δ) (hl : δ ≤ 1) : Continuous (wind n δ) := by
  apply polar_cont.comp ((heading_cont n hδ hl).prodMk _)
  exact (profile_cont.comp (continuous_fst.prodMk ((rise_cont n).comp continuous_snd))).add
    (continuous_const.mul (by unfold offset; fun_prop))

private theorem deeper (hδ : 0 < δ) (hl : δ ≤ 1)
    (hq : (q, y) ∈ strip n) (hr : (r, z) ∈ strip n) (h : q < r)
    (he : direction (heading n δ q y) = direction (heading n δ r z)) :
    height n δ q y < height n δ r z := by
  obtain ⟨hh, hp⟩ := winding_order hδ hl hq.1.1 h hr.1.2 he
  refine add_lt_add_of_le_of_lt hp (mul_lt_mul_of_pos_left ?_ hδ)
  rcases hh with h' | h'
  · linarith [(offset_bounds hq).2, (offset_bounds hr).1]
  exact add_lt_add (add_lt_add_right h _) (div_lt_div_of_pos_right (add_lt_add_left h' _)
    (by positivity))

/-- The strip is embedded for every positive spacing at most one. -/
theorem wind_inj (n : ℕ) (hδ : 0 < δ) (hl : δ ≤ 1) : InjOn (wind n δ) (strip n) := by
  rintro ⟨q, y⟩ hq ⟨r, z⟩ hr he
  obtain ⟨hh, k, hk⟩ := polar_inj (height_pos hδ hq) (height_pos hδ hr) he
  have hu : direction (heading n δ q y) = direction (heading n δ r z) := by
    rw [hk, direction_period]
  rcases lt_trichotomy q r with h | rfl | h
  · exact False.elim ((deeper hδ hl hq hr h hu).ne hh)
  · exact Prod.ext rfl ((height_strict hδ n q).injective hh)
  exact False.elim ((deeper hδ hl hr hq h hu.symm).ne hh.symm)

end TopologyByExample.HoehnCopies
