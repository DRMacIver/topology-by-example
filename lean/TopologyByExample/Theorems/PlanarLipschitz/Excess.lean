/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Additive
public import TopologyByExample.Theorems.PlanarLipschitz.Divergence
import Mathlib.MeasureTheory.Constructions.BorelSpace.Metric
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Excess expansion forced by a fixed-point-free map

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal

variable {K : Set ℂ} {f : ℂ → ℂ}

/-- The outside area of the collar of a compact plane set tends to zero. -/
theorem area_tends_to_zero (hk : IsCompact K) :
    Tendsto (fun r : ℝ ↦ volume.real (thickening r K \ K)) (𝓝[>] 0) (𝓝 0) := by
  have h : Tendsto (fun r : ℝ ↦ volume.real (thickening r K)) (𝓝[>] 0) (𝓝 (volume.real K)) :=
    (ENNReal.tendsto_toReal hk.measure_lt_top.ne).comp
      (tendsto_measure_thickening_of_isClosed
        ⟨1, zero_lt_one, hk.isBounded.thickening.measure_lt_top.ne⟩ hk.isClosed)
  have h' := h.sub_const (volume.real K)
  rw [sub_self] at h'
  refine h'.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with r hr
  exact (measureReal_sdiff (self_subset_thickening hr K) hk.isClosed.measurableSet
    hk.isBounded.thickening.measure_lt_top.ne).symm

private theorem small_collar (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (hn : ∀ x ∈ K, f x ≠ x) {a c : ℝ} (ha : 0 < a) (hp : 0 < c) :
    ∃ ε > 0, ∀ r ∈ Ioc 0 ε, c * r ≤ volume.real (thickening r K \ K) ∧
      128 * volume.real (thickening r K \ K) ≤ a * c := by
  have h₁ := (area_diverges hk hc ho hf hm hn).eventually (eventually_ge_atTop c)
  have h₂ := (area_tends_to_zero hk).eventually
    (eventually_lt_nhds (show 0 < a * c / 128 by linarith [mul_pos ha hp]))
  obtain ⟨ε, he, h⟩ := mem_nhdsGT_iff_exists_Ioc_subset.mp (h₁.and h₂)
  refine ⟨ε, he, fun r hr ↦ ?_⟩
  obtain ⟨h₃, h₄⟩ := h hr
  exact ⟨(le_div_iff₀ hr.1).mp h₃, by linarith⟩

/-- At every sufficiently small scale, the area of the exterior collar
times some excess image distance exceeds a fixed positive multiple of
the square of the scale. No regularity beyond continuity is assumed. -/
theorem excess_product (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (hn : ∀ x ∈ K, f x ≠ x) :
    ∃ c > 0, ∃ ε > 0, ∀ r > 0, r ≤ ε →
      ∃ x ∈ K, ∃ y ∈ K, dist x y < r ∧
        c * r ^ 2 < volume.real (thickening r K \ K) * (dist (f x) (f y) - dist x y) := by
  obtain ⟨C⟩ := carrier hk hc ho
  obtain ⟨D⟩ := displacement C hf hm hn
  let c := Real.pi * D.a / 8
  have hp : 0 < c := div_pos (mul_pos Real.pi_pos D.pos) (by norm_num)
  obtain ⟨ε, he, h⟩ := small_collar hk hc ho hf hm hn D.pos hp
  refine ⟨c / 128, div_pos hp (by norm_num), min ε D.R, lt_min he D.radius_pos, ?_⟩
  intro r hr hr'
  let δ := r / 8
  have hδ : 0 < δ := div_pos hr (by norm_num)
  have heq : 8 * δ = r := by unfold δ; linarith
  have hsub : 3 * δ ≤ r := by linarith
  obtain ⟨ha, hb⟩ := h (3 * δ) ⟨by linarith, hsub.trans (hr'.trans (min_le_left _ _))⟩
  have hlow : c * δ ≤ volume.real (collar K δ) :=
    (mul_le_mul_of_nonneg_left (by linarith) hp.le).trans ha
  have hA : volume.real (shell K δ) ≤ volume.real (collar K δ) :=
    measureReal_mono (shell_subset hδ)
      (measure_ne_top_of_subset sdiff_subset D.compact.isBounded.thickening.measure_lt_top.ne)
  obtain ⟨x, hx, y, hy, hd, ht⟩ := D.product_gap hδ
    (by linarith [hr'.trans (min_le_right _ _)]) (c := c) rfl hA hlow hb
  refine ⟨x, hx, y, hy, hd.trans_eq heq, ?_⟩
  have ha' : volume.real (collar K δ) ≤ volume.real (thickening r K \ K) :=
    measureReal_mono (fun z hz ↦ ⟨thickening_mono hsub K hz.1, hz.2⟩)
      (measure_ne_top_of_subset sdiff_subset hk.isBounded.thickening.measure_lt_top.ne)
  have hpos : 0 ≤ dist (f x) (f y) - dist x y := by
    by_contra! hneg
    exact ht.not_ge ((mul_nonpos_of_nonneg_of_nonpos
      (mul_nonneg (by norm_num) measureReal_nonneg) hneg.le).trans
        (mul_nonneg hp.le (sq_nonneg δ)))
  refine lt_of_lt_of_le ?_ (mul_le_mul_of_nonneg_right ha' hpos)
  rw [← heq]
  linarith

end TopologyByExample.PlanarLipschitz
