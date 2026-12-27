/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Brackets
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Spectral
public import Mathlib.Analysis.Complex.Circle

/-!
# Invariant blocks and their determinant characters

An orthogonal projection P commuting with the group detects the
determinant on its invariant block as det(Pg + 1 − P). The exponential
of the trace on a block equals this determinant on exponentials.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

/-- An orthogonal projection onto an invariant block. -/
structure Block (S : Closed ι) where
  /-- Projection to the block. -/
  P : Mat ι
  herm : Pᴴ = P
  sq : P * P = P
  comm : ∀ g ∈ S, Commute P g

namespace Block

variable {S : Closed ι} (B : Block S)

/-- Act by the matrix on the block, and by one on the complement. -/
def cut (A : Mat ι) := B.P * A + (1 - B.P)

theorem cut_one : B.cut 1 = 1 := by rw [cut,mul_one,add_sub_cancel]

theorem cut_right {A : Mat ι} (h : Commute B.P A) : B.cut A * B.P = B.P * A := by
  rw [cut,add_mul,sub_mul,one_mul,B.sq,sub_self,add_zero,mul_assoc,← h.eq,← mul_assoc,B.sq]

theorem cut_out {A : Mat ι} (h : Commute B.P A) : B.cut A * (1 - B.P) = 1 - B.P := by
  rw [mul_sub,mul_one,B.cut_right h,cut,add_sub_cancel_left]

theorem cut_mul {A : Mat ι} (h : Commute B.P A) (D : Mat ι) :
    B.cut (A * D) = B.cut A * B.cut D := by
  change B.P * (A * D) + (1 - B.P) = B.cut A * (B.P * D + (1 - B.P))
  rw [mul_add,B.cut_out h,← mul_assoc (B.cut A),B.cut_right h,mul_assoc]

theorem cut_adjoint {A : Mat ι} (h : Commute B.P Aᴴ) : (B.cut A)ᴴ = B.cut Aᴴ := by
  rw [cut,conjTranspose_add,conjTranspose_mul,conjTranspose_sub,conjTranspose_one,
    B.herm,← h.eq,cut]

theorem cut_unitary {A : Mat ι} (ha : A ∈ S) : B.cut A ∈ unitaryGroup ι ℂ := by
  have h := B.comm _ (S.adj ha)
  refine Matrix.mem_unitaryGroup_iff'.mpr ?_
  rw [star_eq_conjTranspose,B.cut_adjoint h,← B.cut_mul h,S.left ha,B.cut_one]

theorem cut_det_norm {A : Mat ι} (ha : A ∈ S) : ‖(B.cut A).det‖ = 1 := by
  have h : star (B.cut A).det * (B.cut A).det = 1 :=
    (Matrix.det_of_mem_unitary (B.cut_unitary ha)).1
  have e : ‖(B.cut A).det‖ ^ 2 = 1 := by
    simpa only [norm_mul,norm_star,norm_one,_root_.sq] using congrArg norm h
  exact (sq_eq_one_iff.mp e).resolve_right (fun h ↦ by
    have hn := norm_nonneg (B.cut A).det
    rw [h] at hn
    norm_num at hn)

/-- Determinant character in ambient coordinates. -/
def χ (A : Mat ι) := (B.cut A).det

theorem continuous_char : Continuous B.χ :=
  ((continuous_const.mul continuous_id).add continuous_const).matrix_det

theorem char_one : B.χ 1 = 1 := by rw [χ,cut_one,det_one]

theorem char_mul {g : Mat ι} (hg : g ∈ S) (h : Mat ι) : B.χ (g * h) = B.χ g * B.χ h := by
  rw [χ,B.cut_mul (B.comm g hg),det_mul]
  rfl

/-- Trace on the invariant block. -/
def tr (X : Mat ι) := (B.P * X).trace

theorem continuous_tr : Continuous B.tr := (continuous_const.mul continuous_id).matrix_trace

theorem tr_zero : B.tr 0 = 0 := by simp [tr]

theorem tr_add (X Y : Mat ι) : B.tr (X + Y) = B.tr X + B.tr Y := by
  rw [tr,mul_add,trace_add]
  rfl

theorem tr_smul (a : ℝ) (X : Mat ι) : B.tr (a • X) = a • B.tr X := by
  rw [tr,mul_smul_comm,trace_smul]
  rfl

theorem comm_alg {X : Mat ι} (hx : X ∈ S.alg) : Commute B.P X :=
  S.commute_alg B.comm hx

theorem exp_cut {X : Mat ι} (hx : X ∈ S.alg) : exp (B.P * X) = B.cut (exp X) := by
  have h : SemiconjBy B.P X (B.P * X) := by
    rw [SemiconjBy,mul_assoc,← (B.comm_alg hx).eq,← mul_assoc,B.sq]
  have k : SemiconjBy (1 - B.P) (0 : Mat ι) (B.P * X) := by
    rw [SemiconjBy,mul_zero,mul_sub,mul_one,mul_assoc,← (B.comm_alg hx).eq,
      ← mul_assoc,B.sq,sub_self]
  have h' : B.P * exp X = exp (B.P * X) * B.P := h.exp_right.eq
  have k' : (1 - B.P) * exp (0 : Mat ι) = exp (B.P * X) * (1 - B.P) := k.exp_right.eq
  rw [exp_zero,mul_one] at k'
  rw [cut,h',k',← mul_add,add_sub_cancel,mul_one]

theorem char_exp {X : Mat ι} (hx : X ∈ S.alg) : B.χ (exp X) = Complex.exp (B.tr X) := by
  rw [χ,← B.exp_cut hx]
  apply det_exp
  rw [conjTranspose_mul,S.skew hx,B.herm,neg_mul,← (B.comm_alg hx).eq]

end Block

end TopologyByExample.MaltsevCompact.Lie
