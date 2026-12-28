/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProbeLattice
import Mathlib.Tactic.Linarith

/-!
# Open and closed neighbourhoods in the integer lattice

Walk from zero, always taking the first permitted positive step in
the list of generators. In a bounded set the heights converge, making
the walk Cauchy because the total length travelled equals the gain
in height. At the limit some step is still permitted by openness.
An entire tail of the walk could therefore have taken that same
step, contradicting that step sizes tend to zero.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Probe

/-- The lattice admits no bounded clopen neighbourhood of zero. -/
theorem unbounded_clopen {U : Set E} (hu : IsClopen U) (hz : (0 : E) ∈ U)
    (R : ℝ) : ∃ x ∈ U, R < ‖x‖ := by
  classical
  by_contra! hb
  have ha (x : U) : ∃ n, x.val + step n ∈ U := by
    have ht : Tendsto (fun n ↦ x.val + step n) atTop (𝓝 x.val) := by
      simpa only [add_zero] using step_tendsto.const_add x.val
    exact (ht.eventually (hu.isOpen.mem_nhds x.property)).exists
  let k (x : U) := Nat.find (ha x)
  let next (x : U) : U := ⟨x.val + step (k x), Nat.find_spec (ha x)⟩
  let v : ℕ → U := Nat.rec ⟨0, hz⟩ (fun _ y ↦ next y)
  let x (n : ℕ) := (v n).val
  let t (n : ℕ) := height (x n)
  have hstep (n : ℕ) : x (n + 1) = x n + step (k (v n)) := rfl
  have ht (n : ℕ) : t (n + 1) = t n + ‖step (k (v n))‖ := by
    unfold t
    rw [hstep, height_step]
  have hm : Monotone t := monotone_nat_of_le_succ fun n ↦ by
    rw [ht]
    exact le_add_of_nonneg_right (norm_nonneg _)
  have hbounded : BddAbove (range t) := by
    refine ⟨R, ?_⟩
    rintro _ ⟨n, rfl⟩
    exact (height_le (x n)).trans (hb _ (v n).property)
  have hc := (tendsto_atTop_ciSup hm hbounded).cauchySeq
  have hd (n m : ℕ) (hn : n ≤ m) : dist (x m) (x n) ≤ t m - t n := by
    induction m, hn using Nat.le_induction with
    | base => simp
    | succ m _ ih =>
      refine (dist_triangle _ (x m) _).trans ?_
      rw [hstep m, dist_eq_norm, add_sub_cancel_left, ht m]
      linarith
  have hcx : CauchySeq x := by
    refine Metric.cauchySeq_iff'.mpr fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := Metric.cauchySeq_iff'.mp hc ε hε
    refine ⟨n, fun m h ↦ (hd _ _ h).trans_lt ?_⟩
    exact (le_abs_self _).trans_lt (by simpa only [Real.dist_eq] using hn m h)
  obtain ⟨y, hy⟩ := cauchySeq_tendsto_of_complete hcx
  have hyu : y ∈ U := hu.isClosed.mem_of_tendsto hy (Eventually.of_forall fun n ↦ (v n).property)
  obtain ⟨i, hi⟩ := ha ⟨y, hyu⟩
  have he : ∀ᶠ n in atTop, x n + step i ∈ U :=
    (hy.add_const _).eventually (hu.isOpen.mem_nhds hi)
  obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp hc _ (step_pos i)
  obtain ⟨n, hn, h⟩ := ((eventually_ge_atTop N).and he).exists
  have hk : k (v n) ≤ i := Nat.find_min' (ha (v n)) h
  have hle : ‖step i‖ ≤ ‖step (k (v n))‖ := by
    rw [norm_step, norm_step]
    exact one_div_le_one_div_of_le (weight_pos _) (add_le_add_left (Nat.cast_le.mpr hk) _)
  have hlt := hN (n + 1) (hn.trans (Nat.le_succ n)) n hn
  rw [Real.dist_eq, ht n, add_sub_cancel_left, abs_of_nonneg (norm_nonneg _)] at hlt
  exact hle.not_gt hlt

end TopologyByExample.OpenProblems.Resolved.Probe
