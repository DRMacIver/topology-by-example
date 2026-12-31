/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanSierpinski.Scale
import Mathlib.MeasureTheory.Measure.Regular

/-!
# Open covers of a null set with density zero at a specified point

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

private theorem small_neighbourhood {D : Set ℝ} (hd : volume D = 0) {x : ℝ} (hx : x ∉ D) :
    ∃ U : Set ℝ, IsOpen U ∧ D ⊆ U ∧
      ∀ r > (0 : ℝ), volume (U ∩ closedBall x r) ≤ ENNReal.ofReal (r ^ 2) := by
  obtain ⟨ε, he, hs⟩ := ENNReal.exists_pos_sum_of_countable' one_ne_zero ℕ
  let δ := fun n : ℕ ↦ 1 / ((n : ℝ) + 1)
  have hδ (n) : 0 < δ n := by unfold δ; positivity
  have hh (n) : volume D < ε n * ENNReal.ofReal (δ n ^ 2) := by
    rw [hd]
    exact pos_iff_ne_zero.mpr (mul_ne_zero (he n).ne'
      (ENNReal.ofReal_pos.mpr (pow_pos (hδ n) _)).ne')
  choose V hD ho hm using fun n ↦ D.exists_isOpen_lt_of_lt _ (hh n)
  let U := fun n ↦ V n \ closedBall x (δ n)
  refine ⟨⋃ n, U n, isOpen_iUnion (fun n ↦ (ho n).sdiff isClosed_closedBall),
    fun y hy ↦ ?_, fun r hr ↦ ?_⟩
  · have hy' : y ≠ x := fun h ↦ hx (h ▸ hy)
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hy')
    exact mem_iUnion.mpr ⟨n, hD n hy, fun h ↦ hn.not_ge (mem_closedBall.mp h)⟩
  have hb (n) : volume (U n ∩ closedBall x r) ≤ ε n * ENNReal.ofReal (r ^ 2) := by
    rcases (U n ∩ closedBall x r).eq_empty_or_nonempty with h | ⟨y, hy, hr'⟩
    · rw [h, measure_empty]
      exact zero_le
    have hle : δ n ≤ r := le_of_not_ge (fun h ↦ hy.2 (closedBall_subset_closedBall h hr'))
    have hs : δ n ^ 2 ≤ r ^ 2 := pow_le_pow_left₀ (hδ n).le hle _
    exact (measure_mono (inter_subset_left.trans sdiff_subset)).trans
      ((hm n).le.trans (mul_le_mul_right (ENNReal.ofReal_le_ofReal hs) _))
  rw [iUnion_inter]
  refine (measure_iUnion_le _).trans ((tsum_le_tsum hb).trans ?_)
  rw [ENNReal.tsum_mul_right]
  exact (mul_le_mul_left hs.le _).trans_eq (one_mul _)

/-- Every null set omitting a specified real is contained in an open
set of density zero there, even with all radii allowed. -/
theorem open_density_zero {D : Set ℝ} (hd : volume D = 0) {x : ℝ} (hx : x ∉ D) :
    ∃ U : Set ℝ, IsOpen U ∧ D ⊆ U ∧ Tendsto (fraction U x) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
  obtain ⟨U, ho, hs, hb⟩ := small_neighbourhood hd hx
  refine ⟨U, ho, hs, ?_⟩
  have ht : Tendsto ENNReal.ofReal (𝓝[>] (0 : ℝ)) (𝓝 0) := by
    simpa using (ENNReal.continuous_ofReal.continuousAt (x := (0 : ℝ))).mono_left
      (nhdsWithin_le_nhds (s := Ioi 0))
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds ht
    (Eventually.of_forall fun _ ↦ zero_le) ?_
  filter_upwards [self_mem_nhdsWithin] with r hr
  change 0 < r at hr
  unfold fraction
  rw [Real.volume_closedBall, ENNReal.div_le_iff (by positivity) ENNReal.ofReal_ne_top,
    ← ENNReal.ofReal_mul hr.le]
  exact (hb r hr).trans (ENNReal.ofReal_le_ofReal (by nlinarith [sq_nonneg r]))

end TopologyByExample.BooleanSierpinski
