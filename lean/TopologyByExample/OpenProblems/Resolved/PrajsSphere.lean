/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Opit2Ch18To37
import Mathlib.Topology.Compactification.OnePoint.Sphere

/-!
# Two descriptions of the sphere in Prajs's question

TBE-OP-1659 uses the coordinate equation for the unit sphere.
TBE-OP-0251 uses the one-point compactification of the plane.
Stereographic projection identifies these models. The formulations of simple
connectivity also agree, since a homotopy ending in a constant map determines
its final value by evaluation at the point 1 of the circle.

This file was written by Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.PrajsSphere

open PearlTopologyProceedings2 Opit2Ch18To37

private noncomputable def sphereModel : OnePoint (Fin 2 → ℝ) ≃ₜ TwoSphere := by
  let e := onePointEquivSphereOfFinrankEq (ι := Fin 3) (V := Fin 2 → ℝ) (by simp)
  refine e.trans ((EuclideanSpace.equiv (Fin 3) ℝ).toHomeomorph.subtype ?_)
  intro x
  change x ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 ↔
    x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 = 1
  rw [mem_sphere_zero_iff_norm, ← sq_eq_sq₀ (norm_nonneg x) zero_le_one, one_pow,
    EuclideanSpace.real_norm_sq_eq, Fin.sum_univ_three]

private theorem simple_iff (X : Type) [TopologicalSpace X] :
    IsSimplyConnected X ↔ IsSimplyConnectedContinuum X := by
  constructor
  · rintro ⟨hm, hp, hs⟩
    refine ⟨hm, hp, ?_⟩
    intro γ hγ
    obtain ⟨y, H, hc, h₀, h₁⟩ := hs γ hγ
    exact ⟨H, hc, h₀, fun z w => (h₁ z).trans (h₁ w).symm⟩
  · rintro ⟨hm, hp, hs⟩
    refine ⟨hm, hp, ?_⟩
    intro γ hγ
    obtain ⟨H, hc, h₀, h₁⟩ := hs γ hγ
    exact ⟨H (1, 1), H, hc, h₀, fun z => h₁ z 1⟩

/-- The sphere model and the encoding of the final constant do not affect the question. -/
public theorem op1659 :
    PrajsSimplyConnectedHomogeneousInR3IsTwoSphere ↔ PrajsSimplyConnectedHomogeneousInR3IsS2 := by
  constructor
  · intro h X hs hh
    obtain ⟨e⟩ := h X ((simple_iff X).mpr hs) hh
    exact ⟨e.trans sphereModel.symm⟩
  · intro h X hs hh
    obtain ⟨e⟩ := h X ((simple_iff X).mp hs) hh
    exact ⟨e.trans sphereModel⟩

end TopologyByExample.OpenProblems.Solutions.PrajsSphere
