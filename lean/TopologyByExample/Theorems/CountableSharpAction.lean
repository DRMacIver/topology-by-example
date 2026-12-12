/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Counting autohomeomorphisms of uniquely homogeneous spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

/-- In a nonempty uniquely homogeneous space evaluation at one point determines
the entire homeomorphism. -/
theorem countable_uniquelyHomogeneous_countableHomeo {X : Type*} [TopologicalSpace X]
    [Countable X] [UniquelyHomogeneousSpace X] : CountableHomeomorphismGroup X := by
  rcases isEmpty_or_nonempty X with h | h
  · have : Subsingleton (X ≃ₜ X) := ⟨fun f g ↦ Homeomorph.ext fun x ↦ isEmptyElim x⟩
    exact ⟨inferInstance⟩
  obtain ⟨x⟩ := h
  exact ⟨Function.Injective.countable (f := fun g : X ≃ₜ X ↦ g x) fun f g he ↦
    (UniquelyHomogeneousSpace.out x (g x)).unique he rfl⟩

end TopologyByExample.HomeoGroups
