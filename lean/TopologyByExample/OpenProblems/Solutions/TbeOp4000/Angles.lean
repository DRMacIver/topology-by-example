/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Arg
public import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.Topology.Covering.AddCircle
import Mathlib.Tactic

/-!
# Angle lifts for paths in the plane

Argument lifts measure the turning of an edge relative to a point. The changes
along opposite sides of a parameter square satisfy an additive identity whenever
the two paths defining the square are disjoint.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public noncomputable section

open Set Function Topology Real
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

private theorem angle_cover : IsCoveringMap (fun x : ℝ => (x : Real.Angle)) :=
  AddCircle.isCoveringMap_coe (2 * π)

private def arg_map {B : Type} [TopologicalSpace B] (f : B → ℂ) (hf : Continuous f)
    (hn : ∀ b, f b ≠ 0) : C(B, Real.Angle) :=
  ⟨fun b => (f b).arg, continuous_iff_continuousAt.2 fun b =>
    (Complex.continuousAt_arg_coe_angle (hn b)).comp (hf.continuousAt)⟩

private theorem path_arg (f : I → ℂ) (hf : Continuous f) (hn : ∀ t, f t ≠ 0) :
    ∃ a : C(I, ℝ), ∀ t, (a t : Real.Angle) = (f t).arg := by
  let g := arg_map f hf hn
  obtain ⟨a, ha, -⟩ := angle_cover.exists_path_lifts g (f 0).arg rfl
  exact ⟨a, fun t => congrFun ha t⟩

private theorem square_arg (f : I × I → ℂ) (hf : Continuous f) (hn : ∀ t, f t ≠ 0) :
    ∃ a : C(I × I, ℝ), ∀ t, (a t : Real.Angle) = (f t).arg := by
  obtain ⟨a, ha⟩ := path_arg (fun t => f (0, t))
    (hf.comp (continuous_const.prodMk continuous_id)) (fun t => hn (0, t))
  let g := arg_map f hf hn
  have h : ∀ t, g (0, t) = (a t : Real.Angle) := fun t => (ha t).symm
  exact ⟨angle_cover.liftHomotopy g a h, fun t => congrFun
    (angle_cover.liftHomotopy_lifts g a h) t⟩

private theorem same_increment {f g : I → ℝ} (hf : Continuous f) (hg : Continuous g)
    {c : Real.Angle} (h : ∀ t, (f t : Real.Angle) = g t + c) :
    f 1 - f 0 = g 1 - g 0 := by
  have he : ∀ t : I, ((f t - f 0 : ℝ) : Real.Angle) = ((g t - g 0 : ℝ) : Real.Angle) := by
    intro t
    rw [Angle.coe_sub, Angle.coe_sub, h t, h 0]
    abel
  have := angle_cover.eq_of_comp_eq (hf.sub continuous_const) (hg.sub continuous_const)
    (funext he) 0 (by simp)
  exact congrFun this 1

/-- A continuous argument of an edge relative to a vertex outside the edge. -/
theorem exists_argument {a b k : ℂ} (e : Path a b) (h : ∀ t, e t ≠ k) :
    ∃ g : C(I, ℝ), ∀ t, (g t : Real.Angle) = (e t - k).arg :=
  path_arg (fun t => e t - k) (e.continuous.sub continuous_const) (fun t => sub_ne_zero.mpr (h t))

/-- The four changes of argument at the endpoints of two disjoint edges sum to zero
around their parameter square. -/
theorem square_increment {a b c d : ℂ} (e : Path a b) (f : Path c d)
    (h : ∀ s t, e s ≠ f t) (g₀ g₁ k₀ k₁ : C(I, ℝ))
    (hg₀ : ∀ t, (g₀ t : Real.Angle) = (e t - c).arg)
    (hg₁ : ∀ t, (g₁ t : Real.Angle) = (e t - d).arg)
    (hk₀ : ∀ t, (k₀ t : Real.Angle) = (f t - a).arg)
    (hk₁ : ∀ t, (k₁ t : Real.Angle) = (f t - b).arg) :
    (g₀ 1 - g₀ 0) - (g₁ 1 - g₁ 0) + (k₁ 1 - k₁ 0) - (k₀ 1 - k₀ 0) = 0 := by
  obtain ⟨u, hu⟩ := square_arg (fun p => e p.1 - f p.2)
    ((e.continuous.comp continuous_fst).sub (f.continuous.comp continuous_snd))
    (fun p => sub_ne_zero.mpr (h p.1 p.2))
  have h₀ := same_increment (f := fun s => u (s, 0)) (g := g₀)
    (u.continuous.comp (continuous_id.prodMk continuous_const)) g₀.continuous
    (c := 0) (fun t => by simp [hu, hg₀])
  have h₁ := same_increment (f := fun s => u (s, 1)) (g := g₁)
    (u.continuous.comp (continuous_id.prodMk continuous_const)) g₁.continuous
    (c := 0) (fun t => by simp [hu, hg₁])
  have hk (v : I) (k : C(I, ℝ)) (hK : ∀ t, (k t : Real.Angle) = (f t - e v).arg) :
      u (v, 1) - u (v, 0) = k 1 - k 0 := by
    apply same_increment (u.continuous.comp (continuous_const.prodMk continuous_id)) k.continuous
      (c := (π : Real.Angle))
    intro t
    change (u (v, t) : Real.Angle) = k t + (π : Real.Angle)
    rw [hu, hK]
    exact (congrArg (fun z : ℂ => (z.arg : Real.Angle)) (neg_sub (f t) (e v))).symm.trans
      (Complex.arg_neg_coe_angle (sub_ne_zero.mpr (h v t).symm))
  have h₂ := hk 1 k₁ (by simpa using hk₁)
  have h₃ := hk 0 k₀ (by simpa using hk₀)
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp4000
