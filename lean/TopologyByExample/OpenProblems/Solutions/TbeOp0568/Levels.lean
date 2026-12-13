/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook

/-!
# Cylinder weights and variation on Cantor space

We define the variation distance of two codes by finite levels, following the
cylinder estimates for the measure equivalence problems.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

/-- Recursion for sums over the full binary tree. -/
theorem level_succ (k : ℕ) (f : List Bool → ℝ) :
    (∑ s : Fin (k + 1) → Bool, f (List.ofFn s)) =
      ∑ s : Fin k → Bool, (f (List.ofFn s ++ [false]) + f (List.ofFn s ++ [true])) := by
  let e := Fin.snocEquiv (fun _ : Fin (k + 1) => Bool)
  rw [← e.sum_comp (fun s => f (List.ofFn s)), Fintype.sum_prod_type_right]
  apply Finset.sum_congr rfl
  intro s _
  rw [Fintype.sum_bool, add_comm]
  simp only [e, Fin.snocEquiv_apply, List.ofFn_succ', Fin.snoc_castSucc, Fin.snoc_last,
    List.concat_eq_append]

/-- At each level the cylinder weights sum to one. -/
theorem level_sum (k : ℕ) (μ : CantorProbMeasure) :
    (∑ s : Fin k → Bool, μ.val (List.ofFn s)) = 1 := by
  induction k with
  | zero => simpa using μ.property.2.1
  | succ k ih =>
    rw [level_succ k μ.val]
    simpa only [← μ.property.2.2] using ih

/-- Variation of the difference on a finite level. -/
def tvk (k : ℕ) (μ ν : CantorProbMeasure) : ℝ :=
  ∑ s : Fin k → Bool, |μ.val (List.ofFn s) - ν.val (List.ofFn s)|

/-- Variation distance on probability codes. -/
def tv (μ ν : CantorProbMeasure) : ℝ :=
  ⨆ k, tvk k μ ν

/-- Each finite-level variation is bounded by the sum of the masses. -/
theorem tvk_le_two (k : ℕ) (μ ν : CantorProbMeasure) : tvk k μ ν ≤ 2 := by
  calc
    _ ≤ ∑ s : Fin k → Bool, (μ.val (List.ofFn s) + ν.val (List.ofFn s)) := by
      refine Finset.sum_le_sum fun s _ => ?_
      exact (abs_sub _ _).trans_eq (by rw [abs_of_nonneg (μ.property.1 _),
        abs_of_nonneg (ν.property.1 _)])
    _ = 2 := by rw [Finset.sum_add_distrib, level_sum, level_sum, one_add_one_eq_two]

/-- The variation between probability codes is bounded by two. -/
theorem tv_le_two (μ ν : CantorProbMeasure) : tv μ ν ≤ 2 :=
  ciSup_le fun k => tvk_le_two k μ ν

private theorem tvk_bdd (μ ν : CantorProbMeasure) :
    BddAbove (range fun k => tvk k μ ν) :=
  ⟨2, forall_mem_range.mpr fun k => tvk_le_two k μ ν⟩

/-- Finite levels give lower bounds on the total variation. -/
theorem tvk_le (k : ℕ) (μ ν : CantorProbMeasure) : tvk k μ ν ≤ tv μ ν :=
  le_ciSup (tvk_bdd μ ν) k

/-- Variation can only increase when the cylinder partition is refined. -/
theorem tvk_mono (μ ν : CantorProbMeasure) : Monotone (fun k => tvk k μ ν) := by
  refine monotone_nat_of_le_succ fun k => ?_
  unfold tvk
  rw [level_succ k (fun s => |μ.val s - ν.val s|)]
  apply Finset.sum_le_sum
  intro s _
  rw [μ.property.2.2 (List.ofFn s), ν.property.2.2 (List.ofFn s), add_sub_add_comm]
  exact abs_add_le _ _

/-- The finite cylinder variations converge to total variation. -/
theorem tv_tendsto (μ ν : CantorProbMeasure) :
    Tendsto (fun k => tvk k μ ν) atTop (𝓝 (tv μ ν)) :=
  tendsto_atTop_ciSup (tvk_mono μ ν) (tvk_bdd μ ν)

end TopologyByExample.OpenProblems.Solutions.TbeOp0568
