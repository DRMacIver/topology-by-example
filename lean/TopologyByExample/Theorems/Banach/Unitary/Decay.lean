/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Adjoin

/-!
# Decay in a new generator

The number of occurrences of the new letter controls the norm of a
product. Splitting at its first occurrence moves a finite-rank operator
to the left-hand vector of an inner product.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach.FreeStage

open FreeGroup hiding map_inv map_mul map_one

universe u v w z

open TopologyByExample.Banach.Unitary

variable {E : Type u} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
variable {G : Type*} [Group G] [MetricSpace G]
variable {n k : ℕ} {π : Γ →* E ≃ₗᵢ[ℂ] E} {v : E} {τ : Γ →* G}

variable (t : Test n π v τ k)

theorem Test.decay (l : List Letter) (x : E) :
    ‖t.system.along l x‖ ≤ factor k ^ count n l * ‖x‖ := by
  induction l with
  | nil => simp [count]
  | cons a l ih =>
    rw [FreeContractions.along_cons]
    by_cases ha : a.1 = n
    · obtain ⟨i, d⟩ := a
      change i = n at ha
      subst i
      have hc : count n ((n, d) :: l) = count n l + 1 := by simp [count]
      rw [t.system_new, hc, pow_succ', mul_assoc]
      exact (t.bound _).trans (mul_le_mul_of_nonneg_left ih (factor_nonneg k))
    have hc : count n (a :: l) = count n l := by simp [count, ha]
    rw [hc]
    exact (t.system.norm_le _ _).trans ih

/-- The vector serving as the new first argument after peeling off a prefix. -/
def peeled (t : Test n π v τ k) (x : E) (g : Γ) := t.T.op (π g x)

theorem inner_step (x : E) {u : List Letter} (hu : Below n u) (b : Bool) (l : List Letter) :
    ⟪x, t.system.along (u ++ (n, b) :: l) v⟫_ℂ =
      ⟪peeled t x (mk u)⁻¹, t.system.along l v⟫_ℂ := by
  rw [FreeContractions.along_append, FreeContractions.along_cons, t.along_old hu,
    t.system_new, peeled, t.T.symm, map_inv, LinearIsometryEquiv.inner_map_eq_flip]
  rfl

theorem norm_coefficient (hv : ‖v‖ = 1) (x : E) (l : List Letter) :
    ‖⟪x, t.system.along l v⟫_ℂ‖ ≤ ‖x‖ := by
  apply (norm_inner_le_norm _ _).trans
  exact mul_le_of_le_one_right (norm_nonneg _) ((t.system.norm_along _ _).trans_eq hv)

theorem Test.trained (hv : ‖v‖ = 1) (hk : k ≤ n) {w : Γ} (hw : w ∈ train k) :
    let v' := t.system.root v
    let π' := t.system.dilation
    ⟪π' w v', π' (of n) (π' w v')⟫_ℂ = (factor k : ℂ) := by
  dsimp only
  rw [t.dilation_old (train_level hk hw), FreeContractions.inner_dilation,
    FreeContractions.reduced, toWord_of, FreeContractions.along_cons, t.system_new,
    FreeContractions.along_nil, t.fixed w hw, ← Complex.coe_smul, inner_smul_right,
    inner_self_eq_norm_sq_to_K, LinearIsometryEquiv.norm_map, hv]
  simp

end TopologyByExample.Banach.FreeStage
