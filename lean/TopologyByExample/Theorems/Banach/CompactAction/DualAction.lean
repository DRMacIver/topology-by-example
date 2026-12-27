/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.StrongAction
public import Mathlib.Analysis.InnerProductSpace.Dual

/-!
# Weak-star models of group actions

An equivariant weak-star embedding in the dual of a Hilbert space
forces the following relation between pointwise limits of group
elements and of their inverses. The inverse limit must be injective
on the range of the forward limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Topology
open scoped InnerProductSpace

namespace TopologyByExample.Banach

variable {G X E : Type*} [Group G] [TopologicalSpace G] [TopologicalSpace X]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A bounded, injective equivariant map into a dual space, continuous
for the weak-star topology. It is an embedding when X is compact. -/
structure IsWeakStarModel (act : G → X → X) (π : StrongLinearAction G E)
    (α : X → StrongDual ℝ E) : Prop where
  /-- Continuity on each vector. -/
  continuous : ∀ v : E, Continuous fun x ↦ α x v
  /-- Distinct points are separated. -/
  injective : Function.Injective α
  /-- Uniform norm bound. -/
  bounded : ∃ M : ℝ, ∀ x, ‖α x‖ ≤ M
  /-- Equivariance for the contragredient action. -/
  equivariant : ∀ g x v, α (act g x) v = α x (π.act g⁻¹ v)

namespace IsWeakStarModel

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
  {act : G → X → X} {π : StrongLinearAction G H} {α : X → StrongDual ℝ H}

/-- Riesz representatives transform by the original orthogonal action. -/
theorem toDual_symm_act (h : IsWeakStarModel act π α) (g : G) (x : X) :
    (InnerProductSpace.toDual ℝ H).symm (α (act g x)) =
      π.act g ((InnerProductSpace.toDual ℝ H).symm (α x)) := by
  apply ext_inner_right ℝ
  intro v
  rw [InnerProductSpace.toDual_symm_apply, h.equivariant, ← InnerProductSpace.toDual_symm_apply]
  conv_rhs =>
    rhs
    rw [← π.one_act v, ← mul_inv_cancel g, π.mul_act]
  exact ((π.act g).inner_map_map _ _).symm

/-- For pointwise limits of transformations and their inverses in a Hilbert
model, the inverse limit is injective on the forward limit's range. -/
theorem eq_of_inverse_limits (h : IsWeakStarModel act π α) {I : Type*} {l : Filter I}
    [l.NeBot] {u : I → G} {T S : X → X}
    (ht : ∀ x, Tendsto (fun i ↦ act (u i) x) l (𝓝 (T x)))
    (hs : ∀ y, Tendsto (fun i ↦ act (u i)⁻¹ y) l (𝓝 (S y)))
    {x y : X} (he : S (T x) = S (T y)) : T x = T y := by
  let β (z : X) := (InnerProductSpace.toDual ℝ H).symm (α z)
  have hadj (a b : X) : ⟪β (T a), β b⟫_ℝ = ⟪β a, β (S b)⟫_ℝ := by
    have h₁ := ((h.continuous (β b)).tendsto _).comp (ht a)
    have h₂ := ((h.continuous (β a)).tendsto _).comp (hs b)
    have hh (g : G) : α (act g a) (β b) = α (act g⁻¹ b) (β a) := by
      rw [h.equivariant, show π.act g⁻¹ (β b) = β (act g⁻¹ b) from
        (h.toDual_symm_act _ _).symm]
      simp only [β, ← InnerProductSpace.toDual_symm_apply (𝕜 := ℝ) (E := H)]
      exact real_inner_comm _ _
    rw [real_inner_comm _ (β a)]
    simp only [β, InnerProductSpace.toDual_symm_apply]
    exact tendsto_nhds_unique (h₁.congr' (Eventually.of_forall fun i ↦ hh (u i))) h₂
  have he' : β (T x) = β (T y) := by
    apply sub_eq_zero.mp
    apply inner_self_eq_zero (𝕜 := ℝ) |>.mp
    simp only [inner_sub_left, inner_sub_right, hadj, he, sub_self]
  exact h.injective ((InnerProductSpace.toDual ℝ H).symm.injective he')

end IsWeakStarModel

end TopologyByExample.Banach
