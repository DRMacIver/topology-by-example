/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompleteErdos.Levels
public import TopologyByExample.Spaces.ErdosNormTopology

/-!
# Convergence of finite coordinate levels

A small change in Hilbert norm preserves the entire set of coordinates at any fixed
positive reciprocal value. Conversely, stabilization of each level determines the
coordinatewise limit, including coordinates that converge to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Filter Topology Function
namespace TopologyByExample.OpenProblems.Solutions.ErdosLevels
/-- Every nonzero reciprocal is a positive distance from the rest of the coordinate alphabet. -/
private theorem separated (k : ℕ) : ∃ δ > 0, ∀ v ∈ CompleteErdos.coordinates,
    v ≠ weight k → δ ≤ |v - weight k| := by
  let lo := weight k - weight (k+1)
  let hi := if k = 0 then weight k else weight (k-1) - weight k
  have hlo : 0 < lo := sub_pos.mpr (weight_strictAnti (by omega))
  have hhi : 0 < hi := by
    dsimp [hi]
    split_ifs with h
    · exact weight_pos k
    · exact sub_pos.mpr (weight_strictAnti (by omega))
  refine ⟨min lo hi, lt_min hlo hhi, ?_⟩
  intro v hv hne
  rcases hv with rfl | ⟨j, rfl⟩
  · simpa [abs_of_nonneg (weight_pos k).le] using
      (min_le_left lo hi).trans (sub_le_self (weight k) (weight_pos (k+1)).le)
  · change weight j ≠ weight k at hne
    change min lo hi ≤ |weight j - weight k|
    rcases lt_or_gt_of_ne (fun h ↦ hne (congrArg weight h)) with h | h
    · have hk : k ≠ 0 := by omega
      have hj := weight_strictAnti.antitone (show j ≤ k-1 by omega)
      rw [abs_of_nonneg (sub_nonneg.mpr (weight_strictAnti h).le)]
      exact (min_le_right lo hi).trans (by simpa [hi, hk] using sub_le_sub_right hj (weight k))
    · have hj := weight_strictAnti.antitone (show k+1 ≤ j by omega)
      rw [abs_of_nonpos (sub_nonpos.mpr (weight_strictAnti h).le), neg_sub]
      exact (min_le_left lo hi).trans (sub_le_sub_left hj _)

private theorem coord_dist_le (x y : CompleteErdos) (i : ℕ) :
    |x.val i - y.val i| ≤ dist x y := by
  rw [Subtype.dist_eq, dist_eq_norm]
  simpa [Real.norm_eq_abs] using lp.norm_apply_le_norm (p := 2) (by norm_num) (x.val-y.val) i

/-- The whole finite level stabilizes in a neighbourhood of any point. -/
theorem eventually_level (x : CompleteErdos) (k : ℕ) : ∀ᶠ y in 𝓝 x, level y k = level x k := by
  obtain ⟨δ, hδ, hg⟩ := separated k
  apply Metric.eventually_nhds_iff.mpr
  refine ⟨δ, hδ, fun {y} hy ↦ ?_⟩
  ext i
  rw [mem_level, mem_level]
  have hd := (coord_dist_le y x i).trans_lt hy
  constructor
  · intro e
    by_contra h
    have := hg _ (x.property i) h
    rw [e, abs_sub_comm] at hd
    linarith
  · intro e
    by_contra h
    have := hg _ (y.property i) h
    rw [e] at hd
    linarith

/-- Stabilizing levels give convergence in each real coordinate. -/
theorem coord_of_levels {ι : Type*} {l : Filter ι} {f : ι → CompleteErdos}
    {x : CompleteErdos} (h : ∀ k, ∀ᶠ j in l, level (f j) k = level x k) (i : ℕ) :
    Tendsto (fun j ↦ (f j).val i) l (𝓝 (x.val i)) := by
  rcases x.property i with hx | ⟨k, hk⟩
  · rw [show x.val i = 0 from hx]
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    obtain ⟨N, hN⟩ := (eventually_atTop.mp
      (tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const hε))
    have hf := (Finset.range N).eventually_all.mpr fun k _ ↦ h k
    filter_upwards [hf] with j hj
    rcases (f j).property i with hy | ⟨k, hk⟩
    · simpa [show (f j).val i = 0 from hy] using hε
    · have he : (f j).val i = weight k := hk.symm
      have hge : N ≤ k := by
        by_contra! hlt
        have hm := (mem_level _ k i).mpr he
        rw [hj _ (Finset.mem_range.mpr hlt)] at hm
        have he' := (mem_level _ _ _).mp hm
        have hp := weight_pos k
        rw [show x.val i = 0 from hx] at he'
        linarith
      simpa [he, Real.dist_eq, abs_of_pos (weight_pos k)] using (show weight k < ε from hN k hge)
  · apply Filter.EventuallyEq.tendsto
    filter_upwards [h k] with j hj
    have hm : i ∈ level x k := (mem_level _ k i).mpr hk.symm
    rw [← hj] at hm
    exact ((mem_level _ k i).mp hm).trans hk

end TopologyByExample.OpenProblems.Solutions.ErdosLevels
