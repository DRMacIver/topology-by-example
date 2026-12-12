/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ComplexPlane.Basic

/-!
# Multiplication of two projective linear forms

The three coefficients of the product define a point of the projective plane.
Multiplication by the second coordinate in either variable gives the inclusion
of the line at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Topology Projectivization

namespace TopologyByExample.ComplexPlane

private def coeffs (v w : Fin 2 → ℂ) : Fin 3 → ℂ :=
  ![v 0 * w 0, v 0 * w 1 + v 1 * w 0, v 1 * w 1]

private theorem coeffs_ne {v w : Fin 2 → ℂ} (hv : v ≠ 0) (hw : w ≠ 0) :
    coeffs v w ≠ 0 := by
  have ne {x : Fin 2 → ℂ} (h : x ≠ 0) : x 0 ≠ 0 ∨ x 1 ≠ 0 := by
    by_contra! hz
    apply h
    funext i
    fin_cases i
    · exact hz.1
    · exact hz.2
  intro he
  have h₀ : v 0 * w 0 = 0 := congrFun he 0
  have h₁ : v 0 * w 1 + v 1 * w 0 = 0 := congrFun he 1
  have h₂ : v 1 * w 1 = 0 := congrFun he 2
  rcases mul_eq_zero.mp h₀ with h | h
  · have hn := (ne hv).resolve_left (not_not.mpr h)
    rw [h, zero_mul, zero_add] at h₁
    apply hw
    funext i
    fin_cases i
    · exact (mul_eq_zero.mp h₁).resolve_left hn
    · exact (mul_eq_zero.mp h₂).resolve_left hn
  · have hn := (ne hw).resolve_left (not_not.mpr h)
    rw [h, mul_zero, add_zero] at h₁
    apply hv
    funext i
    fin_cases i
    · exact (mul_eq_zero.mp h₁).resolve_right hn
    · exact (mul_eq_zero.mp h₂).resolve_right hn

private def multiply (p : Line × Line) : Plane :=
  mk ℂ (coeffs p.1.rep p.2.rep) (coeffs_ne p.1.rep_ne_zero p.2.rep_ne_zero)

private theorem multiply_mk (v w : Fin 2 → ℂ) (hv : v ≠ 0) (hw : w ≠ 0) :
    multiply (mk ℂ v hv, mk ℂ w hw) = mk ℂ (coeffs v w) (coeffs_ne hv hw) := by
  obtain ⟨a, ha⟩ := exists_smul_eq_mk_rep ℂ v hv
  obtain ⟨b, hb⟩ := exists_smul_eq_mk_rep ℂ w hw
  apply (mk_eq_mk_iff' ℂ _ _ _ _).mpr
  refine ⟨a.val * b.val, ?_⟩
  dsimp only
  rw [← ha, ← hb, Units.smul_def, Units.smul_def]
  funext i
  fin_cases i <;> simp [coeffs] <;> ring

private theorem continuous_multiply : Continuous multiply := by
  have hq := isOpenQuotientMap_mk' (K := ℂ) (V := Fin 2 → ℂ)
  rw [(hq.prodMap hq).isQuotientMap.continuous_iff]
  let V := {v : Fin 2 → ℂ // v ≠ 0}
  have hc : Continuous (fun s : V × V ↦ coeffs s.1.val s.2.val) := by
    have hp (i j : Fin 2) : Continuous (fun s : V × V ↦ s.1.val i * s.2.val j) :=
      ((continuous_apply i).comp (continuous_subtypeVal.comp continuous_fst)).mul
        ((continuous_apply j).comp (continuous_subtypeVal.comp continuous_snd))
    apply continuous_pi
    intro i
    fin_cases i
    · exact hp 0 0
    · exact (hp 0 1).add (hp 1 0)
    · exact hp 1 1
  convert continuous_mk (K := ℂ) hc (fun s ↦ coeffs_ne s.1.property s.2.property) using 1
  funext s
  exact multiply_mk _ _ s.1.property s.2.property

/-- Both coordinate axes map by the inclusion of the projective line. -/
theorem polynomial : ∃ (μ : C(Line × Line, Plane)) (o : Line),
    (∀ x, μ (o, x) = incl x) ∧ ∀ x, μ (x, o) = incl x := by
  have ho : (![0, 1] : Fin 2 → ℂ) ≠ 0 := by simp
  refine ⟨⟨multiply, continuous_multiply⟩, mk ℂ _ ho, ?_, ?_⟩
  · intro x
    induction x using Projectivization.ind with
    | h v hv =>
      dsimp only [incl, ContinuousMap.coe_mk]
      rw [multiply_mk, map_mk, mk_eq_mk_iff']
      refine ⟨1, ?_⟩
      simp [coeffs, insertZero]
  · intro x
    induction x using Projectivization.ind with
    | h v hv =>
      dsimp only [incl, ContinuousMap.coe_mk]
      rw [multiply_mk, map_mk, mk_eq_mk_iff']
      refine ⟨1, ?_⟩
      simp [coeffs, insertZero]

end TopologyByExample.ComplexPlane
