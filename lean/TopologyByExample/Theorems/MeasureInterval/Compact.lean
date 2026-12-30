/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanSierpinski.Scale
import Mathlib.MeasureTheory.Measure.Regular

/-!
# Compact subsets accepted by the point ultrafilter

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.MeasureInterval

open BooleanSierpinski

variable {x : ℝ} {A B : Set ℝ}

/-- The point ultrafilters do not distinguish sets equal almost everywhere. -/
theorem mem_of_ae (ha : A ∈ point x) (hs : A ≤ᵐ[volume] B) : B ∈ point x := by
  by_contra hn
  exact nonnull (inter_mem ha (Ultrafilter.compl_mem_iff_notMem.mpr hn)) (ae_subset.mp hs)

/-- A measurable set admits a compact approximation whose error
decays quadratically at a specified point of the set. -/
private theorem compact_approximation (ha : MeasurableSet A) (hx : x ∈ A)
    (hb : A ⊆ closedBall x 1) :
    ∃ K ⊆ A, IsCompact K ∧ ∀ r > (0 : ℝ),
      volume ((A \ K) ∩ closedBall x r) ≤ ENNReal.ofReal (r ^ 2) := by
  obtain ⟨ε, he, hs⟩ := ENNReal.exists_pos_sum_of_countable' one_ne_zero ℕ
  let δ := fun n : ℕ ↦ 1 / ((n : ℝ) + 1)
  have hδ (n) : 0 < δ n := by unfold δ; positivity
  have hf : volume A ≠ ∞ :=
    ne_top_of_le_ne_top (isCompact_closedBall x 1).measure_ne_top (measure_mono hb)
  have hh (n) : ε n * ENNReal.ofReal (δ n ^ 2) ≠ 0 :=
    mul_ne_zero (he n).ne' (ENNReal.ofReal_pos.mpr (pow_pos (hδ n) _)).ne'
  choose C hc hk hm using fun n ↦ ha.exists_isCompact_sdiff_lt hf (hh n)
  let K := ⋂ n, C n ∪ closedBall x (δ n)
  have hK : K ⊆ A := by
    intro y hy
    by_cases hyx : y = x
    · exact hyx ▸ hx
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hyx)
    exact hc n ((mem_iInter.mp hy n).resolve_right fun h ↦ hn.not_ge (mem_closedBall.mp h))
  have hcl : IsClosed K :=
    isClosed_iInter fun n ↦ (hk n).isClosed.union isClosed_closedBall
  refine ⟨K, hK, (isCompact_closedBall x 1).of_isClosed_subset hcl (hK.trans hb), fun r hr ↦ ?_⟩
  let D := fun n ↦ (A \ (C n ∪ closedBall x (δ n))) ∩ closedBall x r
  have hd (n) : volume (D n) ≤ ε n * ENNReal.ofReal (r ^ 2) := by
    rcases (D n).eq_empty_or_nonempty with h | ⟨y, hy, hr'⟩
    · rw [h, measure_empty]
      exact zero_le
    have hle : δ n ≤ r := le_of_not_ge fun h ↦ hy.2 (.inr (closedBall_subset_closedBall h hr'))
    have hs : δ n ^ 2 ≤ r ^ 2 := pow_le_pow_left₀ (hδ n).le hle _
    have hsub : D n ⊆ A \ C n := fun z hz ↦ ⟨hz.1.1, fun h ↦ hz.1.2 (.inl h)⟩
    exact (measure_mono hsub).trans
      ((hm n).le.trans (mul_le_mul_right (ENNReal.ofReal_le_ofReal hs) _))
  have hsub : (A \ K) ∩ closedBall x r ⊆ ⋃ n, D n := by
    rintro y ⟨⟨hy, hn⟩, hr'⟩
    obtain ⟨n, hh⟩ := not_forall.mp (mt mem_iInter.mpr hn)
    exact mem_iUnion.mpr ⟨n, ⟨hy, hh⟩, hr'⟩
  refine (measure_mono hsub).trans ((measure_iUnion_le _).trans ((tsum_le_tsum hd).trans ?_))
  rw [ENNReal.tsum_mul_right]
  exact (mul_le_mul_left hs.le _).trans_eq (one_mul _)

/-- At a point of a Lebesgue measurable set accepted by the point
ultrafilter there is still an accepted compact subset. -/
theorem compact_mem (ha : NullMeasurableSet A volume) (hx : x ∈ A) (hm : A ∈ point x) :
    ∃ K ⊆ A, IsCompact K ∧ K ∈ point x := by
  obtain ⟨B, hb, hB, he⟩ := ha.exists_measurable_subset_ae_eq
  let E := insert x B ∩ closedBall x 1
  have hE : E ⊆ A := inter_subset_left.trans (insert_subset hx hb)
  have hxm : E ∈ point x := inter_mem (mem_of_superset (mem_of_ae hm he.symm.subset)
    (subset_insert x B)) (converges _ (closedBall_mem_nhds _ one_pos))
  obtain ⟨K, hk, hc, h⟩ := compact_approximation ((hB.insert x).inter measurableSet_closedBall)
    (show x ∈ E from ⟨mem_insert _ _, mem_closedBall_self zero_le_one⟩) inter_subset_right
  have ht : Tendsto ENNReal.ofReal (𝓝[>] (0 : ℝ)) (𝓝 0) := by
    simpa using (ENNReal.continuous_ofReal.continuousAt (x := (0 : ℝ))).mono_left
      (nhdsWithin_le_nhds (s := Ioi 0))
  have hd : (E \ K)ᶜ ∈ point x := by
    refine mem_point (Tendsto.mono_left ?_ scale_le)
    rw [compl_compl]
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds ht
      (Eventually.of_forall fun _ ↦ zero_le) ?_
    filter_upwards [self_mem_nhdsWithin] with r hr
    change 0 < r at hr
    unfold fraction
    rw [Real.volume_closedBall, ENNReal.div_le_iff (by positivity) ENNReal.ofReal_ne_top,
      ← ENNReal.ofReal_mul hr.le]
    exact (h r hr).trans (ENNReal.ofReal_le_ofReal (by nlinarith [sq_nonneg r]))
  exact ⟨K, hk.trans hE, hc, mem_of_superset (inter_mem hxm hd)
    fun _ hy ↦ not_not.mp fun hn ↦ hy.2 ⟨hy.1, hn⟩⟩

end TopologyByExample.MeasureInterval
