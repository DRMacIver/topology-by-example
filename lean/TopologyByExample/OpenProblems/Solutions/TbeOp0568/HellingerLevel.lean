/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0568.TV
public import TopologyByExample.OpenProblems.Solutions.TbeOp0568.Finite
public import Mathlib.Analysis.Real.Sqrt

/-!
# Block inequality for Hellinger and variation distances

Following the square-root embedding in Wang’s comparison of benchmark
equivalence relations, apply the scalar block estimate to each coordinate of
the square-root densities. Both estimates can be made at finite cylinder levels.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

open MeasureTheory Finset
open scoped BigOperators

private def hd (k : ℕ) (μ ν : CantorProbMeasure) : ℝ :=
  ∑ s : Fin k → Bool, (√(μ.val (List.ofFn s)) - √(ν.val (List.ofFn s))) ^ 2

private theorem hd_le (k : ℕ) (μ ν : CantorProbMeasure) : hd k μ ν ≤ tv μ ν := by
  refine le_trans (Finset.sum_le_sum fun s _ => ?_) (tvk_le k μ ν)
  let x := μ.val (List.ofFn s)
  let y := ν.val (List.ofFn s)
  change (√x - √y) ^ 2 ≤ |x - y|
  have hx : (√x) ^ 2 = x := Real.sq_sqrt (μ.property.1 _)
  have hy : (√y) ^ 2 = y := Real.sq_sqrt (ν.property.1 _)
  rcases le_total (√x) (√y) with h | h
  · nlinarith [neg_le_abs (x - y), mul_le_mul_of_nonneg_left h (Real.sqrt_nonneg x)]
  · nlinarith [le_abs_self (x - y), mul_le_mul_of_nonneg_left h (Real.sqrt_nonneg y)]

private theorem tvk_sq (k : ℕ) (μ ν : CantorProbMeasure) :
    (tvk k μ ν) ^ 2 ≤ 4 * hd k μ ν := by
  let a := fun s : Fin k → Bool => √(μ.val (List.ofFn s))
  let b := fun s : Fin k → Bool => √(ν.val (List.ofFn s))
  have ha (s) : a s ^ 2 = μ.val (List.ofFn s) := Real.sq_sqrt (μ.property.1 _)
  have hb (s) : b s ^ 2 = ν.val (List.ofFn s) := Real.sq_sqrt (ν.property.1 _)
  have he : tvk k μ ν = ∑ s, (a s + b s) * |a s - b s| := by
    refine sum_congr rfl fun s _ => ?_
    rw [← ha s, ← hb s, sq_sub_sq, abs_mul, abs_of_nonneg (a := a s + b s)]
    exact add_nonneg (Real.sqrt_nonneg _) (Real.sqrt_nonneg _)
  have hs : (∑ s, (a s + b s) ^ 2) ≤ 4 := by
    calc
      _ ≤ ∑ s : Fin k → Bool, 2 * (μ.val (List.ofFn s) + ν.val (List.ofFn s)) := by
        refine sum_le_sum fun s _ => ?_
        nlinarith [sq_nonneg (a s - b s), ha s, hb s]
      _ = 4 := by rw [← mul_sum, sum_add_distrib, level_sum, level_sum]; norm_num
  rw [he]
  have h := sum_mul_sq_le_sq_mul_sq univ (fun s => a s + b s) (fun s => |a s - b s|)
  simp only [sq_abs] at h
  exact h.trans (mul_le_mul_of_nonneg_right hs (sum_nonneg fun _ _ => sq_nonneg _))

/-- Average variation bound on one block at finite cylinder level. -/
theorem tvk_block {m : ℕ} [NeZero m] (hm : Even m) (f : Block m → CantorProbMeasure)
    (k : ℕ) :
    (𝔼 j : Fin (m ^ 2), 𝔼 x, (tvk k (f x) (f (x + half j))) ^ 2) ≤
      10 * (𝔼 u : Bits m, 𝔼 v : Bits m, 𝔼 x, tv (f (x + basic u)) (f (x + basic v))) := by
  have h : (𝔼 j : Fin (m ^ 2), 𝔼 x, hd k (f x) (f (x + half j))) ≤
      (5 / 2 : ℝ) * (𝔼 u : Bits m, 𝔼 v : Bits m, 𝔼 x,
        hd k (f (x + basic u)) (f (x + basic v))) := by
    unfold hd
    simp_rw [expect_sum_comm]
    rw [mul_sum]
    exact sum_le_sum fun s _ => block_bound hm (fun x => √((f x).val (List.ofFn s)))
  have h1 : (𝔼 j : Fin (m ^ 2), 𝔼 x, (tvk k (f x) (f (x + half j))) ^ 2) ≤
      𝔼 j : Fin (m ^ 2), 𝔼 x, 4 * hd k (f x) (f (x + half j)) :=
    expect_le_expect fun _ _ => expect_le_expect fun _ _ => tvk_sq _ _ _
  simp_rw [← mul_expect] at h1
  have h2 : (𝔼 u : Bits m, 𝔼 v : Bits m, 𝔼 x,
      hd k (f (x + basic u)) (f (x + basic v))) ≤
      𝔼 u : Bits m, 𝔼 v : Bits m, 𝔼 x, tv (f (x + basic u)) (f (x + basic v)) :=
    expect_le_expect fun _ _ =>
      expect_le_expect fun _ _ => expect_le_expect fun _ _ => hd_le _ _ _
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp0568
