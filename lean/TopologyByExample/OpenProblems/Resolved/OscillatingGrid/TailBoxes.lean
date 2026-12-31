/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.OscillatingGrid.Grid

/-!
# Clopen neighborhoods by tail constraints

A sequence staying in an open interval from a fixed position on must have its limit
strictly inside the interval by oscillation. This makes the tail constraint open. It
is also closed by local constancy of individual coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.OscillatingGrid

open TopologicalSpace

open scoped _root_.OnePoint

/-- Each finite position is locally constant. -/
theorem fixed (x : Path) (n : ℕ) : ∀ᶠ y in 𝓝 x, y.val n = x.val n := by
  filter_upwards [Metric.ball_mem_nhds x (one_div_pos.mpr (weight_pos n))] with y hy
  exact Classical.byContradiction fun h => (gap y x n h).not_gt hy

/-- A finite prefix is locally constant. -/
theorem prefix_fixed (x : Path) (n : ℕ) :
    ∀ᶠ y in 𝓝 x, ∀ i < n, y.val i = x.val i :=
  (eventually_all_finite (finite_Iio n)).mpr fun i _ => fixed x i

/-- Fix the early terms and confine the rest to a common interval. -/
def Box (x : Path) (n : ℕ) (r : ℝ) : Set Path :=
  {y | (∀ i : ℕ, i < n → y.val i = x.val i) ∧
    ∀ i : ℕ, n ≤ i → dist (y.val i) (value x) < r}

variable {x y : Path} {n : ℕ} {r : ℝ}

/-- The limit cannot be an endpoint of the interval. -/
theorem limit_in_box (h : y ∈ Box x n r) : dist (value y) (value x) < r := by
  obtain ⟨⟨i, hi, hl⟩, ⟨j, hj, hu⟩⟩ := y.property.2 n
  change y.val i < value y at hl
  change value y < y.val j at hu
  have h₁ := h.2 i hi
  have h₂ := h.2 j hj
  rw [Real.dist_eq, abs_lt] at h₁ h₂ ⊢
  constructor <;> linarith

/-- All of the constraints are closed. -/
theorem box_closed (x : Path) (n : ℕ) (r : ℝ) : IsClosed (Box x n r) := by
  refine isClosed_of_closure_subset fun y h => ?_
  have ht (i : ℕ) : ∃ z ∈ Box x n r, z.val i = y.val i := by
    obtain ⟨z, hz, h'⟩ := mem_closure_iff_nhds.mp h _ (fixed y i)
    exact ⟨z, h', hz⟩
  constructor
  · intro i hi
    obtain ⟨z, hz, he⟩ := ht i
    exact he.symm.trans (hz.1 i hi)
  · intro i hi
    obtain ⟨z, hz, he⟩ := ht i
    rw [← he]
    exact hz.2 i hi

/-- Later terms stay uniformly away from the interval endpoints. -/
theorem box_open (x : Path) (n : ℕ) (r : ℝ) : IsOpen (Box x n r) := by
  refine isOpen_iff_mem_nhds.mpr fun y h => ?_
  let δ := (r - dist (value y) (value x)) / 2
  have hd : 0 < δ := half_pos (sub_pos.mpr (limit_in_box h))
  obtain ⟨m, hm⟩ := eventually_atTop.mp
    ((converge y).eventually (Metric.ball_mem_nhds _ hd))
  filter_upwards [prefix_fixed y (max n m), Metric.ball_mem_nhds y hd] with z hz hzy
  refine ⟨fun i hi => (hz _ (hi.trans_le (le_max_left _ _))).trans (h.1 i hi), ?_⟩
  intro i hi
  by_cases hg : i < max n m
  · rw [hz i hg]
    exact h.2 i hi
  have h₁ : dist (z.val i) (y.val i) < δ :=
    (ContinuousMap.dist_apply_le_dist (i : OnePoint ℕ) (f := z.val) (g := y.val)).trans_lt hzy
  have h₂ : dist (y.val i) (value y) < δ := hm i ((le_max_right _ _).trans (le_of_not_gt hg))
  dsimp [δ] at h₁ h₂
  linarith [dist_triangle (z.val i) (y.val i) (value x),
    dist_triangle (y.val i) (value y) (value x)]

/-- The boxes form a clopen basis. -/
theorem clopen_basis (x : Path) (U : Set Path) (h : U ∈ 𝓝 x) :
    ∃ V : Set Path, IsClopen V ∧ x ∈ V ∧ V ⊆ U := by
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp h
  have h₀ : 0 < r / 3 := by positivity
  obtain ⟨n, hn⟩ := eventually_atTop.mp
    ((converge x).eventually (Metric.ball_mem_nhds _ h₀))
  have hx : x ∈ Box x n (r / 3) := ⟨fun _ _ => rfl, hn⟩
  refine ⟨_, ⟨box_closed _ _ _, box_open _ _ _⟩, hx, fun y hy => hs ?_⟩
  change dist y.val x.val < r
  refine lt_of_le_of_lt ((ContinuousMap.dist_le (C := 2 * (r / 3)) (by positivity)).mpr ?_)
    (by linarith)
  intro p
  induction p using OnePoint.rec with
  | infty =>
    change dist (value y) (value x) ≤ _
    exact (limit_in_box hy).le.trans (by linarith)
  | coe i =>
    rcases lt_or_ge i n with hi | hi
    · rw [hy.1 _ hi, dist_self]
      positivity
    · have h₁ : dist (x.val i) (value x) < r / 3 := hn i hi
      have h₂ := hy.2 i hi
      linarith [dist_triangle_right (y.val i) (x.val i) (value x)]

end TopologyByExample.OpenProblems.Resolved.OscillatingGrid
