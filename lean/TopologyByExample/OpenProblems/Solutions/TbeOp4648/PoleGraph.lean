/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Topology.UniformSpace.Pi
import Mathlib.Tactic

/-!
# A complete uniform space over a subset of the complex plane

Add a reciprocal coordinate at each missing point to obtain a closed graph.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4648

/-- The identity coordinate and one reciprocal coordinate per missing point. -/
abbrev Index (S : Set ℂ) := Option ↥(Sᶜ)

/-- Coordinates of a point of the plane in the graph model. -/
def coord (S : Set ℂ) (z : ℂ) : Index S → ℂ
  | none => z
  | some a => (z - a.val)⁻¹

/-- The graph on the prescribed set, with the product subspace uniformity. -/
abbrev PoleSpace (S : Set ℂ) := range (fun x : S ↦ coord S x.val)

/-- Lift a point to the graph. -/
def polePoint {S : Set ℂ} (x : S) : PoleSpace S := ⟨coord S x.val, x, rfl⟩

/-- Every point of the graph comes from the prescribed set. -/
theorem polePoint_surjective (S : Set ℂ) : Function.Surjective (polePoint (S := S)) := by
  rintro ⟨_, x, rfl⟩
  exact ⟨x, rfl⟩

/-- The graph is the common closed solution set of one polynomial equation per pole. -/
theorem isClosed_poleGraph (S : Set ℂ) : IsClosed (range (fun x : S ↦ coord S x.val)) := by
  have heq : range (fun x : S ↦ coord S x.val) =
      ⋂ a : ↥(Sᶜ), {v : Index S → ℂ | (v none - a.val) * v (some a) = 1} := by
    ext v
    constructor
    · rintro ⟨x, rfl⟩
      apply mem_iInter.mpr
      intro a
      have hxa : x.val ≠ a.val := fun h ↦ a.property (h ▸ x.property)
      exact mul_inv_cancel₀ (sub_ne_zero.mpr hxa)
    · intro hv
      have h (a : ↥(Sᶜ)) : (v none - a.val) * v (some a) = 1 := mem_iInter.mp hv a
      have hmem : v none ∈ S := by
        by_contra hn
        simpa using h ⟨v none, hn⟩
      refine ⟨⟨v none, hmem⟩, funext fun i ↦ ?_⟩
      cases i with
      | none => rfl
      | some a =>
        exact ((eq_inv_of_mul_eq_one_right (h a))).symm
  rw [heq]
  exact isClosed_iInter fun a ↦ isClosed_eq
    (((continuous_apply none).sub continuous_const).mul (continuous_apply (some a)))
      continuous_const

/-- The pole graph is complete as a closed subspace of the product. -/
instance (S : Set ℂ) : CompleteSpace (PoleSpace S) := (isClosed_poleGraph S).completeSpace_coe

end TopologyByExample.OpenProblems.Solutions.TbeOp4648

end
