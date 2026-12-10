/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1672.Model
import Mathlib.Topology.Covering.AddCircle
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Analysis.PSeries
import Mathlib.Tactic

/-!
# The angular obstruction to a section

Lift an angular path along the real line covering of the circle. In strip number `n` the
rescaled angular displacement minus the panel drift avoids the integers in the interior.
The intermediate value theorem bounds its backward motion by one unit. Telescoping the
resulting lower bounds for the lift gives the divergent harmonic series.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1672

private theorem endpoint_difference (f : C(I, ℝ))
    (havoids : ∀ v : I, 0 < v → v < 1 → ∀ z : ℤ, f v ≠ z) : f 0 ≤ f 1 + 1 := by
  by_contra! h
  let z : ℤ := ⌊f 1⌋ + 1
  have hz₀ : f 1 < z := by simp [z]
  have hz₁ : (z : ℝ) < f 0 := by
    dsimp [z]
    push_cast
    linarith [Int.floor_le (f 1)]
  obtain ⟨v, hv, hfv⟩ :=
    intermediate_value_Icc' (f := f) (show (0 : I) ≤ 1 from bot_le) f.continuous.continuousOn
      ⟨hz₀.le, hz₁.le⟩
  have hv₀ : 0 < v := lt_of_le_of_ne hv.1 (fun he ↦ hz₁.ne (he ▸ hfv).symm)
  have hv₁ : v < 1 := lt_of_le_of_ne hv.2 (fun he ↦ hz₀.ne (he ▸ hfv))
  exact havoids v hv₀ hv₁ z hfv

/-- No continuous angular path through all heights can stay inside the winding panels. -/
theorem no_section (g : I → Angle) (hg : Continuous g)
    (hpanel : ∀ (n : ℕ) (v : I), 0 < v → v < 1 → ∃ k : ℤ, ∃ w : ℝ,
      0 < w ∧ w < 1 ∧ g (height n v) = ((((k : ℝ) + 2 * v + w) / (n + 1) : ℝ) : Angle)) :
    False := by
  obtain ⟨a, ha⟩ := QuotientAddGroup.mk_surjective (g 0)
  obtain ⟨A, hA, -⟩ := (AddCircle.isCoveringMap_coe (1 : ℝ)).exists_path_lifts
    (⟨g, hg⟩ : C(I, AddCircle (1 : ℝ))) a ha.symm
  let z (n : ℕ) := A (height n 0)
  have hdiff (n : ℕ) : z n + 1 / (n + 1 : ℝ) ≤ z (n + 1) := by
    let F : C(I, ℝ) := ⟨fun v ↦ ((n : ℝ) + 1) * A (height n v) - 2 * v,
      (continuous_const.mul (A.continuous.comp (continuous_height n))).sub
        (continuous_const.mul continuous_subtypeVal)⟩
    -- Each open panel lies strictly between two consecutive lifted integer boundaries.
    have h := endpoint_difference F (by
      intro v hv₀ hv₁ m hm
      obtain ⟨k, w, hw₀, hw₁, hge⟩ := hpanel n v hv₀ hv₁
      have hp := (congrFun hA (height n v)).trans hge
      obtain ⟨j, hj⟩ := AddSubgroup.mem_zmultiples_iff.mp (QuotientAddGroup.eq_iff_sub_mem.mp hp)
      have hh : (j : ℝ) = A (height n v) - ((k : ℝ) + 2 * v + w) / (n + 1) := by
        simpa only [Function.comp_apply, zsmul_eq_mul, mul_one] using hj
      have hn : (n : ℝ) + 1 ≠ 0 := by positivity
      field_simp [hn] at hh
      have hw : w = ((m - k - (n + 1 : ℤ) * j : ℤ) : ℝ) := by
        dsimp [F] at hm
        push_cast
        linarith only [hh, hm, mul_comm (A (height n v)) (n + 1 : ℝ),
          mul_comm (j : ℝ) (n + 1 : ℝ)]
      rw [hw] at hw₀ hw₁
      have hp₀ : (0 : ℤ) < m - k - (n + 1 : ℤ) * j := by exact_mod_cast hw₀
      have hp₁ : m - k - (n + 1 : ℤ) * j < 1 := by exact_mod_cast hw₁
      omega)
    change ((n : ℝ) + 1) * z n - 2 * (0 : I) ≤
      ((n : ℝ) + 1) * A (height n 1) - 2 * (1 : I) + 1 at h
    rw [height_one] at h
    change ((n : ℝ) + 1) * z n - 2 * 0 ≤ ((n : ℝ) + 1) * z (n + 1) - 2 * 1 + 1 at h
    have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    rw [add_comm, ← le_sub_iff_add_le, div_le_iff₀ hn]
    nlinarith only [h]
  -- At least one mesh interval is gained from each upper seam to the next.
  have hsum (n : ℕ) : z 0 + ∑ i ∈ Finset.range n, (1 / (i + 1) : ℝ) ≤ z n := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Finset.sum_range_succ, ← add_assoc]
      exact (add_le_add_left ih _).trans (hdiff n)
  obtain ⟨x, -, hx⟩ := isCompact_univ.exists_isMaxOn
    (s := (univ : Set I)) univ_nonempty A.continuous.continuousOn
  obtain ⟨n, hn⟩ := (tendsto_atTop.1 Real.tendsto_sum_range_one_div_nat_succ_atTop
    (A x - z 0 + 1)).exists
  have hle : z n ≤ A x := isMaxOn_iff.mp hx _ (mem_univ _)
  linarith [hsum n]

end TopologyByExample.OpenProblems.Solutions.TbeOp1672
