/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.AChain
public import Mathlib.Data.Matrix.Basis

/-!
# Matrix units indexed by an interval

Use natural indices through m for the standard basis in dimension
m+1. Consecutive simple coroots act by the differences of the
diagonal marks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

namespace Standard

/-- Position in the interval through m, with larger values clamped. -/
def idx (m i : ℕ) : Fin (m + 1) := ⟨min i m, Nat.lt_succ_of_le (min_le_right _ _)⟩

/-- A standard complex matrix unit. -/
def mu (m i j : ℕ) : Mat (Fin (m + 1)) := single (idx m i) (idx m j) 1

/-- The simple coroot at an adjacent pair of indices. -/
def coroot (m i : ℕ) := mu m i i - mu m (i + 1) (i + 1)

variable {m i j k l : ℕ}

theorem idx_val (hi : i ≤ m) : (idx m i).val = i := min_eq_left hi

theorem idx_fin (i : Fin (m + 1)) : idx m i.val = i :=
  Fin.ext (idx_val (Nat.le_of_lt_succ i.isLt))

theorem mu_fin (i j : Fin (m + 1)) : mu m i.val j.val = single i j 1 := by
  rw [mu, idx_fin, idx_fin]

theorem mu_adj (m i j : ℕ) : (mu m i j)ᴴ = mu m j i := by
  rw [mu, mu, conjTranspose_single, star_one]

theorem mu_mul (hj : j ≤ m) (hk : k ≤ m) :
    mu m i j * mu m k l = if j = k then mu m i l else 0 := by
  unfold mu
  split
  · next e => subst k; rw [single_mul_single_same, one_mul]
  · next e =>
    have hn : idx m j ≠ idx m k := fun h ↦ e
      ((idx_val hj).symm.trans ((congrArg Fin.val h).trans (idx_val hk)))
    rw [single_mul_single_of_ne _ _ _ _ hn]

theorem mu_bracket (hi : i ≤ m) (hj : j ≤ m) (hk : k ≤ m) (hl : l ≤ m) :
    ⁅mu m i j, mu m k l⁆ =
      (if j = k then mu m i l else 0) - (if l = i then mu m k j else 0) := by
  rw [Ring.lie_def, mu_mul hj hk, mu_mul hl hi]

theorem coroot_ne (hi : i < m) : coroot m i ≠ 0 := by
  have hn : idx m i ≠ idx m (i + 1) := by
    intro e
    have h := congrArg Fin.val e
    rw [idx_val hi.le, idx_val hi] at h
    omega
  intro e
  have he := congrArg (fun A : Mat (Fin (m + 1)) ↦ A (idx m i) (idx m i)) e
  simp [coroot, mu, hn.symm] at he

theorem coroot_mul (hi : i < m) (hj : j ≤ m) :
    coroot m i * mu m j k = mark i j • mu m j k := by
  rw [coroot, sub_mul, mu_mul hi.le hj, mu_mul hi hj]
  unfold mark
  split_ifs <;> first | omega | subst j; simp | simp

theorem mul_coroot (hi : i < m) (hk : k ≤ m) :
    mu m j k * coroot m i = mark i k • mu m j k := by
  rw [coroot, mul_sub, mu_mul hk hi.le, mu_mul hk hi]
  unfold mark
  split_ifs <;> first | omega | subst k; simp | simp

theorem coroot_mu (hi : i < m) (hj : j ≤ m) (hk : k ≤ m) :
    ⁅coroot m i, mu m j k⁆ = wt i j k • mu m j k := by
  rw [Ring.lie_def, coroot_mul hi hj, mul_coroot hi hk, wt, sub_smul]

end Standard

end TopologyByExample.MaltsevCompact.Lie
