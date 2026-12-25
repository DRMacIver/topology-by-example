/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlowSpace
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Charts on projective space and on the blow-up of a ball

Complex projective space of dimension `n` is covered by affine charts, one for each
homogeneous coordinate. The blow-up of a ball in a space with charts of the same real
dimension has such charts again.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Metric Projectivization
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.OpenProblems.Resolved.BlowUp

open LocalModels

variable {n : ℕ}

/-- The points at which the coordinate `i` is not zero. -/
def affineSet (i : Fin (n + 1)) : Set (CP n) := {y | y.rep i ≠ 0}

theorem mk_mem_affineSet {i : Fin (n + 1)} {w : Fin (n + 1) → ℂ} (hw : w ≠ 0) :
    mk ℂ w hw ∈ affineSet i ↔ w i ≠ 0 := by
  obtain ⟨c, hc⟩ := exists_smul_eq_mk_rep ℂ w hw
  change (mk ℂ w hw).rep i ≠ 0 ↔ _
  rw [← hc]
  change c.val * w i ≠ 0 ↔ _
  simp

theorem isOpen_affineSet (i : Fin (n + 1)) : IsOpen (affineSet i : Set (CP n)) := by
  have hq := Projectivization.isOpenQuotientMap_mk' (K := ℂ) (V := Fin (n + 1) → ℂ)
  rw [← hq.isQuotientMap.isOpen_preimage]
  have he : Projectivization.mk' ℂ ⁻¹' (affineSet i : Set (CP n)) =
      {w : {v : Fin (n + 1) → ℂ // v ≠ 0} | w.val i ≠ 0} := by
    ext w
    exact mk_mem_affineSet w.property
  rw [he]
  exact isOpen_ne_fun ((continuous_apply i).comp continuous_subtypeVal) continuous_const

/-- The vector with coordinate `i` equal to one and given other coordinates. -/
def insertOne (i : Fin (n + 1)) (v : E n) : Fin (n + 1) → ℂ := i.insertNth 1 v

theorem insertOne_ne (i : Fin (n + 1)) (v : E n) : insertOne i v ≠ 0 := by
  intro h
  have := congrFun h i
  simp [insertOne] at this

theorem continuous_insertOne (i : Fin (n + 1)) : Continuous (insertOne i : E n → _) :=
  continuous_const.finInsertNth i continuous_id

/-- The affine chart belonging to a coordinate. -/
def affineHomeo (i : Fin (n + 1)) : E n ≃ₜ (affineSet i : Set (CP n)) where
  toFun v := ⟨mk ℂ (insertOne i v) (insertOne_ne i v),
    (mk_mem_affineSet _).mpr (by simp [insertOne])⟩
  invFun y j := y.val.rep (i.succAbove j) / y.val.rep i
  left_inv v := by
    funext j
    obtain ⟨c, hc⟩ := exists_smul_eq_mk_rep ℂ (insertOne i v) (insertOne_ne i v)
    change (mk ℂ (insertOne i v) _).rep _ / (mk ℂ (insertOne i v) _).rep _ = _
    rw [← hc]
    change c.val * insertOne i v (i.succAbove j) / (c.val * insertOne i v i) = v j
    rw [mul_div_mul_left _ _ c.ne_zero]
    simp [insertOne]
  right_inv y := by
    apply Subtype.ext
    have hy : y.val.rep i ≠ 0 := y.property
    conv_rhs => rw [← y.val.mk_rep]
    refine (Projectivization.mk_eq_mk_iff' ℂ _ _ _ _).mpr ⟨(y.val.rep i)⁻¹, ?_⟩
    funext j
    change (y.val.rep i)⁻¹ * y.val.rep j = _
    induction j using Fin.succAboveCases i with
    | x => simp [insertOne, hy]
    | p j => simp [insertOne, div_eq_inv_mul]
  continuous_toFun :=
    (Projectivization.continuous_mk (continuous_insertOne i) (insertOne_ne i)).subtype_mk _
  continuous_invFun := by
    have hq := Projectivization.isOpenQuotientMap_mk' (K := ℂ) (V := Fin (n + 1) → ℂ)
    have hr := hq.restrictPreimage (affineSet i)
    rw [hr.isQuotientMap.continuous_iff]
    refine continuous_pi fun j ↦ ?_
    have he : ∀ w : Projectivization.mk' ℂ ⁻¹' (affineSet i : Set (CP n)),
        (mk ℂ w.val.val w.val.property).rep (i.succAbove j) /
          (mk ℂ w.val.val w.val.property).rep i = w.val.val (i.succAbove j) / w.val.val i := by
      intro w
      obtain ⟨c, hc⟩ := exists_smul_eq_mk_rep ℂ w.val.val w.val.property
      rw [← hc]
      exact mul_div_mul_left _ _ c.ne_zero
    have h1 (k : Fin (n + 1)) : Continuous
        fun w : Projectivization.mk' ℂ ⁻¹' (affineSet i : Set (CP n)) ↦ w.val.val k :=
      (continuous_apply k).comp (continuous_subtypeVal.comp continuous_subtypeVal)
    refine ((h1 (i.succAbove j)).div (h1 i) fun w ↦ ?_).congr fun w ↦ (he w).symm
    exact (mk_mem_affineSet w.val.property).mp w.property

/-- Projective space has affine charts. -/
theorem chart_projective (y : CP n) : At y (E n) := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp y.rep_ne_zero
  have hy : y ∈ (affineSet i : Set (CP n)) := hi
  have h := ((self ((affineHomeo i).symm ⟨y, hy⟩)).map (affineHomeo i)).push
    (isOpen_affineSet i).isOpenEmbedding_subtypeVal
  rwa [Homeomorph.apply_symm_apply] at h

variable {M : Type} [TopologicalSpace M] [CompactSpace M] [T2Space M] (b : Ball M n)

/-- The blow-up has charts of the same dimension. -/
theorem chart_space (hM : ∀ w : M, At w (E n)) (q : Space b) :
    At q (E n) := by
  have h1 : IsOpen (down b ⁻¹' {centre b}ᶜ) :=
    isClosed_singleton.isOpen_compl.preimage (down b).continuous
  have h2 : IsOpen (side b ⁻¹' {origin n}ᶜ) :=
    isClosed_singleton.isOpen_compl.preimage (side b).continuous
  by_cases h : down b q = centre b
  · have hq : q ∈ side b ⁻¹' {origin n}ᶜ := by
      rw [side_preimage]
      change down b q ∈ b.map '' ball 0 1
      rw [h]
      exact ⟨0, mem_ball_self one_pos, rfl⟩
    have h3 : At ((sideHomeo b) ⟨q, hq⟩) (E n) :=
      (chart_projective _).pull isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal
    have h4 := (h3.map (sideHomeo b).symm).push h2.isOpenEmbedding_subtypeVal
    rwa [Homeomorph.symm_apply_apply] at h4
  · have h3 : At ((downHomeo b) ⟨q, h⟩) (E n) :=
      (hM _).pull isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal
    have h4 := (h3.map (downHomeo b).symm).push h1.isOpenEmbedding_subtypeVal
    rwa [Homeomorph.symm_apply_apply] at h4

/-- The real coordinates of a complex coordinate space. -/
def realCoordinates (n : ℕ) : E n ≃L[ℝ] (Fin (2 * n) → ℝ) :=
  ContinuousLinearEquiv.ofFinrankEq (by simp [Module.finrank_pi_fintype, mul_comm])

/-- The blow-up is again locally Euclidean. -/
theorem fixed_space
    (hM : ∀ w : M, At w (Fin (2 * n) → ℝ)) : Fixed false (Space b) :=
  ⟨2 * n, fun q ↦ show At q (Fin (2 * n) → ℝ) from (chart_space b (fun w ↦ (hM w).change
    (realCoordinates n).symm.toHomeomorph) q).change (realCoordinates n).toHomeomorph⟩

end TopologyByExample.OpenProblems.Resolved.BlowUp
