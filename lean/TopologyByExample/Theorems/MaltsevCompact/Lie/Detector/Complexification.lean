/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.Ideal
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Model
import TopologyByExample.Theorems.SevenSphere.Characters
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Dimension and centre of the complexified matrix algebra

A complex matrix splits into two skew-Hermitian parts by separating
its sum and difference with its adjoint. Both parts of a central
matrix are central. The determinant character criterion applied to
each part forces both to vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample.MaltsevCompact.Lie

attribute [local instance 100] LieRing.ofAssociativeRing

variable {ι : Type} [Fintype ι] [DecidableEq ι] {S : Closed ι}

open Module

namespace Closed

variable (S : Closed ι)

theorem difference_mem {X : Mat ι} (hx : X ∈ S.cx) :
    (2⁻¹ : ℂ) • (X - Xᴴ) ∈ S.alg := by
  apply S.skew_of_cx (S.cx.smul_mem _ (S.cx.sub_mem hx (S.cx_adjoint hx)))
  rw [conjTranspose_smul, star_inv₀, star_ofNat, conjTranspose_sub,
    conjTranspose_conjTranspose, ← neg_sub, smul_neg]

theorem sum_mem {X : Mat ι} (hx : X ∈ S.cx) :
    -Complex.I • (2⁻¹ : ℂ) • (X + Xᴴ) ∈ S.alg := by
  apply S.skew_of_cx (S.cx.smul_mem _ (S.cx.smul_mem _ (S.cx.add_mem hx (S.cx_adjoint hx))))
  rw [conjTranspose_smul, conjTranspose_smul, star_inv₀, star_ofNat, star_neg,
    show star Complex.I = -Complex.I from Complex.conj_I, neg_neg, conjTranspose_add,
    conjTranspose_conjTranspose, add_comm Xᴴ, neg_smul, neg_neg]

omit [Fintype ι] [DecidableEq ι] in
theorem recover (X : Mat ι) :
    (2⁻¹ : ℂ) • (X - Xᴴ) + Complex.I • (-Complex.I • (2⁻¹ : ℂ) • (X + Xᴴ)) = X := by
  rw [smul_smul Complex.I, mul_neg, Complex.I_mul_I, neg_neg, one_smul]
  module

theorem parts_zero {A B : Mat ι} (ha : A ∈ S.alg) (hb : B ∈ S.alg)
    (he : A + Complex.I • B = 0) : A = 0 ∧ B = 0 := by
  have h := congrArg Matrix.conjTranspose he
  rw [conjTranspose_add, S.skew ha, conjTranspose_smul, S.skew hb,
    show star Complex.I = -Complex.I from Complex.conj_I, neg_smul, smul_neg, neg_neg,
    conjTranspose_zero] at h
  have h₁ : -A = A := add_right_cancel (h.trans he.symm)
  have h₂ : A = 0 := by
    have h₃ : (2 : ℂ) • A = 0 := by rw [two_smul]; nth_rw 1 [← h₁]; exact neg_add_cancel A
    exact (smul_eq_zero.mp h₃).resolve_left two_ne_zero
  rw [h₂, zero_add] at he
  exact ⟨h₂, (smul_eq_zero.mp he).resolve_left Complex.I_ne_zero⟩

theorem cx_finrank : finrank ℂ S.cx = finrank ℝ S.alg := by
  let f : (S.alg × S.alg) →ₗ[ℝ] S.cx :=
    { toFun x := ⟨x.1.val + Complex.I • x.2.val, S.cx.add_mem (S.alg_mem x.1.property)
        (S.cx.smul_mem _ (S.alg_mem x.2.property))⟩
      map_add' x y := Subtype.ext (by
        change x.1.val + y.1.val + Complex.I • (x.2.val + y.2.val) = _
        rw [smul_add, add_add_add_comm]
        rfl)
      map_smul' z x := Subtype.ext (by
        change z • x.1.val + Complex.I • z • x.2.val = z • (x.1.val + Complex.I • x.2.val)
        rw [smul_add, smul_comm Complex.I]) }
  have hf : Function.Bijective f := by
    constructor
    · apply (injective_iff_map_eq_zero _).mpr
      rintro ⟨x, y⟩ he
      have h := S.parts_zero x.property y.property (congrArg Subtype.val he)
      exact Prod.ext (Subtype.ext h.1) (Subtype.ext h.2)
    · intro x
      exact ⟨(⟨_, S.difference_mem x.property⟩, ⟨_, S.sum_mem x.property⟩),
        Subtype.ext (recover x.val)⟩
  have he := (LinearEquiv.ofBijective f hf).finrank_eq
  rw [Module.finrank_prod, finrank_real_of_complex S.cx] at he
  omega

end Closed

theorem Model.centreFree {G : Type} [TopologicalSpace G] [Group G]
    [CompactSpace G] [ConnectedSpace G] (R : Model G ι)
    (hχ : ∀ χ : G →* ℂ, Continuous χ → ∀ g, χ g = 1) : CentreFree R.group := by
  have hz (B : Mat ι) (hb : B ∈ R.group.alg)
      (h : ∀ Y ∈ R.group.cx, ⁅Y, B⁆ = (0 : Mat ι)) : B = 0 := by
    refine SevenSphere.skew_commuting_eq_zero R.cont hχ (R.group.skew hb) ?_
      (fun t ↦ R.group.exp_smul_mem hb t)
    intro g
    refine (R.group.commute_group R.connected ?_ (R.mem g)).eq.symm
    exact fun Y hY ↦ (sub_eq_zero.mp (h Y (R.group.alg_mem hY))).symm
  intro X hx hX
  have ha (Y) (hy : Y ∈ R.group.cx) : ⁅Y, Xᴴ⁆ = (0 : Mat ι) := by
    have he := congrArg Matrix.conjTranspose (hX Yᴴ (R.group.cx_adjoint hy))
    rw [adj_bracket, conjTranspose_conjTranspose, conjTranspose_zero] at he
    rw [← lie_skew, he, neg_zero]
  have h₁ := hz _ (R.group.difference_mem hx) fun Y hy ↦ by
    rw [lie_smul, lie_sub, hX _ hy, ha _ hy, sub_zero, smul_zero]
  have h₂ := hz _ (R.group.sum_mem hx) fun Y hy ↦ by
    rw [lie_smul, lie_smul, lie_add, hX _ hy, ha _ hy, add_zero, smul_zero, smul_zero]
  rw [← Closed.recover X, h₁, h₂, smul_zero, add_zero]

end TopologyByExample.MaltsevCompact.Lie
