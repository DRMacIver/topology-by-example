/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxLetters
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Data.Finsupp.Single

/-!
# Tests at different levels

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

open PiNat

variable {x y : Branch} {m n : ℕ}

/-- At a higher level one recovers the whole earlier word. -/
theorem earlier (h : m ≤ n) (he : word x n = word y n) : word x m = word y m := by
  ext i
  have e := DFunLike.congr_fun he i
  rw [value, value] at e ⊢
  split_ifs at e ⊢ <;> omega

/-- Two distinct branches disagree at all high enough levels. -/
theorem separates (h : x ≠ y) : ∃ N, ∀ n ≥ N, word x n ≠ word y n := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  refine ⟨max i (max (x i) (y i)) + 1, fun n hn he ↦ ?_⟩
  have e := DFunLike.congr_fun he i
  rw [value, value, ite_eq_left (show i < n ∧ x i < n by omega),
    ite_eq_left (show i < n ∧ y i < n by omega)] at e
  exact hi (Nat.succ.inj e)

/-- Reading a single level depends continuously on the branch. -/
theorem continuous_word (n : ℕ) (t : TopologicalSpace Word) :
    @Continuous Branch Word _ t (fun x ↦ word x n) := by
  let := t
  refine continuous_iff_continuousAt.mpr fun x ↦ ContinuousAt.congr
    (f := fun _ ↦ word x n) continuousAt_const ?_
  filter_upwards [(isOpen_cylinder (fun _ ↦ ℕ) x n).mem_nhds (self_mem_cylinder _ _)] with y hy
  exact (word_eq (mem_cylinder_iff.mp hy)).symm

/-- A marker carrying no successful test at level n. -/
def blank (n : ℕ) : Word := Finsupp.single n 1

theorem never (n : ℕ) (x : Branch) : blank n ≠ word x n := by
  intro he
  have h := DFunLike.congr_fun he n
  simp [blank, value] at h

end TopologyByExample.BranchBox
