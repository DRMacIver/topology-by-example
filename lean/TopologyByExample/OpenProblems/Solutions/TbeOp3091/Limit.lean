/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3091.Stages

/-!
# Uniformly small later corrections preserve the prescribed open balls

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3091

open Set Filter Topology TopologicalSpace Function

noncomputable section

open Metric

variable {X : Type} [MetricSpace X]

private theorem stage_mono (x y : X) : Monotone fun n ↦ (stage X n).d x y :=
  monotone_nat_of_le_succ fun n ↦ by rw [succ_distance]; exact le_max_left ..

private theorem tail_bound (n m : ℕ) (x y : X) :
    (stage X m).d x y ≤ max ((stage X n).d x y) (radius n) := by
  rcases le_total m n with h | h
  · exact ((stage_mono x y) h).trans (le_max_left ..)
  induction m, h using Nat.le_induction with
  | base => exact le_max_left ..
  | succ j hj ih =>
    rw [succ_distance]
    apply max_le ih
    have hr := (antitone_nat_of_succ_le (fun k ↦ (radius_succ k).le)) hj
    apply le_trans _ (le_max_right ..)
    exact (mul_le_of_le_one_right (radius_pos j).le ((gauge_spec _).1 x y).2).trans hr

/-- The supremum of the finite-stage distances. -/
def finalDist (x y : X) : ℝ := ⨆ n, (stage X n).d x y

private theorem stage_le (n : ℕ) (x y : X) : (stage X n).d x y ≤ finalDist x y :=
  le_ciSup (f := fun m ↦ (stage X m).d x y)
    ⟨_, by rintro _ ⟨j, rfl⟩; exact tail_bound 0 j x y⟩ n

private theorem final_upper (n : ℕ) (x y : X) :
    finalDist x y ≤ max ((stage X n).d x y) (radius n) := ciSup_le (fun m ↦ tail_bound n m x y)

private theorem original_le (x y : X) : dist x y ≤ finalDist x y := by
  simpa only [zero_distance] using stage_le 0 x y

private theorem final_near (x : X) (ε : ℝ) (he : 0 < ε) :
    ∀ᶠ y in 𝓝 x, finalDist x y < ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt he
  filter_upwards [(stage X n).near x ε he] with y hy
  exact (final_upper n x y).trans_lt (max_lt hy hn)

/-- A metric with the original topology obtained by taking the supremum of the stages. -/
@[instance_reducible] def finalMetric (X : Type) [MetricSpace X] : MetricSpace X := by
  refine MetricSpace.ofDistTopology finalDist (fun x ↦ ?_) (fun x y ↦ ?_) (fun x y z ↦ ?_)
    (fun S ↦ ?_) (fun x y he ↦ ?_)
  · simp [finalDist, (stage X _).self]
  · simp only [finalDist, (stage X _).symm x y]
  · exact ciSup_le fun n ↦ ((stage X n).triangle x y z).trans
      (add_le_add (stage_le n x y) (stage_le n y z))
  · constructor
    · intro h x hx
      obtain ⟨r, hr, hs⟩ := Metric.isOpen_iff.mp h x hx
      exact ⟨r, hr, fun y hy ↦ hs (mem_ball.mpr
        ((dist_comm y x) ▸ (original_le x y).trans_lt hy))⟩
    · intro h
      apply isOpen_iff_mem_nhds.mpr
      intro x hx
      obtain ⟨r, hr, hs⟩ := h x hx
      exact mem_of_superset (final_near x r hr) fun y hy ↦ hs y hy
  · exact dist_eq_zero.mp (le_antisymm ((original_le x y).trans he.le) dist_nonneg)

/-- The constructed metric retains the topology and has the prescribed distances. -/
theorem final_spec :
    (finalMetric X).toUniformSpace.toTopologicalSpace = (inferInstance : TopologicalSpace X) ∧
    ∀ x y : X, @dist X (finalMetric X).toDist x y = finalDist x y := by
  unfold finalMetric
  exact ⟨rfl, fun _ _ ↦ rfl⟩

/-- The final open ball at the chosen radius agrees with the stage cover member. -/
theorem exact_ball (n : ℕ) (i : (nextCover (stage X n) n).I) (x : X) :
    finalDist ((nextCover (stage X n) n).center i) x < radius n ↔
      x ∈ (nextCover (stage X n) n).U i := by
  constructor
  · intro h
    exact (stage_ball n i x).mp ((stage_le (n + 1) _ _).trans_lt h)
  · intro h
    exact (final_upper (n + 1) _ _).trans_lt (max_lt ((stage_ball n i x).mpr h) (radius_succ n))

/-- Members at arbitrarily fine stages form a neighborhood basis in the original metric. -/
theorem cover_basis {x : X} {U : Set X} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ n, ∃ i : (nextCover (stage X n) n).I, x ∈ (nextCover (stage X n) n).U i ∧
      (nextCover (stage X n) n).U i ⊆ U := by
  obtain ⟨r, hr, hs⟩ := Metric.isOpen_iff.mp ho x hx
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hr)
  let C := nextCover (stage X n) n
  obtain ⟨i, hi⟩ := C.covers x
  refine ⟨n, i, hi, fun y hy ↦ hs (mem_ball.mpr ?_)⟩
  have h (z : X) (hz : z ∈ C.U i) :=
    (original_le (C.center i) z).trans_lt ((exact_ball n i z).mpr hz)
  have hx' := h x hi
  have hy' := h y hy
  rw [dist_comm (C.center i) y] at hy'
  change radius n < r / 2 at hn
  linarith [dist_triangle y (C.center i) x]

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3091

