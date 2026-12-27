/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Algebra.MatrixExponential
public import Mathlib.Analysis.Matrix.Normed
public import Mathlib.Analysis.SpecialFunctions.Exponential
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Closed groups of unitary matrices

A closed group is recorded as a set of complex square matrices. The
adjoint is the inverse. We work in the ambient real normed space with
the Frobenius norm.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

/-- Ambient complex matrices, always with the full square index type. -/
abbrev Mat (ι : Type) := Matrix ι ι ℂ

/-- A closed subgroup of a unitary matrix group, in matrix coordinates. -/
structure Closed (ι : Type) [Fintype ι] [DecidableEq ι] where
  /-- The set of matrices in the group. -/
  carrier : Set (Mat ι)
  isClosed : IsClosed carrier
  one : 1 ∈ carrier
  mul : ∀ {g h}, g ∈ carrier → h ∈ carrier → g * h ∈ carrier
  adj : ∀ {g}, g ∈ carrier → gᴴ ∈ carrier
  left : ∀ {g}, g ∈ carrier → gᴴ * g = 1
  right : ∀ {g}, g ∈ carrier → g * gᴴ = 1

instance : Membership (Mat ι) (Closed ι) := ⟨fun S g ↦ g ∈ S.carrier⟩

theorem exp_mul_neg (X : Mat ι) : exp X * exp (-X) = 1 := by
  rw [← Matrix.exp_add_of_commute X (-X) ((Commute.refl X).neg_right),add_neg_cancel,exp_zero]

theorem exp_neg_mul (X : Mat ι) : exp (-X) * exp X = 1 := by
  simpa only [neg_neg] using exp_mul_neg (-X)

theorem continuous_matrix_exp : Continuous (exp : Mat ι → Mat ι) :=
  NormedSpace.exp_continuous

theorem curve_deriv (X : Mat ι) : HasDerivAt (fun t : ℝ ↦ exp (t • X)) X 0 := by
  simpa using! hasDerivAt_exp_smul_const X (0 : ℝ)

namespace Closed

variable (S : Closed ι)

theorem pow {g : Mat ι} (h : g ∈ S) (n : ℕ) : g ^ n ∈ S := by
  induction n with
  | zero => rw [pow_zero]; exact S.one
  | succ n ih => rw [pow_succ]; exact S.mul ih h

theorem adj_exp {X : Mat ι} (h : exp X ∈ S) : (exp X)ᴴ = exp (-X) := by
  calc
    _ = (exp X)ᴴ * (exp X * exp (-X)) := by rw [exp_mul_neg,mul_one]
    _ = _ := by rw [← mul_assoc,S.left h,one_mul]

theorem exp_neg_mem {X : Mat ι} (h : exp X ∈ S) : exp (-X) ∈ S := by
  rw [← S.adj_exp h]
  exact S.adj h

theorem exp_int {X : Mat ι} (h : exp X ∈ S) (m : ℤ) : exp ((m : ℝ) • X) ∈ S := by
  rw [Int.cast_smul_eq_zsmul]
  cases m with
  | ofNat n =>
    rw [Int.ofNat_eq_natCast, natCast_zsmul, Matrix.exp_nsmul]
    exact S.pow h n
  | negSucc n =>
    rw [Int.negSucc_eq, neg_smul, ← Nat.cast_succ, natCast_zsmul]
    exact S.exp_neg_mem (by rw [Matrix.exp_nsmul]; exact S.pow h _)

/-- The one-parameter subgroup condition. -/
def Tangent (X : Mat ι) : Prop := ∀ t : ℝ, exp (t • X) ∈ S

theorem tangent_zero : S.Tangent 0 := by
  intro t
  rw [smul_zero,exp_zero]
  exact S.one

theorem tangent_smul {X : Mat ι} (h : S.Tangent X) (r : ℝ) : S.Tangent (r • X) := by
  intro t
  rw [smul_smul]
  exact h _

end Closed

end TopologyByExample.MaltsevCompact.Lie
