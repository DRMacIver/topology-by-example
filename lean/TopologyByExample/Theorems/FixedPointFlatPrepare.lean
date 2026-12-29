/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointFlatProjection
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Tactic.Linarith

/-!
# Keeping the prescribed target after the change of coordinates

Apply a generic linear change only to the first component of a
graph, then use the inverse change to read the resulting points
in the original coordinates. The final target condition is open
on a compact set, so it persists for a small enough change.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m k : ℕ}
local notation "V" => (Fin m → ℝ)

/-- Choose mixed coordinates whose endpoint in the original space
still belongs to the prescribed open set. -/
theorem OnFlats.choose_target_change {K U : Set V} (hk : IsCompact K)
    {b : V → V} (hb : Continuous b) (hg : OnFlats k ((fun x ↦ (x, b x)) '' K))
    (hdim : 2 * k < m) (hu : IsOpen U) (hs : ∀ x ∈ K, x + b x ∈ U) :
    ∃ d : V ≃L[ℝ] V, (∀ x, ‖x‖ ≤ 2 * ‖d x‖) ∧
      (∀ x ∈ K, d.symm (d x + b x) ∈ U) ∧
      ∀ i : Fin m, ∃ B : Set V, B.Finite ∧ (2 * k + 1 < m → B = ∅) ∧
        ∀ x ∈ K, ∀ y ∈ K, (∀ j, j ≠ i →
          addBefore (d x) (b x) i j = addBefore (d y) (b y) i j) → x ≠ y → x ∈ B := by
  obtain ⟨M, hM, hbound⟩ := (hk.image hb).isBounded.subset_ball_lt 0 0
  obtain ⟨δ, hδ, hnear⟩ := (hk.image (continuous_id.add hb)).exists_cthickening_subset_open
    hu (image_subset_iff.mpr fun x hx ↦ hs x hx)
  let η := min (1 / 2) (δ / 2 / M)
  have hη : 0 < η := lt_min (half_pos one_pos) (div_pos (half_pos hδ) hM)
  obtain ⟨d, hd, hd', hi⟩ := hg.choose_coordinates hdim hη (min_le_left _ _)
  refine ⟨d, hd', fun x hx ↦ hnear
    (mem_cthickening_of_dist_le _ _ _ _ (mem_image_of_mem _ hx) ?_), hi⟩
  have hn := (mem_ball_zero_iff.mp (hbound (mem_image_of_mem _ hx))).le
  have hδ' : η * M ≤ δ / 2 := (le_div_iff₀ hM).mp (min_le_right _ _)
  change dist (d.symm (d x + b x)) (x + b x) ≤ δ
  rw [dist_eq_norm]
  apply (hd' _).trans
  rw [map_sub, d.apply_symm_apply, map_add, add_sub_add_left_eq_sub, norm_sub_rev]
  linarith only [hd (b x), mul_le_mul_of_nonneg_left hn hη.le, hδ']

end TopologyByExample.FixedPointIndex
