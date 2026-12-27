/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Group.FunctionSeries

/-!
# Truncated sums of coordinate norms

For an absolutely summable family, truncate each norm at the same height and
add the results. At the height of the largest coordinate one recovers the full
norm. As the height decreases to zero the sum tends to zero. These sums at
the coordinate heights will be the new coordinate norms in the map to c₀.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology
open scoped lp

namespace TopologyByExample.Banach

variable {ι V : Type*} [NormedAddCommGroup V]

/-- The sum of coordinate norms of an ℓ¹ family is its norm. -/
theorem hasSum_norm_one (x : ℓ¹(ι, V)) : HasSum (fun i ↦ ‖x i‖) ‖x‖ := by
  simpa only [ENNReal.toReal_one, Real.rpow_one] using
    lp.hasSum_norm (p := 1) (by rw [ENNReal.toReal_one]; exact zero_lt_one) x

/-- A summable family attains its largest coordinate norm on any set on which
some entry is nonzero. -/
theorem exists_max_norm_on (x : ℓ¹(ι, V)) {s : Set ι} (hs : ∃ i ∈ s, 0 < ‖x i‖) :
    ∃ k ∈ s, ∀ j ∈ s, ‖x j‖ ≤ ‖x k‖ := by
  obtain ⟨i, hi, hpos⟩ := hs
  have hf : {j | ‖x i‖ ≤ ‖x j‖}.Finite := by
    have h := (hasSum_norm_one x).summable.tendsto_cofinite_zero.eventually_lt_const hpos
    simpa only [eventually_cofinite, not_lt] using h
  let F := (hf.inter_of_left s).toFinset
  have hF (j) : j ∈ F ↔ ‖x i‖ ≤ ‖x j‖ ∧ j ∈ s := Set.Finite.mem_toFinset _
  obtain ⟨k, hk, hmax⟩ := F.exists_max_image (fun j ↦ ‖x j‖)
    ⟨i, (hF i).mpr ⟨le_rfl, hi⟩⟩
  refine ⟨k, ((hF k).mp hk).2, fun j hj ↦ ?_⟩
  rcases le_total ‖x i‖ ‖x j‖ with h|h
  · exact hmax j ((hF j).mpr ⟨h, hj⟩)
  · exact h.trans ((hF k).mp hk).1

/-- Sum the coordinate norms with each capped at `|t|`. -/
def truncatedMass (x : ℓ¹(ι, V)) (t : ℝ) : ℝ := ∑' i, min |t| ‖x i‖

/-- The sum defining the truncated mass converges at every height. -/
theorem hasSum_truncatedMass (x : ℓ¹(ι, V)) (t : ℝ) :
    HasSum (fun i ↦ min |t| ‖x i‖) (truncatedMass x t) :=
  ((hasSum_norm_one x).summable.of_nonneg_of_le
    (fun _ ↦ le_min (abs_nonneg _) (norm_nonneg _)) (fun _ ↦ min_le_right _ _)).hasSum

@[simp]
theorem truncatedMass_zero (x : ℓ¹(ι, V)) : truncatedMass x 0 = 0 := by
  simp only [truncatedMass, abs_zero, min_eq_left (norm_nonneg _), tsum_zero]

/-- Truncating only decreases the sum. -/
theorem truncatedMass_le_norm (x : ℓ¹(ι, V)) (t : ℝ) : truncatedMass x t ≤ ‖x‖ :=
  hasSum_le (fun _ ↦ min_le_right _ _) (hasSum_truncatedMass x t) (hasSum_norm_one x)

/-- At a common height, truncation respects the ℓ¹ distance. -/
theorem dist_truncatedMass_le (x y : ℓ¹(ι, V)) (t : ℝ) :
    dist (truncatedMass x t) (truncatedMass y t) ≤ dist x y := by
  rw [Real.dist_eq, dist_eq_norm]
  have h := (hasSum_truncatedMass x t).sub (hasSum_truncatedMass y t)
  have hle (i : ι) : |min |t| ‖x i‖ - min |t| ‖y i‖| ≤ ‖(x - y) i‖ := by
    refine (abs_min_sub_min_le_max _ _ _ _).trans
      (max_le ?_ (abs_norm_sub_norm_le (x i) (y i)))
    rw [sub_self, abs_zero]
    exact norm_nonneg _
  exact abs_le.mpr ⟨hasSum_le (fun i ↦ (abs_le.mp (hle i)).1) (hasSum_norm_one (x - y)).neg h,
    hasSum_le (fun i ↦ (abs_le.mp (hle i)).2) h (hasSum_norm_one (x - y))⟩

/-- Truncated mass is jointly continuous in the sequence and the truncation height. -/
theorem continuous_truncatedMass :
    Continuous (fun z : ℓ¹(ι, V) × ℝ ↦ truncatedMass z.1 z.2) := by
  refine continuous_iff_continuousAt.mpr fun z ↦ ?_
  have h : Continuous (truncatedMass z.1) := by
    apply continuous_tsum (u := fun i ↦ ‖z.1 i‖)
      (fun _ ↦ continuous_id.abs.min continuous_const) (hasSum_norm_one z.1).summable
    intro i t
    rw [Real.norm_eq_abs, abs_of_nonneg (le_min (abs_nonneg _) (norm_nonneg _))]
    exact min_le_right _ _
  apply ((h.comp continuous_snd).tendsto z).congr_dist
  exact squeeze_zero (fun _ ↦ dist_nonneg) (fun u ↦ dist_truncatedMass_le z.1 u.1 u.2)
    ((continuous_const.dist continuous_fst).tendsto' z 0 (dist_self _))

/-- The mass truncated at the norm of the given coordinate. -/
def levelMass (x : ℓ¹(ι, V)) (i : ι) : ℝ := truncatedMass x ‖x i‖

/-- Pairwise minima sum to the mass at the corresponding coordinate level. -/
theorem hasSum_levelMass (x : ℓ¹(ι, V)) (i : ι) :
    HasSum (fun j ↦ min ‖x i‖ ‖x j‖) (levelMass x i) := by
  simpa only [abs_norm, levelMass] using hasSum_truncatedMass x ‖x i‖

/-- Truncation at the norm of a coordinate leaves that coordinate intact. -/
theorem norm_apply_le_levelMass (x : ℓ¹(ι, V)) (i : ι) : ‖x i‖ ≤ levelMass x i := by
  have h := hasSum_levelMass x i
  rw [← h.tsum_eq]
  simpa only [min_self] using h.summable.le_tsum i
    (fun _ _ ↦ le_min (norm_nonneg _) (norm_nonneg _))

@[simp]
theorem levelMass_eq_zero_iff (x : ℓ¹(ι, V)) (i : ι) : levelMass x i = 0 ↔ x i = 0 :=
  ⟨fun h ↦ norm_le_zero_iff.mp ((norm_apply_le_levelMass x i).trans_eq h),
    fun h ↦ by rw [levelMass, h, norm_zero, truncatedMass_zero]⟩

/-- The level masses tend to zero off finite sets. -/
theorem tendsto_levelMass (x : ℓ¹(ι, V)) : Tendsto (levelMass x) cofinite (𝓝 0) :=
  (continuous_truncatedMass.tendsto' (x, 0) 0 (truncatedMass_zero x)).comp
    (tendsto_const_nhds.prodMk_nhds (hasSum_norm_one x).summable.tendsto_cofinite_zero)

end TopologyByExample.Banach
