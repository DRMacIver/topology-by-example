/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveStages
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith

/-!
# Geometric bounds for the tail of a matching sequence

At every stage the remaining increments have a geometric majorant
with sum equal to the allowance at that stage. Their analytic sums
give the same limit, regardless of the starting stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open BernsteinGroup JonesGraph

namespace Stage

variable {D E : Set Plane} {s : ℕ → Stage D E} {g : ℕ → ℝ → ℝ}

theorem geometric (h : ∀ n, Next (s n) (s (n + 1))) (n i : ℕ) :
    (s (i + n)).τ ≤ (1 / 2) ^ i * (s n).τ := by
  induction i with
  | zero => simp
  | succ i ih =>
    rw [Nat.succ_add, pow_succ, mul_right_comm]
    exact (h (i + n)).half.trans (by linarith)

theorem vanishes (h : ∀ n, Next (s n) (s (n + 1))) :
    Tendsto (fun n ↦ (s n).τ) atTop (𝓝 0) := by
  have ht := (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 : ℝ) / 2)
    (by norm_num) (by norm_num)).mul_const (s 0).τ
  rw [zero_mul] at ht
  exact squeeze_zero (fun n ↦ (s n).positive.le) (geometric h 0) ht

theorem tail (h : ∀ n, Next (s n) (s (n + 1)))
    (hg : ∀ n, Bound ((s n).τ / 2) (fun x ↦ g (n + 1) x - g n x)) (n : ℕ) :
    ∃ u, Bound (s n).τ u ∧ ∀ x, Tendsto (fun i ↦ g i x) atTop (𝓝 (g n x + u x)) := by
  let c (i : ℕ) := (1 / 2 : ℝ) ^ i * ((s n).τ / 2)
  let v (i : ℕ) (x : ℝ) := g (i + 1 + n) x - g (i + n) x
  have hv (i) : Bound (c i) (v i) := by
    unfold v
    rw [Nat.add_right_comm]
    apply (hg (i + n)).mono
    unfold c
    linarith [geometric h n i]
  have hc : HasSum c (s n).τ := by
    have hu := (hasSum_geometric_of_lt_one (r := 1 / 2) (by norm_num) (by norm_num)).mul_right
      ((s n).τ / 2)
    convert hu using 1
    ring
  refine ⟨_, Bound.tsum hv hc, fun x ↦ ?_⟩
  have ht := (Bound.summable hv hc.summable x).hasSum.tendsto_sum_nat
  apply (tendsto_add_atTop_iff_nat n).mp
  refine (ht.const_add (g n x)).congr fun i ↦ ?_
  change g n x + ∑ j ∈ Finset.range i, (g (j + 1 + n) x - g (j + n) x) = g (i + n) x
  rw [Finset.sum_range_sub (fun j ↦ g (j + n) x), zero_add, add_sub_cancel]

theorem all_tails (h : ∀ n, Next (s n) (s (n + 1)))
    (hg : ∀ n, Bound ((s n).τ / 2) (fun x ↦ g (n + 1) x - g n x)) :
    ∃ u, Bound (s 0).τ u ∧ ∀ n, Bound (s n).τ (fun x ↦ g 0 x + u x - g n x) := by
  obtain ⟨u, hu, ht⟩ := tail h hg 0
  refine ⟨u, hu, fun n ↦ ?_⟩
  obtain ⟨v, hv, hv'⟩ := tail h hg n
  have he (x) : g 0 x + u x - g n x = v x := by
    rw [tendsto_nhds_unique (ht x) (hv' x), add_sub_cancel_left]
  simpa only [he] using hv

end Stage

end TopologyByExample.JonesAdditive
