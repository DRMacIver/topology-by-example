/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupOperators

/-!
# Point stabilizers in a closed extension

Restriction identifies the homeomorphisms of a closed extension with those of the original space,
and the added point is always fixed. So a point of the original space has the same stabilizer in
both spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- For nonempty `X`, every point of `ClosedExtension X` is fixed by a nonidentity homeomorphism
iff every point of `X` is. -/
theorem closedExtension_stabilizers_iff [Nonempty X] :
    (∀ z : ClosedExtension X, ∃ e : ClosedExtension X ≃ₜ ClosedExtension X,
      e z = z ∧ e ≠ Homeomorph.refl _) ↔
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  have lift_ne {f : X ≃ₜ X} (hf : f ≠ Homeomorph.refl X) :
      closedExtensionLift f ≠ Homeomorph.refl _ := fun h ↦ hf <| Homeomorph.ext fun x ↦
    ClosedExtension.some_injective (congrArg (fun k ↦ k (ClosedExtension.some x)) h)
  constructor
  · intro h x
    obtain ⟨e, he, hne⟩ := h (ClosedExtension.some x)
    obtain ⟨f, rfl⟩ := closedExtensionHomeoEquiv.symm.surjective e
    refine ⟨f, ClosedExtension.some_injective he, ?_⟩
    rintro rfl
    refine hne (Homeomorph.ext fun z ↦ ?_)
    cases z with
    | point => rfl
    | coe x => rfl
  · intro h z
    cases z with
    | point =>
      obtain ⟨x⟩ := ‹Nonempty X›
      obtain ⟨f, -, hf⟩ := h x
      exact ⟨closedExtensionLift f, rfl, lift_ne hf⟩
    | coe x =>
      obtain ⟨f, hx, hf⟩ := h x
      exact ⟨closedExtensionLift f, congrArg ClosedExtension.some hx, lift_ne hf⟩

end TopologyByExample.HomeoGroups
