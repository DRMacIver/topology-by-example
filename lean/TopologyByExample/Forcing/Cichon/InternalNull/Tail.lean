/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Localization.Kernel
public import TopologyByExample.Forcing.Cichon.Diagram.Clopens

/-!
# Closed sets of large measure avoiding a clopen limsup

Delete a late tail of the selected clopens. Taking out empty clopens
before the threshold lets the same kernel operation work at every
required accuracy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection.NullTrees

open Preparation Preparation.Random Cichon.Localization MeasureTheory

theorem exists_empty (n : ℕ) : ∃ i, region (piece n i).val = ∅ :=
  exists_piece _ _ isClopen_empty (by simp)

theorem exists_start (k : ℕ) : ∃ N, cost N ≤ 1 / ((k : ℝ) + 1) := by
  obtain ⟨N, _, h⟩ := exists_threshold 0 1 (show 0 < 1 / ((k : ℝ) + 1) by positivity)
  norm_num at h
  exact ⟨N, by rw [one_div]; linarith only [cost_pos N, h]⟩

/-- A starting position for the tail at the kth accuracy. -/
def start (k : ℕ) : ℕ := (exists_start k).choose

/-- Replace the initial segment by empty pieces. -/
def trim (z : ℕ → ℕ) (k n : ℕ) : ℕ := if n < start k then (exists_empty n).choose else z n

/-- The closed set of points avoiding the selected tail. -/
def kept (z : ℕ → ℕ) (k : ℕ) : Set Bits := kernel (trim z k)

theorem kept_bound (z : ℕ → ℕ) (k : ℕ) :
    1 - 1 / ((k : ℝ) + 1) ≤ μ.real (kept z k) := by
  rw [kept, ← Set.inter_univ (kernel _), kernel_bound_iff _ isClopen_univ]
  intro m
  rw [Set.inter_univ, probReal_compl_eq_one_sub (strip_clopen _ _ _).isOpen.measurableSet]
  have hs : strip (trim z k) 2 (m + 2) ⊆ strip z (start k) (m + 2 + start k) := by
    intro x hx
    obtain ⟨n, hn, he⟩ := Set.mem_iUnion₂.mp hx
    have hl := (Finset.mem_Ico.mp hn).2
    by_cases h : n < start k
    · rw [trim, ite_eq_left h, (exists_empty n).choose_spec] at he
      exact he.elim
    · rw [trim, ite_eq_right h] at he
      exact Set.mem_iUnion₂.mpr ⟨n, Finset.mem_Ico.mpr ⟨le_of_not_gt h, by omega⟩, he⟩
  exact sub_le_sub_left ((measureReal_mono hs).trans ((strip_bound _ (by omega)).trans
    (exists_start k).choose_spec)) _

theorem kept_disjoint (z : ℕ → ℕ) (k n : ℕ) (hn : max 2 (start k) ≤ n) :
    Disjoint (kept z k) (region (piece n (z n)).val) := by
  refine Set.disjoint_left.mpr fun x hx he => ?_
  have hm := Set.mem_iInter.mp hx n
  apply hm
  refine Set.mem_iUnion₂.mpr ⟨n, Finset.mem_Ico.mpr ⟨by omega, by omega⟩, ?_⟩
  rwa [trim, ite_eq_right (show ¬n < start k by omega)]

end TopologyByExample.Forcing.Reflection.NullTrees
