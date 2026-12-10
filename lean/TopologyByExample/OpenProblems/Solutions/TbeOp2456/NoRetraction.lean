/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/

module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2456.Pinch
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Topology.Covering.AddCircle
import Mathlib.Tactic

/-!
# The coordinate circles cannot retract continuously from the torus

Lifting a putative retraction to the parameter square separates opposite faces
in each lifted coordinate. Brouwer's theorem forces a point above the middle
of the square, away from both coordinate circles.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Function Topology TopologyByExample.PolishSpaces
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2456

private abbrev wrap (t : I) : C₁ := ((t : ℝ) : C₁)

private theorem continuous_wrap : Continuous wrap :=
  (AddCircle.continuous_mk' 1).comp continuous_subtypeVal

private theorem wrap_zero : wrap 0 = 0 := rfl
private theorem wrap_one : wrap 1 = 0 := AddCircle.coe_period 1

private theorem liftCoordinate (f : C₁ × C₁ → C₁) (hf : Continuous f)
    (h₀ : ∀ y, f (0, y) = 0) (h₁ : ∀ x, f (x, 0) = x) :
    ∃ u : C(I × I, ℝ), (∀ s t, (u (s, t) : C₁) = f (wrap s, wrap t)) ∧
      (∀ t, u (0, t) = 0) ∧ ∀ t, u (1, t) = 1 := by
  let H : C(I × I, C₁) := ⟨fun p ↦ f (wrap p.1, wrap p.2),
    hf.comp ((continuous_wrap.comp continuous_fst).prodMk (continuous_wrap.comp continuous_snd))⟩
  let z : C(I, ℝ) := ContinuousMap.const _ 0
  let cov := AddCircle.isCoveringMap_coe (1 : ℝ)
  have hz (t : I) : H (0, t) = (z t : C₁) := h₀ _
  let u := cov.liftHomotopy H z hz
  have hu (s t : I) : (u (s, t) : C₁) = f (wrap s, wrap t) :=
    congrFun (cov.liftHomotopy_lifts H z hz) (s, t)
  have hleft (t : I) : u (0, t) = 0 := cov.liftHomotopy_zero H z hz t
  have hbot : (fun s : I ↦ u (s, 0)) = fun s : I ↦ (s : ℝ) := by
    apply cov.eq_of_comp_eq (u.continuous.comp (continuous_id.prodMk continuous_const))
      continuous_subtypeVal _ 0 (hleft 0)
    exact funext fun t ↦ (hu t 0).trans (h₁ _)
  have hright : (fun t : I ↦ u (1, t)) = fun _ ↦ (1 : ℝ) := by
    apply cov.eq_of_comp_eq (u.continuous.comp (continuous_const.prodMk continuous_id))
      continuous_const _ 0 (congrFun hbot 1)
    exact funext fun t ↦ (hu 1 t).trans (by rw [wrap_one, h₀]; exact wrap_one.symm)
  exact ⟨u, hu, hleft, congrFun hright⟩

private theorem fixed_clamp (x : I) (g : ℝ) (hx : x = 0 → g = 0) (hy : x = 1 → g = 1)
    (h : projIcc 0 1 zero_le_one ((x : ℝ) + (1 / 2 - g)) = x) : g = 1 / 2 := by
  have H := congrArg Subtype.val h
  rw [coe_projIcc] at H
  have h₀ := x.property.1
  have h₁ := x.property.2
  by_cases hz : (x : ℝ) = 0
  · have := hx (Subtype.ext hz)
    rw [hz, this] at H
    norm_num at H
  by_cases ho : (x : ℝ) = 1
  · have := hy (Subtype.ext ho)
    rw [ho, this] at H
    norm_num at H
  rcases le_total (1 : ℝ) ((x : ℝ) + (1 / 2 - g)) with hl | hl
  · rw [min_eq_left hl, max_eq_right zero_le_one] at H
    exact (ho H.symm).elim
  rw [min_eq_right hl] at H
  rcases le_total (0 : ℝ) ((x : ℝ) + (1 / 2 - g)) with hm | hm
  · rw [max_eq_right hm] at H
    linarith
  · rw [max_eq_left hm] at H
    exact (hz H.symm).elim

/-- A continuous map from the torus to its figure eight cannot fix both coordinate circles. -/
theorem noRetraction (r : C₁ × C₁ → W) (hr : Continuous r)
    (hfix : ∀ p : W, r p.val = p) : False := by
  let f (p : C₁ × C₁) := (r p).val.1
  let g (p : C₁ × C₁) := (r p.swap).val.2
  have he (x : C₁ × C₁) (hx : x.1 = 0 ∨ x.2 = 0) : (r x).val = x :=
    congrArg Subtype.val (hfix ⟨x, hx⟩)
  obtain ⟨u, hu, hu₀, hu₁⟩ := liftCoordinate f
    (continuous_fst.comp (continuous_subtypeVal.comp hr))
    (fun y ↦ congrArg Prod.fst (he (0,y) (Or.inl rfl)))
    (fun x ↦ congrArg Prod.fst (he (x,0) (Or.inr rfl)))
  obtain ⟨v, hv, hv₀, hv₁⟩ := liftCoordinate g
    (continuous_snd.comp (continuous_subtypeVal.comp (hr.comp continuous_swap)))
    (fun y ↦ congrArg Prod.snd (he (y,0) (Or.inr rfl)))
    (fun x ↦ congrArg Prod.snd (he (0,x) (Or.inl rfl)))
  let G (x : Fin 2 → I) : Fin 2 → ℝ := ![u (x 0, x 1), v (x 1, x 0)]
  have hc (i : Fin 2) : Continuous (fun x ↦ G x i) := by
    fin_cases i
    · exact u.continuous.comp ((continuous_apply 0).prodMk (continuous_apply 1))
    · exact v.continuous.comp ((continuous_apply 1).prodMk (continuous_apply 0))
  let T (x : Fin 2 → I) (i : Fin 2) := projIcc 0 1 zero_le_one ((x i : ℝ) + (1 / 2 - G x i))
  have hT : Continuous T := continuous_pi fun i ↦ continuous_projIcc.comp
    ((continuous_subtypeVal.comp (continuous_apply i)).add (continuous_const.sub (hc i)))
  obtain ⟨x, hx⟩ := (fixedPointProperty_fin_unitInterval 2).out T hT
  have hU := fixed_clamp (x 0) (u (x 0, x 1))
    (fun h ↦ h ▸ hu₀ _) (fun h ↦ h ▸ hu₁ _) (congrFun hx 0)
  have hV := fixed_clamp (x 1) (v (x 1, x 0))
    (fun h ↦ h ▸ hv₀ _) (fun h ↦ h ▸ hv₁ _) (congrFun hx 1)
  have hn : (((1 / 2 : ℝ) : C₁)) ≠ 0 := fun H ↦ by
    have := (AddCircle.coe_eq_zero_iff_of_mem_Ico (p := (1 : ℝ)) (by norm_num)).mp H
    norm_num at this
  rcases (r (wrap (x 0), wrap (x 1))).property with H | H
  · exact hn (hU ▸ (hu (x 0) (x 1)).trans H)
  · exact hn (hV ▸ (hv (x 1) (x 0)).trans H)

end TopologyByExample.OpenProblems.Solutions.TbeOp2456
