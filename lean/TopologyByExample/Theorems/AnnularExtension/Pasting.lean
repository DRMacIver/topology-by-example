/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Separation
import Mathlib.Tactic.Linarith

/-!
# Pasting the annular maps on a punctured ball

The formula using a fixed number of iterates remains valid on a slightly
larger open shell. Thus the pasted function maps the neighbourhood filter
at each nonzero point of the domain onto that at the image point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Filter

namespace TopologyByExample.FixedPointIndex.CollarFill

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {h : OpenPartialHomeomorph E E} {k : E ≃ₜ E} {x : E}

open Classical in
/-- Dilate to the first point of the collar on a discrete orbit, apply the
original chart and then contract the same number of times. -/
def fill (h : OpenPartialHomeomorph E E) (k : E ≃ₜ E) (x : E) : E :=
  if x = 0 then 0 else k^[depth x] (h (dilate^[depth x] x))

theorem fill_zero (h : OpenPartialHomeomorph E E) (k : E ≃ₜ E) : fill h k 0 = 0 :=
  ite_eq_left rfl

theorem fill_apply (h : OpenPartialHomeomorph E E) (k : E ≃ₜ E) (hx : x ≠ 0) :
    fill h k x = k^[depth x] (h (dilate^[depth x] x)) := ite_eq_right hx

theorem fill_collar (h : OpenPartialHomeomorph E E) (k : E ≃ₜ E) (hx : 6 ≤ ‖x‖) :
    fill h k x = h x := by
  have hn : x ≠ 0 := norm_pos_iff.mp (by linarith)
  rw [fill_apply h k hn, depth_zero hx, iterate_zero_apply, iterate_zero_apply]

/-- A fixed formula for the extension on an enlarged fundamental shell. -/
theorem Shrink.fill_eq (hk : Shrink h k) (hh : Small h) {n : ℕ}
    (hl : 59 / 10 < ‖dilate^[n] x‖) (hu : ‖dilate^[n] x‖ < 9 ∨ n = 0) :
    fill h k x = k^[n] (h (dilate^[n] x)) := by
  have hn : x ≠ 0 := by
    intro he
    rw [norm_dilate_iterate, he, norm_zero, mul_zero] at hl
    norm_num at hl
  rw [fill_apply _ _ hn]
  rcases lt_or_ge ‖dilate^[n] x‖ 6 with ha | ha
  · have hd : depth x = n + 1 := by
      apply depth_eq <;> rw [iterate_succ_apply', norm_dilate] <;> linarith
    rw [hd, iterate_succ_apply, iterate_succ_apply' dilate, hk.overlap hh hl ha]
  · have hd : depth x = n := by
      rcases hu with hu | rfl
      · exact depth_eq ha hu
      · exact depth_zero ha
    rw [hd]

private theorem map_nhds_iterate {X : Type*} [TopologicalSpace X]
    (g : X ≃ₜ X) (n : ℕ) (x : X) :
    map g^[n] (𝓝 x) = 𝓝 (g^[n] x) := by
  induction n with
  | zero => simp
  | succ n ih => rw [iterate_succ', ← map_map, ih, g.map_nhds_eq, comp_apply]

/-- The extension is locally continuous and open throughout the punctured ball. -/
theorem Shrink.map_nhds (hk : Shrink h k) (hh : Small h) (hx : x ≠ 0) (hx' : ‖x‖ < 10) :
    map (fill h k) (𝓝 x) = 𝓝 (fill h k x) := by
  have hc : Continuous fun y : E ↦ ‖dilate^[depth x] y‖ := (dilate.continuous.iterate _).norm
  have hl := depth_lower hx
  have he : fill h k =ᶠ[𝓝 x] k^[depth x] ∘ h ∘ dilate^[depth x] := by
    have hm : ∀ᶠ y in 𝓝 x, ‖dilate^[depth x] y‖ < 9 ∨ depth x = 0 := by
      rcases (depth x).eq_zero_or_pos with hd | hd
      · exact Eventually.of_forall fun _ ↦ Or.inr hd
      · filter_upwards [(isOpen_lt hc continuous_const).mem_nhds (depth_upper hd)] with y hy
        exact Or.inl hy
    have hl' : 59 / 10 < ‖dilate^[depth x] x‖ := by linarith
    filter_upwards [(isOpen_lt continuous_const hc).mem_nhds hl', hm] with y hy hy'
    exact hk.fill_eq hh hy hy'
  have hs : dilate^[depth x] x ∈ h.source := hh.mem (by linarith) (depth_lt hx')
  rw [map_congr he, ← map_map, ← map_map, map_nhds_iterate, h.map_nhds_eq hs,
    map_nhds_iterate, fill_apply _ _ hx]

end TopologyByExample.FixedPointIndex.CollarFill
