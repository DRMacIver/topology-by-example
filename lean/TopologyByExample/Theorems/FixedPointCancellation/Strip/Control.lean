/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Replace
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Gauge
public import TopologyByExample.Theorems.FixedPointChart
import Mathlib.Tactic.Linarith

/-!
# Controlling both projected errors by one radius

Use inverse coordinates extended from a compact ball containing the
upper graph in its interior. Near the lower edge the first-coordinate
and transverse errors are bounded by the norm of a single continuous
error map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

open ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X]
  {e : Space n → X} {f g : X ≃ₜ X} {F : Set (Space n)}
  {ν : ℝ → ℝ} {r R s : ℝ} {K : Space n ≃ₜ Space n}

/-- Projected errors near the open horizontal edge are strictly less
than the common gauge whenever the input is off the line. -/
def Controls (f : X ≃ₜ X) (e : Space n → X) (ν : ℝ → ℝ) : Prop :=
  ∀ s ∈ Ioo (0 : ℝ) 1, ∀ᶠ p in 𝓝 ((s, 0, 0) : Space n), p.2 ≠ 0 →
    ∀ q, f (e p) = e q → max |q.1 - p.1| ‖q.2.2‖ < ν ‖p.2‖

private theorem top_in_ball (n : ℕ) (hs : s ∈ Icc (0 : ℝ) 1) :
    ((s, tent s, 0) : Space n) ∈ ball 0 2 := by
  rw [mem_ball_zero_iff, Prod.norm_def, Prod.norm_def, norm_zero, Real.norm_eq_abs,
    Real.norm_eq_abs, abs_of_nonneg hs.1, abs_of_nonneg (tent_nonneg hs)]
  exact max_lt (hs.2.trans_lt (by norm_num))
    (max_lt ((tent_le_one hs.2).trans_lt (by norm_num)) (by norm_num))

private theorem projection_le (q : Space n) (s : ℝ) :
    max |q.1 - s| ‖q.2.2‖ ≤ ‖q - (s, tent s, 0)‖ := by
  rw [Prod.norm_def, Prod.norm_def]
  simp only [Prod.fst_sub, Prod.snd_sub, sub_zero, Real.norm_eq_abs]
  exact max_le_max le_rfl (le_max_right _ _)

theorem Matched.control (h : Matched f e) (he : IsOpenEmbedding e) :
    ∃ ν, Gauge ν ∧ Controls f e ν := by
  obtain ⟨q, hq⟩ := inverse_on_compact he (isCompact_closedBall 0 2)
  let b (p : Space n) := q (f (e p)) - (p.1, tent p.1, 0)
  have hc : Continuous b := (q.continuous.comp (f.continuous.comp he.continuous)).sub
    (continuous_fst.prodMk ((tent_continuous.comp continuous_fst).prodMk continuous_const))
  have h₀ (u : I) : b (u, 0) = 0 := by
    change q (f (e (u, 0, 0))) - ((u : ℝ), tent u, 0) = 0
    rw [h _ u.property, hq _ (ball_subset_closedBall (top_in_ball n u.property)), sub_self]
  obtain ⟨ν, hν, hb⟩ := gauge_error hc h₀
  refine ⟨ν, hν, fun u hu ↦ ?_⟩
  have ho := (he.isOpenMap (ball 0 2) isOpen_ball).preimage (f.continuous.comp he.continuous)
  have hm : f (e (u, 0, 0)) ∈ e '' ball 0 2 := by
    rw [h _ (Ioo_subset_Icc_self hu)]
    exact mem_image_of_mem _ (top_in_ball _ (Ioo_subset_Icc_self hu))
  filter_upwards [ho.mem_nhds hm, (isOpen_Ioo.preimage continuous_fst).mem_nhds hu]
    with p hp hp'
  intro hw y hy
  have hp'' : p.1 ∈ Icc (0 : ℝ) 1 := Ioo_subset_Icc_self hp'
  have he' : e y ∈ e '' ball 0 2 := hy ▸ (show f (e p) ∈ e '' ball 0 2 from hp)
  have hq' := hq _ (ball_subset_closedBall (he.injective.mem_set_image.mp he'))
  have hd : ‖q (f (e p)) - (p.1, tent p.1, 0)‖ < ν ‖p.2‖ := hb ⟨p.1, hp''⟩ p.2 hw
  rw [hy, hq'] at hd
  exact (projection_le _ _).trans_lt hd

end TopologyByExample.FixedPointIndex.Cancellation
