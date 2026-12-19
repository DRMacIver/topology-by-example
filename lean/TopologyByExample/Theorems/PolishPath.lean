/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishPathOpen
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.ContinuousMap.Algebra

/-!
# Endpoint evaluation on the based path group

Paths starting at the identity form a closed subgroup in the compact-open
topology. For a path connected Polish group, evaluation at the other endpoint
is an open surjection. Applying this to paths with range in an open set gives
local path connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologicalSpace Function Set unitInterval

namespace TopologyByExample.PolishGroup

variable {G : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

variable (G) in
/-- The subgroup of paths starting at the identity, with pointwise multiplication. -/
def basedPaths : Subgroup C(I, G) where
  carrier := {γ | γ 0 = 1}
  one_mem' := rfl
  mul_mem' := by
    intro f g hf hg
    change f 0 * g 0 = 1
    rw [show f 0 = 1 from hf, show g 0 = 1 from hg, one_mul]
  inv_mem' := by
    intro f hf
    change (f 0)⁻¹ = 1
    rw [show f 0 = 1 from hf, inv_one]

/-- The compact-open topology makes the based paths a topological group,
even for a noncommutative target. -/
theorem basedPaths_isTopologicalGroup : IsTopologicalGroup (basedPaths G) := by
  have : IsTopologicalGroup C(I, G) :=
    { continuous_inv := ContinuousMap.continuous_of_continuous_uncurry _
        (show Continuous (fun p : C(I, G) × I ↦ (p.1 p.2)⁻¹) from continuous_eval.inv) }
  infer_instance

/-- The identity condition on the start of a path defines a closed subgroup. -/
theorem isClosed_basedPaths [T1Space G] : IsClosed (basedPaths G : Set C(I, G)) :=
  isClosed_singleton.preimage (continuous_eval_const 0)

/-- Based paths in a Polish group form a Polish space. -/
theorem basedPaths_polishSpace [PolishSpace G] : PolishSpace (basedPaths G) := by
  let := upgradeIsCompletelyMetrizable G
  have : PolishSpace C(I, G) := by infer_instance
  exact isClosed_basedPaths.polishSpace

/-- The endpoint homomorphism of the based path group. -/
def endpoint : basedPaths G →* G where
  toFun γ := γ.val 1
  map_one' := rfl
  map_mul' _ _ := rfl

/-- Evaluation at the final point is continuous in the compact-open topology. -/
theorem continuous_endpoint : Continuous (endpoint (G := G)) :=
  (continuous_eval_const (1 : I)).comp continuous_subtypeVal

/-- A path from the identity to each group element gives surjectivity. -/
theorem surjective_endpoint [PathConnectedSpace G] : Surjective (endpoint (G := G)) := by
  intro x
  obtain ⟨γ⟩ := PathConnectedSpace.joined (1 : G) x
  exact ⟨⟨γ.toContinuousMap, γ.source⟩, γ.target⟩

/-- In a path connected Polish group, endpoint evaluation on based paths is open. -/
theorem isOpenMap_endpoint [PolishSpace G] [PathConnectedSpace G] :
    IsOpenMap (endpoint (G := G)) := by
  have : IsTopologicalGroup (basedPaths G) := basedPaths_isTopologicalGroup
  have : PolishSpace (basedPaths G) := basedPaths_polishSpace
  exact isOpenMap_of_surjective endpoint continuous_endpoint surjective_endpoint

/-- Path components are translates of sets of endpoints of based paths. -/
theorem pathComponentIn_eq_image (x : G) (U : Set G) :
    pathComponentIn U x = (x * ·) '' (endpoint ''
      {γ : basedPaths G | range γ.val ⊆ (x * ·) ⁻¹' U}) := by
  ext y
  constructor
  · rintro ⟨γ, hγ⟩
    let f : C(I, G) := ⟨fun t ↦ x⁻¹ * γ t, continuous_const.mul γ.continuous⟩
    have hf : f 0 = 1 := by simp [f]
    refine ⟨f 1, ⟨⟨f, hf⟩, ?_, rfl⟩, by simp [f]⟩
    rintro _ ⟨t, rfl⟩
    change x * (x⁻¹ * γ t) ∈ U
    simpa only [mul_inv_cancel_left] using hγ t
  · rintro ⟨_, ⟨γ, hγ, rfl⟩, rfl⟩
    have h0 : γ.val 0 = 1 := γ.property
    refine ⟨⟨⟨fun t ↦ x * γ.val t, continuous_const.mul γ.val.continuous⟩,
      by simp [h0], rfl⟩, fun t ↦ ?_⟩
    exact hγ (mem_range_self t)

/-- Every path connected Polish group is locally path connected. -/
theorem locallyPathConnectedSpace [PolishSpace G] [PathConnectedSpace G] :
    LocallyPathConnectedSpace G := by
  refine locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr fun x U hu ↦ ?_
  rw [pathComponentIn_eq_image]
  exact isOpenMap_mul_left x _ (isOpenMap_endpoint _
    ((ContinuousMap.isOpen_setOfPred_range_subset (hu.preimage (continuous_const_mul x))).preimage
      continuous_subtypeVal))

end TopologyByExample.PolishGroup
