/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.Topology.Algebra.ConstMulAction

/-!
# Permutation and covering actions on powers

A permutation of factors acts on a tuple by precomposing with the
inverse permutation. A semidirect product adds an independent action
in each coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FlatBundle

variable {Γ ι : Type*} [Group Γ] (ρ : Γ →* Equiv.Perm ι)

/-- Reindex the factors using a permutation action. -/
@[instance_reducible] def reindex (X : Type*) : MulAction Γ (ι → X) where
  smul g x i := x ((ρ g)⁻¹ i)
  one_smul x := by
    funext i
    change x ((ρ 1)⁻¹ i) = x i
    rw [map_one, inv_one, Equiv.Perm.one_apply]
  mul_smul g h x := by
    funext i
    change x ((ρ (g * h))⁻¹ i) = x ((ρ h)⁻¹ ((ρ g)⁻¹ i))
    rw [map_mul, mul_inv_rev, Equiv.Perm.mul_apply]

theorem continuous_reindex (X : Type*) [TopologicalSpace X] :
    let := reindex ρ X
    ContinuousConstSMul Γ (ι → X) := by
  let := reindex ρ X
  exact ⟨fun g ↦ continuous_pi fun i ↦ continuous_apply ((ρ g)⁻¹ i)⟩

variable {φ : Γ →* MulAut (ι → Γ)} (hφ : ∀ g a i, φ g a i = a ((ρ g)⁻¹ i))
  (V : Type*) [MulAction Γ V]

/-- Combine independent coordinate actions with an action on the base
which permutes the coordinates. -/
@[instance_reducible] def onProduct (hφ : ∀ g a i, φ g a i = a ((ρ g)⁻¹ i)) :
    MulAction ((ι → Γ) ⋊[φ] Γ) (V × (ι → V)) where
  smul g z := (g.right • z.1, fun i ↦ g.left i • z.2 ((ρ g.right)⁻¹ i))
  one_smul z := by
    change ((1 : Γ) • z.1, fun i ↦ (1 : Γ) • z.2 ((ρ 1)⁻¹ i)) = z
    simp only [map_one, inv_one, Equiv.Perm.one_apply, one_smul]
  mul_smul g h z := by
    refine Prod.ext (mul_smul g.right h.right z.1) (funext fun i ↦ ?_)
    change (g.left i * φ g.right h.left i) • z.2 ((ρ (g.right * h.right))⁻¹ i) =
      g.left i • h.left ((ρ g.right)⁻¹ i) • z.2 ((ρ h.right)⁻¹ ((ρ g.right)⁻¹ i))
    rw [hφ, map_mul, mul_inv_rev, Equiv.Perm.mul_apply, mul_smul]

theorem continuous_onProduct [TopologicalSpace V] [ContinuousConstSMul Γ V] :
    let := onProduct ρ V hφ
    ContinuousConstSMul ((ι → Γ) ⋊[φ] Γ) (V × (ι → V)) := by
  let := onProduct ρ V hφ
  exact ⟨fun g ↦ ((continuous_const_smul g.right).comp continuous_fst).prodMk
    (continuous_pi fun i ↦ (continuous_const_smul (g.left i)).comp
      ((continuous_apply ((ρ g.right)⁻¹ i)).comp continuous_snd))⟩

end TopologyByExample.FlatBundle
