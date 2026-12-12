/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ComplexPlane.Basic
public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Attaching the open affine chart of the complex projective plane

A vector in a real four-ball gives homogeneous coordinates by adjoining a
nonnegative leading coordinate. This coordinate vanishes exactly on the
boundary, so the open ball gives the complement of the coordinate line.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology Metric Function Projectivization
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.ComplexPlane

private def tailPair (v : Fin 3 → ℂ) : Fin 2 → ℂ := fun i ↦ v i.succ / v 0

private theorem tailPair_mk {v : Fin 3 → ℂ} (hv : v ≠ 0) :
    tailPair (mk ℂ v hv).rep = tailPair v := by
  obtain ⟨a, ha⟩ := exists_smul_eq_mk_rep ℂ v hv
  rw [← ha]
  funext i
  simp only [tailPair, Units.smul_def, Pi.smul_apply, smul_eq_mul]
  exact mul_div_mul_left _ _ a.ne_zero

private theorem tailPair_continuous :
    Continuous (fun p : (Aᶜ : Set Plane) ↦ tailPair p.val.rep) := by
  let π := mk' ℂ (V := Fin 3 → ℂ)
  have hq : IsOpenQuotientMap π := isOpenQuotientMap_mk'
  rw [(hq.restrictPreimage Aᶜ).isQuotientMap.continuous_iff]
  have hn (v : π ⁻¹' Aᶜ) : v.val.val 0 ≠ 0 :=
    fun h ↦ v.prop ((mk_mem_A_iff _ v.val.prop).mpr h)
  change Continuous (fun v : π ⁻¹' Aᶜ ↦ tailPair (mk ℂ v.val.val v.val.prop).rep)
  simp only [tailPair_mk]
  refine continuous_pi fun i ↦ ?_
  have h : Continuous (fun v : π ⁻¹' Aᶜ ↦ v.val.val) :=
    continuous_subtypeVal.comp continuous_subtypeVal
  exact ((continuous_apply _).comp h).div ((continuous_apply _).comp h) hn

private def affVec (z : Fin 2 → ℂ) : Fin 3 → ℂ := ![1, z 0, z 1]

private theorem affVec_ne (z : Fin 2 → ℂ) : affVec z ≠ 0 :=
  fun h ↦ one_ne_zero (congrFun h 0)

/-- The complement of the line at infinity is the affine plane. -/
private def affineChart : (Fin 2 → ℂ) ≃ₜ (Aᶜ : Set Plane) where
  toFun z := ⟨mk ℂ (affVec z) (affVec_ne z),
    fun h ↦ one_ne_zero ((mk_mem_A_iff _ _).mp h)⟩
  invFun p := tailPair p.val.rep
  left_inv z := by
    dsimp only
    rw [tailPair_mk]
    ext i
    fin_cases i <;> simp [tailPair, affVec]
  right_inv p := by
    have h0 : p.val.rep 0 ≠ 0 := fun h ↦ p.prop ((mem_A_iff _).mpr h)
    apply Subtype.ext
    dsimp only
    conv_rhs => rw [← mk_rep p.val]
    rw [mk_eq_mk_iff']
    refine ⟨(p.val.rep 0)⁻¹, ?_⟩
    funext i
    fin_cases i
    · exact inv_mul_cancel₀ h0
    · exact (div_eq_inv_mul (p.val.rep 1) (p.val.rep 0)).symm
    · exact (div_eq_inv_mul (p.val.rep 2) (p.val.rep 0)).symm
  continuous_toFun := by
    refine (continuous_mk ?_ affVec_ne).subtype_mk _
    apply continuous_pi
    intro i
    fin_cases i
    · exact continuous_const
    · exact continuous_apply 0
    · exact continuous_apply 1
  continuous_invFun := tailPair_continuous

private abbrev E := Fin 4 → ℝ

private def affineLinear : E ≃L[ℝ] (Fin 2 → ℂ) :=
  .ofFinrankEq (by simp [E, Module.finrank_pi_fintype, Complex.finrank_real_complex])

private def height (x : E) : ℝ := Real.sqrt (1 - ‖x‖ ^ 2)

private def homogeneous (x : E) : Fin 3 → ℂ :=
  ![height x, affineLinear x 0, affineLinear x 1]

private theorem homogeneous_ne (x : E) : homogeneous x ≠ 0 := by
  intro h
  have hz : affineLinear x = 0 := by
    funext i
    fin_cases i
    · exact congrFun h 1
    · exact congrFun h 2
  have hx : x = 0 := affineLinear.injective (by rw [hz, map_zero])
  subst x
  simpa [homogeneous, height] using congrFun h 0

private def characteristic (x : E) : Plane := mk ℂ (homogeneous x) (homogeneous_ne x)

private theorem characteristic_continuous : Continuous characteristic := by
  apply continuous_mk
  apply continuous_pi
  intro i
  fin_cases i
  · exact Complex.continuous_ofReal.comp
      ((continuous_const.sub (continuous_norm.pow 2)).sqrt)
  · exact (continuous_apply 0).comp affineLinear.continuous
  · exact (continuous_apply 1).comp affineLinear.continuous

private theorem characteristic_boundary (x : E) (hx : x ∈ sphere (0 : E) 1) :
    characteristic x ∈ A := by
  have hn : ‖x‖ = 1 := by simpa [mem_sphere] using hx
  rw [characteristic, mk_mem_A_iff]
  simp [homogeneous, height, hn]

private def interiorChart : ball (0 : E) 1 ≃ₜ (Aᶜ : Set Plane) :=
  Homeomorph.unitBall.symm.trans (affineLinear.toHomeomorph.trans affineChart)

private theorem interiorChart_eq (x : ball (0 : E) 1) :
    (interiorChart x).val = characteristic x.val := by
  have hx : ‖x.val‖ < 1 := mem_ball_zero_iff.mp x.property
  have hh : height x.val ≠ 0 :=
    Real.sqrt_ne_zero'.mpr (by nlinarith [norm_nonneg x.val])
  change mk ℂ (affVec (affineLinear ((height x.val)⁻¹ • x.val))) (affVec_ne _) =
    mk ℂ (homogeneous x.val) (homogeneous_ne _)
  rw [mk_eq_mk_iff']
  refine ⟨(height x.val : ℂ)⁻¹, ?_⟩
  funext i
  fin_cases i <;> simp [affVec, homogeneous, hh, Complex.real_smul]

/-- Attach a single four-cell along the projective line. -/
theorem plane_attach (ht : T2Space Plane) (e : A ≃ₜ EuclSphere 2) :
    Nonempty (CWComplexes.CellAttach Plane A 4) := by
  have : CompactSpace A := e.symm.compactSpace
  exact ⟨{
    isClosed_A := isCompact_iff_compactSpace.mpr this |>.isClosed
    φ := ⟨fun x ↦ characteristic x.val, characteristic_continuous.comp continuous_subtypeVal⟩
    eBall := interiorChart
    eBall_eq := interiorChart_eq
    sphere_subset := fun x hx ↦ characteristic_boundary _ hx
  }⟩

end TopologyByExample.ComplexPlane
