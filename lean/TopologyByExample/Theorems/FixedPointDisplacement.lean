/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointChart
public import TopologyByExample.Theorems.FixedPointRadial

/-!
# Normalizing a boundary displacement

A map moving the boundary of the unit ball has a direction map on the
unit sphere. With the same boundary values one can arrange that the
origin is the sole fixed point and that the map doubles radii nearby.
If the direction map extends over the ball, one can instead remove all
fixed points in the ball.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Filter NormedSpace

namespace TopologyByExample.FixedPointIndex

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E]
  [ProperSpace E]

private theorem radial_ne {t w : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1) (hw : 0 < w)
    (φ : C(sphere (0 : E) 1, sphere (0 : E) 1)) {x : E} (hx : x ≠ 0) :
    (1 - t) • x + (t + (1 - t) * w / 2) • expand φ x ≠ x := by
  intro h
  have hs : (1 - t) • x + t • x = x := by rw [← add_smul, sub_add_cancel, one_smul]
  have hn := congrArg norm (add_left_cancel (h.trans hs.symm))
  have hp := mul_nonneg (sub_nonneg.mpr ht') hw.le
  have hc : 0 ≤ t + (1 - t) * w / 2 := by linarith
  rw [norm_smul, norm_smul, Real.norm_of_nonneg hc, Real.norm_of_nonneg ht,
    norm_expand, ← mul_assoc] at hn
  have he := mul_right_cancel₀ (norm_ne_zero_iff.mpr hx) hn
  rcases ht.eq_or_lt with rfl | ht
  · linarith
  linarith

/-- Replace a map by one whose only possible fixed point is the origin and
whose germ there is the expanding map of the displacement directions. -/
theorem radial_replacement (F : C(E, E)) (w : C(E, ℝ)) (hw : ∀ x, 0 < w x)
    (φ : C(sphere (0 : E) 1, sphere (0 : E) 1))
    (hb : ∀ u : sphere (0 : E) 1, w u • (φ u).val = F u - u.val) :
    ∃ G : C(E, E), (∀ x, ‖x‖ = 1 → G x = F x) ∧ (∀ x, G x = x → x = 0) ∧
      ∀ᶠ x in 𝓝 (0 : E), G x = expand φ x := by
  let G : C(E, E) := ⟨fun x ↦ (1 - cutoff x) • x +
    (cutoff x + (1 - cutoff x) * w x / 2) • expand φ x, by fun_prop⟩
  refine ⟨G, ?_, ?_, ?_⟩
  · intro x hx
    let u : sphere (0 : E) 1 := ⟨x, mem_sphere_zero_iff_norm.mpr hx⟩
    change (1 - cutoff x) • x + (cutoff x + (1 - cutoff x) * w x / 2) • expand φ u = _
    rw [cutoff_unit hx, sub_zero, one_smul, one_mul, zero_add, expand_unit, smul_smul,
      div_mul_cancel₀ _ two_ne_zero]
    change x + w u • (φ u).val = _
    rw [hb, add_sub_cancel]
  · intro x h
    exact by_contra fun hx ↦ radial_ne (cutoff_mem x).1 (cutoff_mem x).2 (hw x) φ hx h
  · filter_upwards [closedBall_mem_nhds (0 : E) (by norm_num : (0 : ℝ) < 1/2)] with x hx
    change (1 - cutoff x) • x + (cutoff x + (1 - cutoff x) * w x / 2) • expand φ x = _
    rw [cutoff_small (mem_closedBall_zero_iff.mp hx), sub_self, zero_smul, zero_mul, zero_div,
      add_zero, one_smul, zero_add]

omit [ProperSpace E] in
/-- Separate the boundary displacement into a direction and a length.
The length can be taken strictly positive on the entire ambient space. -/
theorem displacement (F : C(E, E)) (hF : ∀ x, ‖x‖ = 1 → F x ≠ x) :
    ∃ (w : C(E, ℝ)) (φ : C(sphere (0 : E) 1, sphere (0 : E) 1)),
      (∀ x, 0 < w x) ∧ ∀ u : sphere (0 : E) 1, w u • (φ u).val = F u - u.val := by
  let w : C(E, ℝ) := ⟨fun x ↦ ‖F x - x‖ + |‖x‖ - 1|, by fun_prop⟩
  have hn (u : sphere (0 : E) 1) : F u - u.val ≠ 0 :=
    sub_ne_zero.mpr (hF _ (mem_sphere_zero_iff_norm.mp u.property))
  let D : C(sphere (0 : E) 1, E) := ⟨fun u ↦ F u - u.val, by fun_prop⟩
  let φ : C(sphere (0 : E) 1, sphere (0 : E) 1) :=
    ⟨fun u ↦ direction (D u), continuous_iff_continuousAt.mpr fun u ↦
      (continuousAt_direction (show D u ≠ 0 from hn u)).comp D.continuous.continuousAt⟩
  refine ⟨w, φ, ?_, ?_⟩
  · intro x
    by_cases h : ‖x‖ = 1
    · exact add_pos_of_pos_of_nonneg (norm_pos_iff.mpr (sub_ne_zero.mpr (hF x h)))
        (abs_nonneg _)
    exact add_pos_of_nonneg_of_pos (norm_nonneg _) (abs_pos.mpr (sub_ne_zero.mpr h))
  · intro u
    change (‖F u - u.val‖ + |‖u.val‖ - 1|) • (direction (F u - u.val)).val = _
    rw [mem_sphere_zero_iff_norm.mp u.property, sub_self, abs_zero, add_zero,
      direction_val (hn u), norm_smul_normalize]

omit [ProperSpace E] [Nontrivial E] [NormedSpace ℝ E] in
/-- Extend the coordinates of a sphere-valued map, keeping norm one on
the closed ball on which the map was defined. -/
theorem extend_coordinates [TietzeExtension.{0, 0} E]
    (P : C(closedBall (0 : E) 1, sphere (0 : E) 1)) :
    ∃ p : C(E, E), ∀ x : closedBall (0 : E) 1, p x = (P x).val := by
  let g : C(closedBall (0 : E) 1, E) := ⟨fun x ↦ (P x).val, continuous_subtypeVal.comp P.continuous⟩
  obtain ⟨p, hp⟩ := ContinuousMap.exists_extension'
    isClosed_closedBall.isClosedEmbedding_subtypeVal g
  exact ⟨p, congrFun hp⟩

end TopologyByExample.FixedPointIndex
