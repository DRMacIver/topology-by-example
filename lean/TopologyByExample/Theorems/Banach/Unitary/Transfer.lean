/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Comparison

/-!
# Persistence of earlier tests

Extend the operator by zero on the orthogonal complement. The same
target neighborhood still works on all the new orbit vectors by
transitivity of the approximation estimate.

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

omit [Group G] in
theorem Approximates.linear {g h : G} {x y : E} (a : Approximates g x h y)
    (f : E →L[ℂ] F) (hf : ∀ z, ‖f z‖ ≤ ‖z‖) :
    Approximates g (f x) h (f y) :=
  a.map f (fun z r w ↦ by rw [map_sub, f.map_smul_of_tower]) hf

omit [Group G] in
theorem Approximates.iso {g h : G} {x y : E} (a : Approximates g x h y)
    (j : E →ₗᵢ[ℂ] F) : Approximates g (j x) h (j y) :=
  a.linear j.toContinuousLinearMap (fun z ↦ (j.norm_map z).le)

variable [CompleteSpace E] [CompleteSpace F]
  {π' : Γ →* F ≃ₗᵢ[ℂ] F} {v' : F} {τ' : Γ →* G} {j : E →ₗᵢ[ℂ] F}
  [IsIsometricSMul G G]

/-- Carry a test over to the next stage with its neighborhood unchanged. -/
def Test.transfer (t : Test n π v τ k) (hk : k ≤ n)
    (c : Comparison n π v τ π' v' τ' j) : Test (n + 1) π' v' τ' k where
  T := t.T.extend j (level_mono n.le_succ) c.vectors
  bound x := by
    rw [FiniteTest.extend_apply, j.norm_map]
    exact (t.bound _).trans (mul_le_mul_of_nonneg_left (adjoint_contract j x) (factor_nonneg k))
  fixed w hw := by
    rw [← c.vectors w (train_level hk hw), FiniteTest.extend_apply, adjoint_self, t.fixed w hw,
      ← Complex.coe_smul, map_smul, Complex.coe_smul]
  U := t.U
  open_U := t.open_U
  one := t.one
  full := t.full
  control b hb w hw := by
    obtain ⟨u, hu, ha⟩ := c.control w hw
    obtain ⟨z, hz, he⟩ := t.control b hb u hu
    refine ⟨z, level_mono n.le_succ hz, ?_⟩
    rw [FiniteTest.extend_apply, c.target z hz, ← c.vectors z hz]
    exact ((((ha.linear t.T.op t.contract).left b).trans he).iso j)

end TopologyByExample.Banach.FreeStage
