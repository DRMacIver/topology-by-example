/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Training

/-!
# Comparison of successive unitary representations

The isometry identifies old orbit vectors. Projecting a new orbit
vector onto the embedded space gives a controlled approximation to
a multiple of some old orbit vector.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach.FreeStage

open FreeGroup

universe u v w z

open TopologyByExample.Banach.Unitary

variable {E : Type u} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
variable {G : Type*} [Group G] [MetricSpace G]
variable {n k : ℕ} {π : Γ →* E ≃ₗᵢ[ℂ] E} {v : E} {τ : Γ →* G}
variable {F : Type v} [NormedAddCommGroup F] [InnerProductSpace ℂ F]

/-- The coefficient of a unit vector controls the target displacement. -/
def Controls (n : ℕ) (π : Γ →* E ≃ₗᵢ[ℂ] E) (v : E) (τ : Γ →* G) : Prop :=
  ∀ w ∈ level n, Approximates (τ w) ⟪v, π w v⟫_ℂ (1 : G) (1 : ℂ)

variable [CompleteSpace E] [CompleteSpace F]
  {π' : Γ →* F ≃ₗᵢ[ℂ] F} {v' : F} {τ' : Γ →* G} {j : E →ₗᵢ[ℂ] F}

/-- Three compatibility requirements for a successor step. -/
structure Comparison (n : ℕ) (π : Γ →* E ≃ₗᵢ[ℂ] E) (v : E) (τ : Γ →* G)
    (π' : Γ →* F ≃ₗᵢ[ℂ] F) (v' : F) (τ' : Γ →* G) (j : E →ₗᵢ[ℂ] F) : Prop where
  target : ∀ w ∈ level n, τ' w = τ w
  vectors : ∀ w ∈ level n, j (π w v) = π' w v'
  control : ∀ w ∈ level (n + 1), ∃ z ∈ level n,
    Approximates (τ' w) (j.toContinuousLinearMap.adjoint (π' w v')) (τ z) (π z v)

namespace Comparison

variable (c : Comparison n π v τ π' v' τ' j)
include c

theorem base : j v = v' := by simpa using c.vectors 1 (level n).one_mem

theorem coefficient (w : Γ) (hw : w ∈ level n) : ⟪v', π' w v'⟫_ℂ = ⟪v, π w v⟫_ℂ := by
  rw [← c.vectors w hw, ← c.base, j.inner_map_map]

/-- Control of scalar coefficients persists through a comparison. -/
theorem controls (hv : ‖v‖ = 1) (h : Controls n π v τ) : Controls (n + 1) π' v' τ' := by
  intro w hw
  obtain ⟨z, hz, ha⟩ := c.control w hw
  have h' := ha.map (fun x ↦ ⟪v, x⟫_ℂ)
    (fun x r y ↦ by rw [inner_sub_right, ← Complex.coe_smul r y, inner_smul_right,
      ← Complex.coe_smul, smul_eq_mul])
    (fun x ↦ (norm_inner_le_norm v x).trans_eq (by rw [hv, one_mul]))
  rw [ContinuousLinearMap.adjoint_inner_right] at h'
  change Approximates _ ⟪j v, _⟫_ℂ _ _ at h'
  rw [c.base] at h'
  exact h'.trans (h z hz)

end Comparison

theorem adjoint_contract (j : E →ₗᵢ[ℂ] F) (y : F) :
    ‖j.toContinuousLinearMap.adjoint y‖ ≤ ‖y‖ := by
  apply (ContinuousLinearMap.le_opNorm _ y).trans
  apply mul_le_of_le_one_left (norm_nonneg _)
  rw [ContinuousLinearMap.adjoint.norm_map]
  exact j.toContinuousLinearMap.opNorm_le_bound zero_le_one fun x ↦ by simp

theorem adjoint_self (j : E →ₗᵢ[ℂ] F) (x : E) : j.toContinuousLinearMap.adjoint (j x) = x := by
  exact DFunLike.congr_fun j.adjoint_comp_self x

end TopologyByExample.Banach.FreeStage
