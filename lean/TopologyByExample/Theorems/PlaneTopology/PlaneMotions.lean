/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Calculus.FDeriv.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Topology.Homeomorph.Defs
import TopologyByExample.Theorems.ComplexDynamics.PlaneSchottky
import MLC.SlodE

/-!
# Holomorphic motions on arbitrary parameter discs

Use Słodkowski's theorem in Kurik's formalisation to extend a
motion of any subset of the plane to homeomorphisms of the plane.
Both the action and the inverse action are jointly continuous.
The parameter disc need not be centred at zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Metric Set Topology

namespace TopologyByExample

/-- A holomorphic motion of a planar set over a parameter domain,
based at a specified point. -/
structure IsHolomorphicMotion (A U : Set ℂ) (c : ℂ) (m : ℂ → A → ℂ) : Prop where
  /-- The base parameter belongs to the domain. -/
  mem : c ∈ U
  /-- No point is moved at the base parameter. -/
  base : ∀ x, m c x = x.val
  /-- No two points collide. -/
  injective : ∀ b ∈ U, Injective (m b)
  /-- Every point moves holomorphically in the parameter. -/
  holomorphic : ∀ x, DifferentiableOn ℂ (fun b ↦ m b x) U

/-- A holomorphic motion extended to ambient homeomorphisms. -/
structure IsPlaneMotion (U : Set ℂ) (c : ℂ) (H : ℂ → ℂ ≃ₜ ℂ) : Prop where
  /-- The base parameter belongs to the domain. -/
  mem : c ∈ U
  /-- Normalisation at the base parameter. -/
  base : ∀ z, H c z = z
  /-- Holomorphic dependence for the forward motion. -/
  holomorphic : ∀ z, DifferentiableOn ℂ (fun b ↦ H b z) U
  /-- Joint continuity of evaluation. -/
  continuousOn : ContinuousOn (fun p : ℂ × ℂ ↦ H p.1 p.2) (U ×ˢ univ)
  /-- Joint continuity of the inverse evaluation. -/
  continuousOn_symm : ContinuousOn (fun p : ℂ × ℂ ↦ (H p.1).symm p.2) (U ×ˢ univ)

variable {A : Set ℂ} {c : ℂ} {r : ℝ} {m : ℂ → A → ℂ}

/-- Słodkowski extension, in the original parameter and dynamical
coordinates. -/
theorem IsHolomorphicMotion.exists_planeMotion (h : IsHolomorphicMotion A (ball c r) c m) :
    ∃ H, IsPlaneMotion (ball c r) c H ∧ ∀ b ∈ ball c r, ∀ x : A, H b x.val = m b x := by
  classical
  have hr : 0 < r := by simpa only [mem_ball, dist_self] using h.mem
  let F (b z : ℂ) := if hz : z ∈ A then m b ⟨z, hz⟩ else z
  have hf (b : ℂ) (z : A) : F b z.val = m b z := by simp [F, z.property]
  have hd (z) (hz : z ∈ A) : DifferentiableOn ℂ (fun b ↦ F b z) (ball c r) :=
    (h.holomorphic ⟨z, hz⟩).congr (fun b _ ↦ hf b ⟨z, hz⟩)
  have hi (b) (hb : b ∈ ball c r) : InjOn (F b) A := by
    intro z hz w hw he
    exact congrArg Subtype.val (h.injective b hb
      (((hf b ⟨z, hz⟩).symm.trans he).trans (hf b ⟨w, hw⟩)))
  obtain ⟨M, hm⟩ := MLC.Slod.ext plane_schottky hr hd hi
    (fun z hz ↦ (hf c ⟨z, hz⟩).trans (h.base _))
  obtain ⟨h₁, h₂⟩ := MLC.Slod.rescale_motion (μ₀ := c) M hr
  refine ⟨fun b ↦ M.H ((b - c) / r), ⟨h.mem, ?_, ?_, h₁, h₂⟩, ?_⟩
  · intro z
    rw [sub_self, zero_div]
    exact M.start z
  · intro z
    refine (M.hol z).comp (f := fun b : ℂ ↦ (b - c) / r) (by fun_prop) ?_
    intro b hb
    exact (MLC.Slod.rescale_maps (μ₀ := c) hr
      (show (b, z) ∈ ball c r ×ˢ univ from ⟨hb, mem_univ _⟩)).1
  · intro b hb z
    exact (hm _ z.property b hb).trans (hf b z)

end TopologyByExample
