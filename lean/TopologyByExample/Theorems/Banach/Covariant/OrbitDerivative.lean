/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.OrbitDifference
import TopologyByExample.Theorems.Banach.Reflexivity.Hilbert
import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability

/-!
# Weak differentiation of a covariant Lipschitz orbit

The weak ultralimits of the difference quotients define a bounded
additive map. At an invariant vector this map intertwines the uniformly
bounded action with the orthogonal action.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Topology
open scoped InnerProductSpace
open TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.Banach.UniformlyBoundedAction.Covariant

variable {G K V : Type*} [Group G] [TopologicalSpace G]
  [NormedAddCommGroup K] [NormedSpace ℝ K] [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  {π : UniformlyBoundedAction G K} {U : IsometricRepresentation K V}
  {R : StrongLinearAction G V} {v : V}

/-- Covariance passes to each difference quotient at an invariant point. -/
theorem difference_act (h : π.Covariant U R) (hv : ∀ g, R.act g v = v)
    (g : G) (x : K) (n : ℕ) :
    U.difference v (π.act g x) n = R.act g (U.difference v x n) := by
  simp only [IsometricRepresentation.difference, map_smul, map_sub, h g, hv]

/-- Weak ultralimits of the difference quotients give a bounded additive
map intertwining the two group actions. -/
theorem exists_additive [CompleteSpace V] (h : π.Covariant U R) (hv : ∀ g, R.act g v = v)
    {B : ℝ} (hb : ∀ x, ‖U.act x v - v‖ ≤ B * ‖x‖) :
    ∃ d : K →+ V, (∀ x, ‖d x‖ ≤ B * ‖x‖) ∧ (∀ g x, d (π.act g x) = R.act g (d x)) ∧
      ∀ x w, Tendsto (fun n ↦ ⟪w, U.difference v x n⟫_ℝ) (hyperfilter ℕ) (𝓝 ⟪w, d x⟫_ℝ) := by
  choose d hd ht using fun x ↦ exists_forall_tendsto_dual (isReflexive_hilbert V)
    (hyperfilter ℕ) _ (U.norm_difference_le hb x)
  have hw (x : K) (w : V) :
      Tendsto (fun n ↦ ⟪w, U.difference v x n⟫_ℝ) (hyperfilter ℕ) (𝓝 ⟪w, d x⟫_ℝ) :=
    ht x (innerSL ℝ w)
  have ha (x y : K) : d (x + y) = d x + d y := by
    apply ext_inner_left ℝ
    intro w
    have h₁ := hw (x + y) w
    simp only [U.difference_add, inner_add_right] at h₁
    rw [inner_add_right]
    exact tendsto_nhds_unique h₁ ((hw x w).add
      (U.tendsto_inner_act Nat.hyperfilter_le_atTop (hw y) (U.norm_difference_le hb y) w x))
  have h₀ : d 0 = 0 := by simpa using ha 0 0
  refine ⟨{ toFun := d, map_zero' := h₀, map_add' := ha }, hd, ?_, hw⟩
  intro g x
  change d (π.act g x) = R.act g (d x)
  apply (SeparatingDual.eq_iff_forall_dual_eq (R := ℝ)).mpr
  intro f
  have he := ht (π.act g x) f
  simp only [h.difference_act hv] at he
  exact tendsto_nhds_unique he (ht x (f.comp (R.act g).toContinuousLinearMap))

end TopologyByExample.Banach.UniformlyBoundedAction.Covariant
