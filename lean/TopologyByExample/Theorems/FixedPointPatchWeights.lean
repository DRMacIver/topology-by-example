/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointArcBands
public import TopologyByExample.Theorems.FixedPointArcSplit
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Tactic.NormNum

/-!
# Interpolation weights near an arc

Divide a small change near an arc between two regions of bounded
motion. Wherever the weight of a region is positive, the whole
coordinate ball of a fixed radius lies in that region.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {E X : Type} [MetricSpace E] [MetricSpace X]

/-- A pair of small-motion regions with interpolation weight and
a common coordinate margin for the two changes. -/
theorem patch_weights {e : E → X} (he : IsOpenEmbedding e)
    {a : I → E} (ha : Continuous a) (hb : IsEmbedding (e ∘ a))
    {ε : ℝ} (hε : 0 < ε) {ρ : ℝ} (hρ : 0 < ρ) :
    ∃ (U W : Set X) (r : ℝ) (α : I → I),
      IsOpen U ∧ IsOpen W ∧ BoundsMotion U ε ∧ BoundsMotion W ε ∧
      0 < r ∧ 6 * r < ρ ∧ Continuous α ∧
      (∀ s, α s ≠ 0 → ∀ y, dist y (a s) < 6 * r → e y ∈ U) ∧
      ∀ s, α s ≠ 1 → ∀ y, dist y (a s) < 6 * r → e y ∈ W := by
  obtain ⟨U, W, hu, hw, hcov, hU, hW⟩ := arc_motion_cover hb hε
  obtain ⟨S, T, α, hs, ht, hs', ht', hα, h₀, h₁⟩ := two_region_weights
    (hu.preimage hb.continuous) (hw.preimage hb.continuous)
    (fun s ↦ hcov (mem_range_self s))
  obtain ⟨p, hp, hp'⟩ := (hs.isCompact.image ha).exists_cthickening_subset_open
    (hu.preimage he.continuous) (image_subset_iff.mpr hs')
  obtain ⟨q, hq, hq'⟩ := (ht.isCompact.image ha).exists_cthickening_subset_open
    (hw.preimage he.continuous) (image_subset_iff.mpr ht')
  obtain ⟨r, hr, hr'⟩ := exists_between
    (div_pos (lt_min (lt_min hp hq) hρ) (by norm_num : (0 : ℝ) < 6))
  obtain ⟨hpq, hrρ⟩ := lt_min_iff.mp ((lt_div_iff₀' (by norm_num : (0 : ℝ) < 6)).mp hr')
  refine ⟨U, W, r, α, hu, hw, hU, hW, hr, hrρ, hα, fun s h y hy ↦ ?_, fun s h y hy ↦ ?_⟩
  · have hS : s ∈ S := not_not.mp (mt (h₀ s) h)
    exact hp' (mem_cthickening_of_dist_le _ _ _ _ (mem_image_of_mem a hS)
      (hy.trans (lt_min_iff.mp hpq).1).le)
  have hT : s ∈ T := not_not.mp (mt (h₁ s) h)
  exact hq' (mem_cthickening_of_dist_le _ _ _ _ (mem_image_of_mem a hT)
    (hy.trans (lt_min_iff.mp hpq).2).le)

end TopologyByExample.FixedPointIndex
