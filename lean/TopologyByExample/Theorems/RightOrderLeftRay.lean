/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Theorems.RightOrderTopologies

/-!
# The left ray topology on `ω₁` as a right order topology

The left ray topology on `ω₁` (`TopologyByExample.LeftRay`, whose open sets are the lower sets of
`ω₁`) is the right order topology of `ω₁` with its order reversed:
`TopologyByExample.RightOrderTopologies.leftRayHomeomorph : LeftRay ≃ₜ WithUpper OmegaOneᵒᵈ`
(`TopologyByExample.RightOrderTopologies.exists_leftRay_homeomorph`).
In `ω₁` every countable ordinal `x` has a successor, so the closed ray `{y : y ≤ x}` is the open
ray `{y : y < x + 1}`, and every lower set is a union of such rays.

So the left ray topology on `ω₁` is the right order topology of an order with a greatest element
and no least element, in which every nonempty subset has a greatest element and no countable
subset is coinitial; the general theorems about right order topologies apply to it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

namespace RightOrderTopologies

/-- In `ω₁` reversed, every closed ray is an open ray: the countable ordinals `≤ x` are those
`< z`, where `z` is the least countable ordinal above `x`. -/
theorem omegaOne_dual_exists_Ioi_eq (x : OmegaOneᵒᵈ) : ∃ a, Ioi a = Ici x := by
  obtain ⟨z, hz, hmin⟩ := wellFounded_lt.has_min (Ioi (OrderDual.ofDual x)) (exists_gt _)
  refine ⟨OrderDual.toDual z, ext fun y ↦ ?_⟩
  change OrderDual.ofDual y < z ↔ OrderDual.ofDual y ≤ OrderDual.ofDual x
  refine ⟨fun hyz ↦ ?_, fun hyx ↦ hyx.trans_lt hz⟩
  by_contra! hxy
  exact hmin _ hxy hyz

/-- The left ray topology on `ω₁` is homeomorphic to the right order topology of `ω₁` with its
order reversed. -/
noncomputable def leftRayHomeomorph : LeftRay ≃ₜ WithUpper OmegaOneᵒᵈ where
  toEquiv := LeftRay.orderIsoOmegaOne.toEquiv.trans (OrderDual.toDual.trans WithUpper.toUpper)
  continuous_toFun := by
    refine continuous_def.2 fun s hs ↦ ?_
    rw [Topology.IsLowerSet.isOpen_iff_isLowerSet]
    intro a b hab hb
    exact IsUpper.isUpperSet_of_isOpen hs (show (b : OmegaOneᵒᵈ) ≤ (a : OmegaOneᵒᵈ) from hab) hb
  continuous_invFun := by
    refine continuous_def.2 fun t ht ↦ ?_
    rw [Topology.IsLowerSet.isOpen_iff_isLowerSet] at ht
    refine IsUpper.isOpen_of_isUpperSet (α := WithUpper OmegaOneᵒᵈ)
      omegaOne_dual_exists_Ioi_eq fun a b hab ha ↦ ?_
    exact ht hab ha

/-- **The left ray topology on `ω₁` is the right order topology of `ω₁` reversed**: the map
sending each countable ordinal to itself, in `ω₁` with the reversed order, is a homeomorphism. -/
theorem exists_leftRay_homeomorph :
    ∃ e : LeftRay ≃ₜ WithUpper OmegaOneᵒᵈ,
      ∀ x : LeftRay, e x = WithUpper.toUpper (OrderDual.toDual (LeftRay.orderIsoOmegaOne x)) :=
  ⟨leftRayHomeomorph, fun _ ↦ rfl⟩

end RightOrderTopologies

end TopologyByExample
