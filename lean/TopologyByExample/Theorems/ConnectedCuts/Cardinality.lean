/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Sparse
public import TopologyByExample.Theorems.ConnectedCuts.Window
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# The binary size bound for a sum of indicators

Counting the symmetric difference of two sets uses the two cardinalities
and twice the cardinality of their intersection. For a subspace indicator
the intersection simply restricts the remaining indicators to a smaller
sample. This gives a uniform signed binary bound by induction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open TopologyByExample.ConnectedCuts.Dyadic

/-- Read one binary coordinate as an integer. -/
def value (a : Scalar) : ℤ := if a = 0 then 0 else 1

@[simp] theorem value_zero : value 0 = 0 := by simp [value]

@[simp] theorem value_one : value 1 = 1 := by simp [value]

theorem value_nonneg (a : Scalar) : 0 ≤ value a := by
  unfold value
  split <;> decide

namespace Window

/-- Number of nonzero entries on this finite sample. -/
def weight (W : Window) (f : Bits) : ℤ := ∑ x ∈ W.points, value (f x)

theorem weight_zero (W : Window) : W.weight 0 = 0 := by simp [weight]

theorem weight_code (W : Window) (L : Flat) :
    W.weight (code L) = ((W.cut L).points.card : ℤ) := by
  classical
  rw [weight, cut_points, ← Finset.sum_boole]
  apply Finset.sum_congr rfl
  intro x _
  rw [code_apply]
  split <;> simp

theorem weight_add (W : Window) (L : Flat) (f : Bits) :
    W.weight (code L + f) = W.weight (code L) + W.weight f -
      ((W.cut L).weight f + (W.cut L).weight f) := by
  classical
  rw [weight, weight, weight, weight, cut_points, Finset.sum_filter,
    ← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro x _
  rw [Pi.add_apply, code_apply]
  by_cases hx : x.val ∈ L
  · rcases bit_cases (f x) with h | h <;> simp [hx, h, ZModModule.add_self]
  · simp [hx]

end Window

/-- The bound for at most the given number of indicators. -/
def sizeBound : ℕ → ℕ
  | 0 => 0
  | k + 1 => 2 + sizeBound k + (sizeBound k + sizeBound k)

theorem sparse_weight {n : ℕ} {f : Bits} (hf : f ∈ pieces n) (W : Window) :
    Sparse (sizeBound n) (W.weight f) := by
  induction n generalizing f W with
  | zero =>
    rw [show f = 0 from hf, W.weight_zero]
    exact Sparse.zero
  | succ n ih =>
    obtain ⟨L, g, hg, rfl⟩ := hf
    have hc : Sparse 2 (W.weight (code L)) := by
      obtain ⟨d, hd⟩ := (W.cut L).card_points
      rw [W.weight_code, hd]
      exact (Sparse.pow d).sub (by simpa using Sparse.pow 0)
    rw [W.weight_add, sizeBound]
    have hc' := ih hg (W.cut L)
    exact (hc.add (ih hg W)).sub (hc'.add hc')

end TopologyByExample.ConnectedCuts.Boolean
