/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Brackets
public import Mathlib.Algebra.Lie.Matrix

/-!
# Hermitian generators of a compact matrix Lie algebra

Divide the skew Hermitian Lie algebra by i. Its complex span is stable
under adjoints and commutators, and recovers the original Hermitian
generators on taking self-adjoint parts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

omit [Fintype ι] [DecidableEq ι] in
theorem real_smul (r : ℝ) (X : Mat ι) : r • X = (r : ℂ) • X := by
  ext i j
  exact Complex.real_smul

theorem adj_bracket (A B : Mat ι) : (⁅A,B⁆ : Mat ι)ᴴ = ⁅Bᴴ,Aᴴ⁆ := by
  rw [Ring.lie_def,Ring.lie_def,conjTranspose_sub,conjTranspose_mul,conjTranspose_mul]

namespace Closed

variable (S : Closed ι)

/-- Hermitian generators whose imaginary multiples are in the real Lie algebra. -/
def herm : Submodule ℝ (Mat ι) where
  carrier := {A | Complex.I • A ∈ S.alg}
  zero_mem' := by simp
  add_mem' := by
    intro A B ha hb
    rw [Set.mem_ofPred_eq, smul_add]
    exact S.alg.add_mem ha hb
  smul_mem' := by
    intro r A ha
    rw [Set.mem_ofPred_eq, smul_comm]
    exact S.alg.smul_mem r ha

theorem imag_mem {A : Mat ι} (ha : A ∈ S.herm) : Complex.I • A ∈ S.alg := ha

theorem hermitian {A : Mat ι} (ha : A ∈ S.herm) : A.IsHermitian := by
  have h := S.skew (S.imag_mem ha)
  rw [conjTranspose_smul, show star Complex.I = -Complex.I from Complex.conj_I,
    neg_smul,neg_inj] at h
  exact smul_right_injective _ Complex.I_ne_zero h

theorem divide {X : Mat ι} (hx : X ∈ S.alg) : -Complex.I • X ∈ S.herm := by
  change Complex.I • (-Complex.I • X) ∈ S.alg
  rw [smul_smul,mul_neg,Complex.I_mul_I,neg_neg,one_smul]
  exact hx

/-- Complexification inside the full matrix algebra. -/
def cx := Submodule.span ℂ (S.herm : Set (Mat ι))

theorem herm_mem {A : Mat ι} (ha : A ∈ S.herm) : A ∈ S.cx :=
  Submodule.subset_span ha

theorem alg_mem {X : Mat ι} (hx : X ∈ S.alg) : X ∈ S.cx := by
  have h := S.cx.smul_mem Complex.I (S.herm_mem (S.divide hx))
  rwa [smul_smul,mul_neg,Complex.I_mul_I,neg_neg,one_smul] at h

theorem cx_adjoint {A : Mat ι} (ha : A ∈ S.cx) : Aᴴ ∈ S.cx := by
  induction ha using Submodule.span_induction with
  | mem A h => rw [(S.hermitian h).eq]; exact S.herm_mem h
  | zero => simp
  | add X Y _ _ hx hy => rw [conjTranspose_add]; exact S.cx.add_mem hx hy
  | smul a X _ hx => rw [conjTranspose_smul]; exact S.cx.smul_mem _ hx

theorem herm_part {A : Mat ι} (ha : A ∈ S.cx) (z : ℂ) : z • A + (z • A)ᴴ ∈ S.herm := by
  induction ha using Submodule.span_induction generalizing z with
  | mem X h =>
    have e : z + star z = ((z.re + z.re : ℝ) : ℂ) := by
      apply Complex.ext <;> simp
    rw [conjTranspose_smul,(S.hermitian h).eq,← add_smul,e,← real_smul]
    exact S.herm.smul_mem _ h
  | zero => simp
  | add X Y _ _ hx hy =>
    rw [smul_add,conjTranspose_add,add_add_add_comm]
    exact S.herm.add_mem (hx z) (hy z)
  | smul a X _ hx => rw [smul_smul]; exact hx _

theorem herm_of_cx {A : Mat ι} (ha : A ∈ S.cx) (he : Aᴴ = A) : A ∈ S.herm := by
  have h := S.herm_part ha (2⁻¹)
  rw [conjTranspose_smul,star_inv₀,star_ofNat,he,← add_smul,
    show (2⁻¹ : ℂ) + 2⁻¹ = 1 by norm_num,one_smul] at h
  exact h

theorem skew_of_cx {A : Mat ι} (ha : A ∈ S.cx) (he : Aᴴ = -A) : A ∈ S.alg := by
  have h := S.herm_of_cx (S.cx.smul_mem (-Complex.I) ha)
    (by rw [conjTranspose_smul,he]; simp)
  have k := S.imag_mem h
  rwa [smul_smul,mul_neg,Complex.I_mul_I,neg_neg,one_smul] at k

theorem cx_bracket {A B : Mat ι} (ha : A ∈ S.cx) (hb : B ∈ S.cx) : ⁅A,B⁆ ∈ S.cx := by
  induction ha, hb using Submodule.span_induction₂ with
  | mem_mem X Y hx hy =>
    have h : ⁅Complex.I • X,Complex.I • Y⁆ ∈ S.alg :=
      S.bracket (S.imag_mem hx) (S.imag_mem hy)
    rw [smul_lie,lie_smul,smul_smul,Complex.I_mul_I,neg_one_smul,Submodule.neg_mem_iff] at h
    exact S.alg_mem h
  | zero_left => simp
  | zero_right => simp
  | add_left _ _ _ _ _ _ hx hy => rw [add_lie]; exact S.cx.add_mem hx hy
  | add_right _ _ _ _ _ _ hx hy => rw [lie_add]; exact S.cx.add_mem hx hy
  | smul_left _ _ _ _ _ hx => rw [smul_lie]; exact S.cx.smul_mem _ hx
  | smul_right _ _ _ _ _ hx => rw [lie_smul]; exact S.cx.smul_mem _ hx

end Closed

end TopologyByExample.MaltsevCompact.Lie
