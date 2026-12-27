/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.MatrixAction

/-!
# Integral diagonal periods in a chain action

A traceless integral diagonal is a sum of integer multiples of
differences of diagonal units. These differences telescope into
standard coroots, whose images commute and have unit periods.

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

theorem diagonal_commute (m i j : ℕ) : Commute (mu m i i) (mu m j j) := by
  unfold mu
  by_cases he : idx m i = idx m j
  · rw [he]
  change _ * _ = _ * _
  rw [single_mul_single_of_ne _ _ _ _ he, single_mul_single_of_ne _ _ _ _ (Ne.symm he)]

theorem coroot_commute (m i j : ℕ) : Commute (coroot m i) (coroot m j) := by
  unfold coroot
  exact ((diagonal_commute _ _ _).sub_right (diagonal_commute _ _ _)).sub_left
    ((diagonal_commute _ _ _).sub_right (diagonal_commute _ _ _))

theorem diagonal_expansion {m : ℕ} (d : Fin (m + 1) → ℂ) (hd : ∑ i, d i = 0) :
    Matrix.diagonal d = ∑ i, d i • (mu m i.val i.val - mu m 0 0) := by
  simp only [smul_sub, Finset.sum_sub_distrib,← Finset.sum_smul, hd, zero_smul, sub_zero,
    mu_fin, Matrix.smul_single, smul_eq_mul, mul_one, sum_single_eq_diagonal]

end Standard

namespace Action

open Standard

variable {S : Closed ι} {m : ℕ} (R : Action S m)

theorem period_sum {J : Type} (s : Finset J) (f : J → Mat (Fin (m + 1)))
    (hc : ∀ i j, Commute (f i) (f j))
    (hp : ∀ i ∈ s, rotation (R.ρ (f i)) = 1) :
    rotation (R.ρ (∑ i ∈ s, f i)) = 1 := by
  classical
  induction s using Finset.induction_on with
  | empty => rw [Finset.sum_empty, map_zero, rotation_zero]
  | @insert i s hi ih =>
    rw [Finset.sum_insert hi, R.add (Commute.sum_right s f _ (fun j _ ↦ hc i j)),
      hp i (Finset.mem_insert_self _ _), one_mul]
    exact ih (fun j hj ↦ hp j (Finset.mem_insert_of_mem hj))

theorem period_difference (i : Fin (m + 1)) :
    rotation (R.ρ (mu m i.val i.val - mu m 0 0)) = 1 := by
  have he := R.period_sum (Finset.range i.val) (coroot m) (coroot_commute m)
    (fun j hj ↦ R.integral j (by have := Finset.mem_range.mp hj; omega))
  rw [difference, map_neg]
  have h := rotation_neg (R.ρ (∑ j ∈ Finset.range i.val, coroot m j))
  rwa [he, one_mul] at h

theorem period_diagonal (d : Fin (m + 1) → ℂ)
    (hd : ∑ i, d i = 0) (hi : ∀ i, ∃ n : ℤ, d i = n) :
    rotation (R.ρ (Matrix.diagonal d)) = 1 := by
  rw [diagonal_expansion d hd]
  apply R.period_sum
  · intro i j
    apply Commute.smul_left
    apply Commute.smul_right
    exact ((diagonal_commute _ _ _).sub_right (diagonal_commute _ _ _)).sub_left
      ((diagonal_commute _ _ _).sub_right (diagonal_commute _ _ _))
  · intro i _
    obtain ⟨n, hn⟩ := hi i
    rw [map_smul, hn,← Complex.ofReal_intCast,← real_smul]
    exact rotation_period (R.period_difference i) n

end Action

end TopologyByExample.MaltsevCompact.Lie
