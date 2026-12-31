/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondBasic

/-!
# Summing a null sequence in the Boolean cube

A sequence converging to zero in the cube has a continuous sum map
from the Cantor group. On any finite set of coordinates, all sums are
represented by prefix sums once the later terms vanish there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- Every coordinate is eventually zero. -/
def Null (y : ℕ → X) : Prop := ∀ j, ∃ N, ∀ i ≥ N, y i j = 0

variable {y : ℕ → X}

/-- The coordinate character obtained by summing the chosen terms. -/
def entry (y : ℕ → X) (h : Null y) (j : J) : P →ₜ+ F where
  toFun p := ∑ i ∈ Finset.range (h j).choose, p i * y i j
  map_zero' := by simp
  map_add' u v := by simp [add_mul, Finset.sum_add_distrib]
  continuous_toFun := continuous_finsetSum _ fun i _ ↦
    (continuous_of_discreteTopology (f := fun a : F ↦ a * y i j)).comp (continuous_apply i)

theorem entry_apply (h : Null y) (j : J) (N : ℕ) (hz : ∀ i ≥ N, y i j = 0) (p : P) :
    entry y h j p = ∑ i ∈ Finset.range N, p i * y i j := by
  change ∑ i ∈ Finset.range (h j).choose, p i * y i j = _
  rcases le_total (h j).choose N with hl | hl
  · exact Finset.sum_subset (Finset.range_mono hl) fun i _ hi ↦ by
      rw [(h j).choose_spec i (not_lt.mp (mt Finset.mem_range.mpr hi)), mul_zero]
  · exact (Finset.sum_subset (Finset.range_mono hl) fun i _ hi ↦ by
      rw [hz i (not_lt.mp (mt Finset.mem_range.mpr hi)), mul_zero]).symm

theorem entry_unit (h : Null y) (j : J) (n : ℕ) : entry y h j (unit n) = y n j := by
  obtain ⟨N,hN⟩ := h j
  have hn : n < max N (n+1) := lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right ..)
  rw [entry_apply h j _ (fun i hi ↦ hN i ((le_max_left N (n+1)).trans hi))]
  simp [unit, ite_mul, hn]

theorem entry_zero (h : Null y) (j : J) (hz : ∀ i, y i j = 0) (p : P) :
    entry y h j p = 0 := by
  rw [entry_apply h j 0 (fun i _ ↦ hz i)]
  simp

theorem bit (a : F) : a = 0 ∨ a = 1 := (by decide : ∀ a : F, a = 0 ∨ a = 1) a

theorem prefix_mem (h : Null y) (N : ℕ) (d : Finset J)
    (hz : ∀ i ≥ N, EqOn (y i) 0 ↑d) (p : P)
    (K : AddSubgroup X) (hk : ∀ i < N, y i ∈ K) :
    ∃ z ∈ K, EqOn (fun j ↦ entry y h j p) z ↑d := by
  refine ⟨∑ i ∈ Finset.range N, p i • y i, K.sum_mem ?_, ?_⟩
  · intro i hi
    rcases bit (p i) with he | he
    · rw [he, zero_smul]
      exact K.zero_mem
    · rw [he, one_smul]
      exact hk i (Finset.mem_range.mp hi)
  · intro j hj
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
    exact entry_apply h j N (fun i hi ↦ hz i hi hj) p

end TopologyByExample.Alpha.DiamondGroup
