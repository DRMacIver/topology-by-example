/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Adjust
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Extending the intermediate drawings to the plane

In synchronized coordinates the depth is affine in the arm number.
The arm number on a straight ray is two plus the ratio of horizontal
and vertical coordinates. The coefficient of this ratio vanishes
near the hub, so the apparent singularity can be removed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn

/-- The horizontal coordinate of the ambient map at a fixed vertical level. -/
def displacement (n : ℕ) (η : ℝ) (b : Bool) (v x : ℝ) :=
  let t := (ticks n : ℝ) - v
  (1 - 12 * η) * (base n t + (x + 2 * v) * width n t / max 1 v) +
    η * ((if b then 7 else 1) + (x + 2 * v) / ticks n)

/-- The intermediate embedding, extended to an injection of the plane. -/
def warp (n : ℕ) (η : ℝ) (b : Bool) (z : Plane) : Plane :=
  (displacement n η b z.2 z.1, altitude n η b ((ticks n : ℝ) - z.2))

variable {η t : ℝ} {n : ℕ}

theorem warp_cont (n : ℕ) (η : ℝ) (b : Bool) : Continuous (warp n η b) := by
  have hs : Continuous fun z : Plane ↦ (ticks n : ℝ) - z.2 := continuous_const.sub continuous_snd
  refine Continuous.prodMk ?_ ((altitude_cont n η b).comp hs)
  have hw := (width_cont n).comp hs
  have hb := (base_cont n).comp hs
  have hx : Continuous fun z : Plane ↦ z.1 + 2 * z.2 := by fun_prop
  exact (continuous_const.mul (hb.add ((hx.mul hw).div (continuous_const.max continuous_snd)
    (fun _ ↦ (lt_of_lt_of_le zero_lt_one (le_max_left _ _)).ne')))).add
      (continuous_const.mul (continuous_const.add (hx.div_const _)))

theorem displacement_strict (n : ℕ) (hη : 0 < η) (hl : 12 * η < 1) (b : Bool) (v : ℝ) :
    StrictMono (displacement n η b v) := by
  intro x y h
  have ht : 0 < (ticks n : ℝ) := by linarith [ticks_bound n]
  have hx : x + 2 * v < y + 2 * v := by linarith
  exact add_lt_add_of_le_of_lt
    (mul_le_mul_of_nonneg_left (add_le_add le_rfl (div_le_div_of_nonneg_right
      (mul_le_mul_of_nonneg_right hx.le (width_nonneg _ _)) (le_max_of_le_left zero_le_one)))
        (sub_nonneg.mpr hl.le))
    (mul_lt_mul_of_pos_left (add_lt_add_right (div_lt_div_of_pos_right hx ht) _) hη)

theorem warp_inj (n : ℕ) (hη : 0 < η) (hl : 12 * η < 1) (b : Bool) :
    Injective (warp n η b) := by
  rintro ⟨x, v⟩ ⟨y, u⟩ h
  obtain ⟨hh, hv⟩ := Prod.mk.inj h
  have he : v = u := sub_right_inj.mp ((altitude_strict n hη b).injective hv)
  subst u
  exact Prod.ext ((displacement_strict n hη hl b v).injective hh) rfl

private theorem ratio (d : Arm) (n : ℕ) (t : ℝ) :
    (d.val : ℝ) * ((ticks n : ℝ) - t) * width n t / max 1 ((ticks n : ℝ) - t) =
      d.val * width n t := by
  rcases le_total 1 ((ticks n : ℝ) - t) with h | h
  · rw [max_eq_right h, mul_right_comm, mul_div_cancel_right₀ _
      (show (ticks n : ℝ) - t ≠ 0 by linarith)]
  rw [ticks_eq] at h
  rw [width_after (by linarith : entry (blocks n) ≤ t)]
  simp

theorem warp_ray (n : ℕ) (η : ℝ) (b : Bool) (d : Arm) (t : ℝ) :
    warp n η b (ray d ((ticks n : ℝ) - t)) = tracePoint n η b d t := by
  have he : ((ticks n : ℝ) - t) * slope d + 2 * ((ticks n : ℝ) - t) =
      d.val * ((ticks n : ℝ) - t) := by unfold slope; ring
  simp only [warp, displacement, ray, sub_sub_cancel, he, ratio, tracePoint, position, level, shift]

end TopologyByExample.HoehnCopies
