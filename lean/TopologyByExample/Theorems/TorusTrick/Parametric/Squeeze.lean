/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSupportedSpace
import TopologyByExample.Theorems.BrownMonotoneEngulfing
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
# A radial isotopy preserving a central neighbourhood

A moving cutoff in the scalar radius function starts the squeeze at
the origin and moves outwards. The isotopy never increases any radius,
fixes a prescribed inner ball, and takes the closed half ball into an
arbitrarily small ball at the end.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.TorusTrick

open BrownMonotone

private def squeeze (a : ℝ) (t : I) (s : ℝ) : ℝ :=
  min s (max (a + a * s) (2 * s - t))

variable {a : ℝ}

private theorem squeeze_low (ha : 0 < a) (ha' : a ≤ 1) (t : I) {s : ℝ} (hs : s ≤ a) :
    squeeze a t s = s := by
  apply min_eq_left
  apply le_max_of_le_left
  rcases le_total s 0 with h | h
  · linarith [mul_le_mul_of_nonpos_right ha' h]
  exact hs.trans (le_add_of_nonneg_right (mul_nonneg ha.le h))

private theorem squeeze_high (a : ℝ) (t : I) {s : ℝ} (hs : t.val ≤ s) :
    squeeze a t s = s :=
  min_eq_left (le_max_of_le_right (by linarith))

private def squeezeIso (ha : 0 < a) (ha' : a ≤ 1) (t : I) : ℝ ≃o ℝ :=
  StrictMono.orderIsoOfSurjective (squeeze a t)
    (fun _ _ h ↦ min_lt_min h
      (max_lt_max (add_lt_add_right (mul_lt_mul_of_pos_left h ha) a) (by linarith))) (by
        intro y
        have hm : y ∈ Icc (squeeze a t (min y a)) (squeeze a t (max y t.val)) := by
          rw [squeeze_low ha ha' t (min_le_right _ _), squeeze_high _ _ (le_max_right _ _)]
          exact ⟨min_le_left _ _, le_max_left _ _⟩
        have hc : Continuous (squeeze a t) := by unfold squeeze; fun_prop
        obtain ⟨x, -, he⟩ := intermediate_value_Icc
          ((min_le_left y a).trans (le_max_left _ t.val)) hc.continuousOn hm
        exact ⟨x, he⟩)

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [ProperSpace V]

/-- Squeeze the closed half ball into any neighbourhood of the origin.
A smaller neighbourhood stays fixed at all times. -/
theorem radial_squeeze {U : Set V} (hU : U ∈ 𝓝 0) :
    ∃ A ∈ Isotopy.supportedIn (ball (0 : V) 1),
      (∀ᶠ x in 𝓝 0, ∀ t, A.map t x = x) ∧
      (∀ t x, ‖A.map t x‖ ≤ ‖x‖) ∧ ∀ x, ‖x‖ ≤ 1 / 2 → A.map 1 x ∈ U := by
  obtain ⟨η, hη, h⟩ := Metric.mem_nhds_iff.mp hU
  let a := min (η / 2) 1
  have ha : 0 < a := lt_min (half_pos hη) one_pos
  have ha' : a ≤ 1 := min_le_right _ _
  have hz (t : I) : squeezeIso ha ha' t 0 = 0 := squeeze_low ha ha' t ha.le
  let F (t : I) : V ≃ₜ V := radialHomeomorph _ (hz t)
  have hn (t : I) (x : V) : ‖F t x‖ = squeeze a t ‖x‖ := norm_radialMap _ (hz t) x
  have hl (t : I) (x : V) (hx : ‖x‖ ≤ a) : F t x = x :=
    radialHomeomorph_eq_self _ (hz t) (squeeze_low ha ha' t hx)
  have hh (t : I) (x : V) (hx : t.val ≤ ‖x‖) : F t x = x :=
    radialHomeomorph_eq_self _ (hz t) (squeeze_high a t hx)
  have hd (t : I) (x : V) : ‖F t x‖ ≤ ‖x‖ := (hn t x).trans_le (min_le_left _ _)
  have hb (t : I) (x : V) : dist (F t x) x ≤ 2 := by
    rcases le_total t.val ‖x‖ with hx | hx
    · rw [hh t x hx, dist_self]; norm_num
    exact (dist_le_norm_add_norm _ _).trans (by linarith [hd t x, t.property.2])
  have hc : Continuous fun p : I × V ↦ F p.1 p.2 := by
    apply continuous_iff_continuousAt.mpr
    intro p
    by_cases hp : p.2 = 0
    · refine continuousAt_snd.congr ?_
      have hm : ‖p.2‖ < a := by rwa [hp, norm_zero]
      filter_upwards [(isOpen_lt continuous_snd.norm continuous_const).mem_nhds hm] with q hq
      exact (hl _ _ (le_of_lt hq)).symm
    have hρ : Continuous fun q : I × V ↦ squeeze a q.1 ‖q.2‖ := by
      unfold squeeze
      fun_prop
    exact (hρ.continuousAt.div continuous_snd.norm.continuousAt
      (norm_ne_zero_iff.mpr hp)).smul continuousAt_snd
  obtain ⟨A, hA⟩ := Isotopy.exists_of_bounded (fun t ↦ F t) hc
    (fun x ↦ hh 0 x (norm_nonneg _)) (fun t ↦ (F t).bijective) hb
  refine ⟨A, ?_, ?_, fun t x ↦ by rw [hA]; exact hd t x, ?_⟩
  · intro t x hx
    rw [hA]
    exact hh t x (t.property.2.trans (not_lt.mp fun h ↦ hx (mem_ball_zero_iff.mpr h)))
  · filter_upwards [ball_mem_nhds (0 : V) ha] with x hx
    exact fun t ↦ (hA t x).trans (hl t x (mem_ball_zero_iff.mp hx).le)
  intro x hx
  apply h
  rw [hA, mem_ball_zero_iff, hn, squeeze]
  refine lt_of_le_of_lt (min_le_right _ _) (max_lt ?_ ?_)
  · linarith [mul_le_mul_of_nonneg_left hx ha.le, show a ≤ η / 2 from min_le_left _ _]
  · change 2 * ‖x‖ - 1 < η
    linarith

end TopologyByExample.FixedPointIndex.TorusTrick
