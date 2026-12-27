/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.HolderAtoms
public import Mathlib.Data.Nat.Pairing
import Mathlib.Analysis.PSeries
import Mathlib.Topology.Algebra.InfiniteSum.Module

/-!
# Blocks of evaluation differences

Given a sequence of points, place any prescribed finite initial segment of
the corresponding evaluation differences in fresh coordinates at each stage.
All blocks have norm at most one. Summing the blocks with weights 1/n² gives
a single vector recording all stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Banach.HolderAtoms

variable {G : Type*} [Group G] [MetricSpace G]

/-- Read one coordinate of a vector of the closed span. -/
def coordinate (i : OnePoint ℕ) : space G →L[ℝ] Values G :=
  (ContinuousMap.evalCLM ℝ i).comp (space G).subtypeL

/-- A block of generators in disjoint coordinates. -/
def block (a : ℕ → G) (n k : ℕ) : space G :=
  ∑ j ∈ Finset.range (k + 1), point (Nat.pair n j) (a j)

/-- The coordinate in row m and column j. -/
theorem coordinate_block (a : ℕ → G) (n k m j : ℕ) :
    coordinate (Nat.pair m j) (block a n k) = if m = n ∧ j ≤ k then delta (a j) else 0 := by
  rw [block, map_sum]
  change ∑ i ∈ Finset.range (k + 1), atom (Nat.pair n i) (a i) (Nat.pair m j) = _
  by_cases h : m = n
  · simp [atom_apply, h, Finset.sum_ite_eq]
  · simp [atom_apply, h]

/-- Even arbitrarily long blocks have norm at most one. -/
theorem norm_block_le (a : ℕ → G) (n k : ℕ) : ‖block a n k‖ ≤ 1 := by
  refine (ContinuousMap.norm_le (block a n k).val zero_le_one).mpr fun i ↦ ?_
  change ‖coordinate i (block a n k)‖ ≤ 1
  induction i using OnePoint.rec with
  | infty =>
    rw [block, map_sum]
    change ‖∑ j ∈ Finset.range (k + 1), atom (Nat.pair n j) (a j) OnePoint.infty‖ ≤ 1
    simp [atom_infty]
  | coe i =>
    rw [← Nat.pair_unpair i, coordinate_block]
    split
    · exact norm_delta_le _
    · simp

/-- The space contains a vector recording any prescribed finite number of
the first evaluations at stage n, weighted by 1/n². -/
theorem exists_weighted_blocks (a : ℕ → G) (k : ℕ → ℕ) :
    ∃ x : space G, ∀ n j, j ≤ k n →
      coordinate (Nat.pair n j) x = ((n : ℝ) ^ 2)⁻¹ • delta (a j) := by
  have := completeSpace G
  let b (n : ℕ) := ((n : ℝ) ^ 2)⁻¹ • block a n (k n)
  have hs : Summable b := by
    refine Summable.of_norm_bounded (Real.summable_nat_pow_inv.mpr (by decide : 1 < 2)) ?_
    intro n
    rw [show b n = _ from rfl, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    exact mul_le_of_le_one_right (by positivity) (norm_block_le _ _ _)
  refine ⟨∑' n, b n, fun n j hj ↦ ?_⟩
  rw [(coordinate (Nat.pair n j)).map_tsum hs, tsum_eq_single n]
  · simp [b, coordinate_block, hj]
  · intro m hm
    simp [b, coordinate_block, Ne.symm hm]

end TopologyByExample.Banach.HolderAtoms
