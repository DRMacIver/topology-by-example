/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Tracks

/-!
# Opening a gap between two ordered tracks

At depth `η * t`, the horizontal displacement varies monotonically from
the left track position to the right one. We interpolate on the cone
between the two downward diagonals, where the tracks will be drawn.
At height zero continuity follows by squeezing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Accessible

/-- The plane with horizontal and vertical coordinates. -/
abbrev Plane := ℝ × ℝ

/-- A continuous injection of the plane fixing the upward ray pointwise. -/
structure Chart where
  /-- The plane map. -/
  fn : Plane → Plane
  /-- Continuous across the entire plane. -/
  cont : Continuous fn
  /-- Distinct points remain distinct. -/
  inj : Injective fn
  /-- The ray stays in place. -/
  fix : ∀ y : ℝ, 0 ≤ y → fn (0, y) = (0, y)

/-- The unmodified plane. -/
def Chart.ident : Chart := ⟨id, continuous_id, injective_id, fun _ _ ↦ rfl⟩

/-- Refining a plane drawing in its own coordinates. -/
def Chart.comp (E F : Chart) : Chart :=
  ⟨E.fn ∘ F.fn, E.cont.comp F.cont, E.inj.comp F.inj, fun y hy ↦ by
    rw [comp_apply, F.fix y hy, E.fix y hy]⟩

/-- Matching time at the given height. -/
def levelTime (η y : ℝ) := max 0 (-y / η)

private theorem depth_zero {η y : ℝ} (hη : 0 < η) (hy : 0 ≤ y) : levelTime η y = 0 :=
  max_eq_left (div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hy) hη.le)

/-- Position in the interpolation interval, clipped at each end. -/
def proportion (z : Plane) := max 0 (min 1 ((z.1 - z.2) / (-2 * z.2)))

/-- Horizontal displacement for the two tracks. -/
def slide (L R : Track) (η : ℝ) (z : Plane) :=
  L.pos (levelTime η z.2) + proportion z * (R.pos (levelTime η z.2) - L.pos (levelTime η z.2))

theorem slide_zero {η : ℝ} (L R : Track) (hη : 0 < η) {z : Plane}
    (hy : 0 ≤ z.2) : slide L R η z = 0 := by
  simp [slide, depth_zero hη hy, L.pos_zero, R.pos_zero]

theorem slide_continuous {L R : Track} {η : ℝ} (ho : ∀ t, L.pos t ≤ R.pos t)
    (hη : 0 < η) : Continuous (slide L R η) := by
  have hd : Continuous fun z : Plane ↦ levelTime η z.2 := by unfold levelTime; fun_prop
  have hl := L.pos_cont.comp hd
  have hr := R.pos_cont.comp hd
  refine continuous_iff_continuousAt.mpr fun z ↦ ?_
  by_cases h : z.2 = 0
  · have hL := hl.tendsto z
    have hR := hr.tendsto z
    simp only [comp_apply, h, depth_zero hη le_rfl, L.pos_zero, R.pos_zero] at hL hR
    unfold ContinuousAt
    rw [slide_zero _ _ hη h.ge]
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le hL hR (fun w ↦ ?_) (fun w ↦ ?_)
    · exact le_add_of_nonneg_right
        (mul_nonneg (le_max_left _ _) (sub_nonneg.mpr (ho _)))
    have hp : proportion w ≤ 1 := max_le zero_le_one (min_le_left _ _)
    change _ + _ ≤ R.pos _
    exact add_le_of_le_sub_left (by
      simpa using mul_le_mul_of_nonneg_right hp (sub_nonneg.mpr (ho (levelTime η w.2))))
  have ht : ContinuousAt proportion z := by
    unfold proportion
    exact continuousAt_const.max (continuousAt_const.min
      ((continuous_fst.continuousAt.sub continuous_snd.continuousAt).div
        (continuousAt_const.mul continuous_snd.continuousAt) (mul_ne_zero (by norm_num) h)))
  exact hl.continuousAt.add (ht.mul (hr.continuousAt.sub hl.continuousAt))

theorem slide_mono {L R : Track} {η : ℝ} (ho : ∀ t, L.pos t ≤ R.pos t)
    (hη : 0 < η) (y : ℝ) : Monotone fun x : ℝ ↦ slide L R η (x, y) := by
  intro x x' hx
  by_cases hy : 0 ≤ y
  · simp only [slide_zero L R hη (z := (x,y)) hy, slide_zero L R hη (z := (x',y)) hy,
      le_refl]
  have h : 0 < -2 * y := mul_pos_of_neg_of_neg (by norm_num) (not_le.mp hy)
  exact add_le_add le_rfl (mul_le_mul_of_nonneg_right
    (max_le_max le_rfl (min_le_min le_rfl (div_le_div_of_nonneg_right
      (sub_le_sub hx le_rfl) h.le))) (sub_nonneg.mpr (ho _)))

/-- Open the gap by a level-preserving horizontal shift. -/
def openGap (L R : Track) (η : ℝ) (ho : ∀ t, L.pos t ≤ R.pos t) (hη : 0 < η) :
    Chart where
  fn z := (z.1 + slide L R η z, z.2)
  cont := (continuous_fst.add (slide_continuous ho hη)).prodMk continuous_snd
  inj := by
    rintro ⟨x, y⟩ ⟨x', y'⟩ he
    obtain ⟨he, rfl⟩ := Prod.mk.inj he
    have hf : StrictMono fun s : ℝ ↦ s + slide L R η (s, y) := by
      intro s t h
      exact add_lt_add_of_lt_of_le h (slide_mono ho hη y h.le)
    exact Prod.ext (hf.injective he) rfl
  fix y hy := by simp [slide_zero L R hη (z := (0,y)) hy]

theorem openGap_left {L R : Track} {η t : ℝ} (ho : ∀ u, L.pos u ≤ R.pos u)
    (hη : 0 < η) (ht : 0 ≤ t) :
    (openGap L R η ho hη).fn (-(η * t), -(η * t)) = (L.pos t - η * t, -(η * t)) := by
  have hd : levelTime η (-(η * t)) = t := by
    simp [levelTime, mul_div_cancel_left₀ _ hη.ne', max_eq_right ht]
  simp [openGap, slide, hd, proportion, sub_eq_add_neg, add_comm]

theorem openGap_right {L R : Track} {η t : ℝ} (ho : ∀ u, L.pos u ≤ R.pos u)
    (hη : 0 < η) (ht : 0 ≤ t) :
    (openGap L R η ho hη).fn (η * t, -(η * t)) = (R.pos t + η * t, -(η * t)) := by
  rcases ht.eq_or_lt with rfl | h
  · simp [R.pos_zero, (openGap L R η ho hη).fix 0 le_rfl]
  have hd : levelTime η (-(η * t)) = t := by
    simp [levelTime, mul_div_cancel_left₀ _ hη.ne', max_eq_right h.le]
  have hp : proportion (η * t, -(η * t)) = 1 := by
    have hn : -2 * -(η * t) ≠ 0 := mul_ne_zero (by norm_num) (neg_ne_zero.mpr (mul_pos hη h).ne')
    unfold proportion
    change max 0 (min 1 ((η * t - -(η * t)) / (-2 * -(η * t)))) = 1
    rw [show η * t - -(η * t) = -2 * -(η * t) by ring, div_self hn]
    norm_num
  simp only [openGap, slide, hd, hp, one_mul]
  congr 1
  ring

end TopologyByExample.Accessible
