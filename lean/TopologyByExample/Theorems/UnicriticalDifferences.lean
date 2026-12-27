/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnicriticalDegrees
public import TopologyByExample.Theorems.MonicPowerDifference
import Mathlib.Algebra.Polynomial.Degree.Domain

/-!
# Growth of differences along unicritical families

After the first step, the leading coefficient of a nonzero
difference grows by a factor equal to the dynamical degree at
each iteration. Equality at both of the first two steps forces
identical data.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Polynomial

namespace TopologyByExample.Unicritical.HasMonicGrowth

variable {R : Type*} [CommRing R] [IsDomain R] [CharZero R]
  {d : ℕ} {P Q A B : R[X]}

/-- The first two polynomial iterates determine the parameter
and the monic starting polynomial of a fixed degree. -/
theorem eq_of_first_two_eq (hp : HasMonicGrowth d P A) (hq : HasMonicGrowth d Q B)
    (he : A.natDegree = B.natDegree)
    (h₁ : orbitPoly d P A 1 = orbitPoly d Q B 1)
    (h₂ : orbitPoly d P A 2 = orbitPoly d Q B 2) : P = Q ∧ A = B := by
  change orbitPoly d P A 1 ^ d + P = orbitPoly d Q B 1 ^ d + Q at h₂
  rw [h₁] at h₂
  have hPQ := add_left_cancel h₂
  subst Q
  change A ^ d + P = B ^ d + P at h₁
  have hdp := zero_lt_one.trans hp.one_lt
  have hd : (d : R) ≠ 0 := Nat.cast_ne_zero.mpr hdp.ne'
  have h := leadingCoeff_sub_pow_of_monic hp.monic hq.monic he hd
  rw [add_right_cancel h₁, sub_self, leadingCoeff_zero] at h
  exact ⟨rfl, sub_eq_zero.mp (leadingCoeff_eq_zero.mp ((mul_eq_zero.mp h.symm).resolve_left hd))⟩

/-- After time one a nonzero difference has its leading
coefficient multiplied by the dynamical degree at the next step. -/
theorem leadingCoeff_difference_succ (hp : HasMonicGrowth d P A) (hq : HasMonicGrowth d Q B)
    (he : A.natDegree = B.natDegree) {n : ℕ} (hn : 1 ≤ n)
    (hne : orbitPoly d P A n ≠ orbitPoly d Q B n) :
    (orbitPoly d P A (n + 1) - orbitPoly d Q B (n + 1)).leadingCoeff =
      d * (orbitPoly d P A n - orbitPoly d Q B n).leadingCoeff := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hn)
  let F := orbitPoly d P A (k + 1)
  let G := orbitPoly d Q B (k + 1)
  have hf : F.Monic := (hp.monic_degree _).1
  have hg : G.Monic := (hq.monic_degree _).1
  have hfg : F.natDegree = G.natDegree := by
    unfold F G
    rw [(hp.monic_degree _).2, (hq.monic_degree _).2, he]
  have hd : (d : R) ≠ 0 := Nat.cast_ne_zero.mpr (zero_lt_one.trans hp.one_lt).ne'
  obtain ⟨hdeg, hl⟩ := degree_powerDifferenceFactor hf hg hfg hd
  have hfac : powerDifferenceFactor F G d ≠ 0 := by
    rw [← leadingCoeff_ne_zero, hl]
    exact hd
  have hb : (P - Q).natDegree < F.natDegree :=
    (natDegree_sub_le _ _).trans_lt (max_lt (hp.lt_degree_succ k)
      ((hq.lt_degree_succ k).trans_eq hfg.symm))
  have hlt : (P - Q).natDegree < (F ^ d - G ^ d).natDegree := by
    rw [← powerDifferenceFactor_mul, natDegree_mul hfac (sub_ne_zero.mpr hne), hdeg]
    exact hb.trans_le ((Nat.le_mul_of_pos_right _ (Nat.sub_pos_of_lt hp.one_lt)).trans
      (Nat.le_add_right _ _))
  change (F ^ d + P - (G ^ d + Q)).leadingCoeff = d * (F - G).leadingCoeff
  rw [show F ^ d + P - (G ^ d + Q) = F ^ d - G ^ d + (P - Q) by ring,
    leadingCoeff_add_of_degree_lt' (degree_lt_degree hlt)]
  exact leadingCoeff_sub_pow_of_monic hf hg hfg hd

/-- A difference present at a positive time persists with
a prescribed geometric factor at all later times. -/
theorem leadingCoeff_difference_add (hp : HasMonicGrowth d P A) (hq : HasMonicGrowth d Q B)
    (he : A.natDegree = B.natDegree) {k : ℕ} (hk : 1 ≤ k)
    (hne : orbitPoly d P A k ≠ orbitPoly d Q B k) (n : ℕ) :
    (orbitPoly d P A (k + n) - orbitPoly d Q B (k + n)).leadingCoeff =
      (d : R) ^ n * (orbitPoly d P A k - orbitPoly d Q B k).leadingCoeff := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hd : (d : R) ≠ 0 := Nat.cast_ne_zero.mpr (zero_lt_one.trans hp.one_lt).ne'
    have hn : orbitPoly d P A (k + n) ≠ orbitPoly d Q B (k + n) := by
      apply sub_ne_zero.mp
      apply leadingCoeff_ne_zero.mp
      rw [ih]
      exact mul_ne_zero (pow_ne_zero _ hd) (leadingCoeff_ne_zero.mpr (sub_ne_zero.mpr hne))
    rw [← Nat.add_assoc, hp.leadingCoeff_difference_succ hq he (by omega) hn,
      ih, pow_succ', mul_assoc]

end TopologyByExample.Unicritical.HasMonicGrowth
