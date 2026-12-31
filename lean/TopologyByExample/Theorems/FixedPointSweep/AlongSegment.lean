/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Affine.AddTorsor
public import Mathlib.Topology.Order.Compact
import Mathlib.Tactic.Linarith

/-!
# A uniform one-point Lipschitz bound along segments

A bound from each point to all sufficiently near points with a
single constant propagates along every segment, even if the
neighbourhoods have no common radius.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

open scoped NNReal

variable {X Y : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [MetricSpace Y]

theorem lipschitz_along_segment {f : X → Y} (hf : Continuous f) (K : ℝ≥0)
    (hb : ∀ x, ∀ᶠ y in 𝓝 x, dist (f x) (f y) ≤ K * dist x y) : LipschitzWith K f := by
  refine LipschitzWith.of_dist_le_mul fun x y ↦ ?_
  let γ : ℝ → X := AffineMap.lineMap x y
  have hc : Continuous γ := by
    change Continuous fun t : ℝ ↦ AffineMap.lineMap x y t
    simp only [AffineMap.lineMap_apply_module]
    fun_prop
  let S := Icc (0 : ℝ) 1 ∩ {s | dist (f x) (f (γ s)) ≤ K * s * dist x y}
  have hs : IsCompact S := isCompact_Icc.inter_right
    (isClosed_le (continuous_const.dist (hf.comp hc)) (by fun_prop))
  have hn : (0 : ℝ) ∈ S := ⟨left_mem_Icc.mpr zero_le_one, by simp [γ]⟩
  obtain ⟨s, ⟨⟨h₁, h₂⟩, h₃⟩, hmax⟩ := hs.exists_isGreatest ⟨_, hn⟩
  change dist (f x) (f (γ s)) ≤ K * s * dist x y at h₃
  rcases h₂.lt_or_eq with h | h
  · have he := hc.continuousAt.eventually (hb (γ s))
    obtain ⟨r, ⟨hr, hr'⟩, hsr⟩ :=
      (((he.and (gt_mem_nhds h)).filter_mono
        (nhdsWithin_le_nhds (s := Ioi s))).and eventually_mem_nhdsWithin).exists
    change s < r at hsr
    exfalso
    apply hsr.not_ge
    apply hmax
    refine ⟨⟨h₁.trans hsr.le, hr'.le⟩, ?_⟩
    change dist (f x) (f (γ r)) ≤ K * r * dist x y
    have d : dist (γ s) (γ r) = (r - s) * dist x y := by
      rw [dist_comm, dist_lineMap_lineMap, Real.dist_eq, abs_of_pos (sub_pos.mpr hsr)]
    rw [d] at hr
    linarith only [h₃, hr, dist_triangle (f x) (f (γ s)) (f (γ r))]
  · simpa [γ, h] using h₃

end TopologyByExample.FixedPointIndex.Sweep
