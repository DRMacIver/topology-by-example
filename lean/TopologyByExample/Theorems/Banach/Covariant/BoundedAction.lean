/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.StrongAction
public import TopologyByExample.Theorems.Banach.Asplund.Pointwise

/-!
# Uniformly bounded linear actions and covariance

A uniformly bounded linear action comes with a common positive bound
on all acting operators. In a representation of a semidirect product
the actions of the two factors satisfy a covariance identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Banach

/-- A linear action of a group with a uniform operator norm bound. -/
structure UniformlyBoundedAction (G K : Type*) [Group G] [NormedAddCommGroup K]
    [NormedSpace ℝ K] where
  /-- The linear transformations. -/
  act : G →* (K ≃ₗ[ℝ] K)
  /-- A bound on their operator norms. -/
  bound : ℝ
  /-- The chosen bound is positive. -/
  bound_pos : 0 < bound
  /-- All transformations respect the common bound. -/
  norm_act_le : ∀ g x, ‖act g x‖ ≤ bound * ‖x‖

namespace UniformlyBoundedAction

variable {G K V : Type*} [Group G] [NormedAddCommGroup K] [NormedSpace ℝ K]
  [NormedAddCommGroup V] [NormedSpace ℝ V] (π : UniformlyBoundedAction G K)

/-- The inverse operator bound gives a lower estimate. -/
theorem le_bound_mul_norm_act (g : G) (x : K) : ‖x‖ ≤ π.bound * ‖π.act g x‖ := by
  have h := π.norm_act_le g⁻¹ (π.act g x)
  rwa [← mul_apply_eq_comp, ← map_mul, inv_mul_cancel, map_one, one_apply_eq_self] at h

/-- The two factor actions in a semidirect product satisfy this identity. -/
def Covariant [TopologicalSpace G] (U : IsometricRepresentation K V)
    (R : StrongLinearAction G V) : Prop :=
  ∀ g x v, R.act g (U.act x v) = U.act (π.act g x) (R.act g v)

end UniformlyBoundedAction

end TopologyByExample.Banach
