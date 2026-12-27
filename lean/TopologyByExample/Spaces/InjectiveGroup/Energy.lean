/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Cylinder
import Mathlib.Algebra.BigOperators.Intervals

/-!
# The energy of a vertical refinement

Successive decreases of the global mean squared error are nonnegative.
Their tails are precisely the remaining squared errors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

namespace Cylinder

variable {B : Base}

/-- Global squared error remaining after level `n`. -/
def residual (f : Cylinder B) (n : ℕ) : ℝ := B.mean fun u ↦ error (f.row u) n

theorem residual_mem (f : Cylinder B) (n : ℕ) : f.residual n ∈ Icc 0 1 :=
  B.mean.bounds _ _ _ fun u ↦ error_mem (f.row_mem u) n

theorem residual_zero (f : Cylinder B) {n : ℕ} (h : f.length ≤ n) : f.residual n = 0 := by
  unfold residual
  rw [← B.mean.const 0]
  exact B.mean.congr fun u ↦ error_zero ((f.row_prefix u).mono h)

theorem residual_anti (f : Cylinder B) : Antitone f.residual :=
  fun i j hij ↦ B.mean.mono (a := 0) (b := 1)
    (fun u ↦ (error_mem (f.row_mem u) j).1) (fun u ↦ (error_mem (f.row_mem u) i).2)
    fun u ↦ error_anti (f.row_mem u) (f.row_prefix u) hij

/-- Energy gained by revealing vertical coordinate `n`. -/
def energy (f : Cylinder B) (n : ℕ) : ℝ := f.residual n - f.residual (n + 1)

/-- The increment at a sample point. -/
def delta (f : Cylinder B) (n : ℕ) (x : B.X × Stream) : ℝ := increment (f.row x.1) n x.2

theorem delta_mem (f : Cylinder B) (n : ℕ) (x : B.X × Stream) : f.delta n x ^ 2 ∈ Icc 0 1 :=
  increment_bound (f.row_mem _) _ _

theorem energy_eq (f : Cylinder B) (n : ℕ) :
    f.energy n = B.total (fun x ↦ f.delta n x ^ 2) := by
  rw [energy, residual, residual, ← B.mean.sub, Base.total, Mean.prod_eval]
  exact B.mean.congr fun u ↦ error_step (f.row_prefix u) n

theorem energy_mem (f : Cylinder B) (n : ℕ) : f.energy n ∈ Icc 0 1 := by
  rw [energy_eq]
  exact B.total.bounds _ _ _ (f.delta_mem n)

theorem energy_zero (f : Cylinder B) {n : ℕ} (h : f.length ≤ n) : f.energy n = 0 := by
  rw [energy, residual_zero _ h, residual_zero _ (h.trans (Nat.le_succ n)), sub_self]

theorem energy_sum (f : Cylinder B) (n : ℕ) :
    ∑ i ∈ Finset.range n, f.energy i = f.residual 0 - f.residual n :=
  Finset.sum_range_sub' f.residual n

theorem energy_sum_le (f : Cylinder B) (n : ℕ) : ∑ i ∈ Finset.range n, f.energy i ≤ 1 := by
  rw [energy_sum]
  exact (sub_le_self _ (f.residual_mem n).1).trans (f.residual_mem 0).2

theorem energy_tail (f : Cylinder B) {n : ℕ} (hn : n ≤ f.length) :
    ∑ i ∈ Finset.range f.length, (if n ≤ i then f.energy i else 0) = f.residual n := by
  rw [← Finset.sum_filter]
  have he : (Finset.range f.length).filter (fun i ↦ n ≤ i) = Finset.Ico n f.length := by
    ext i
    simp [and_comm]
  rw [he, Finset.sum_Ico_eq_sub _ hn, energy_sum, energy_sum, f.residual_zero le_rfl]
  ring

end Cylinder
end
end TopologyByExample.InjectiveGroup
