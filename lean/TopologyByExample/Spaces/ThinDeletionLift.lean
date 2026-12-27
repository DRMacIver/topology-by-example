/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionDense

/-!
# Lifting and reflecting homeomorphisms

Homeomorphisms transport the entire deletion ideal. For regular
originals the regular-open topology recovers both original spaces,
so every homeomorphism also descends.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {κ : Cardinal.{0}}

theorem preimage_mem (e : X ≃ₜ Y) {N : Set Y} (h : N ∈ ideal Y κ) :
    e ⁻¹' N ∈ ideal X κ := by
  obtain ⟨hn, hc⟩ := mem_ideal.mp h
  refine ⟨?_, (mk_preimage_of_injective _ _ e.injective).trans hc⟩
  rw [IsNowhereDense, ← e.preimage_closure, ← e.preimage_interior, hn, preimage_empty]

theorem continuous_lift (e : X ≃ₜ Y) :
    Continuous (fun x : Space X κ ↦ (toBase.symm (e (toBase x)) : Space Y κ)) := by
  refine continuous_def.mpr fun W hw ↦ isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, hy, E, he, hs⟩ := isOpen_iff.mp hw _ hx
  exact ⟨e ⁻¹' U, hu.preimage e.continuous, hy, _, preimage_mem e he,
    fun z hz ↦ hs (a := e z) hz⟩

/-- A homeomorphism between the originals acts on the refinements. -/
noncomputable def lift (κ : Cardinal.{0}) (e : X ≃ₜ Y) : Space X κ ≃ₜ Space Y κ where
  toEquiv := (toBase.trans e.toEquiv).trans toBase.symm
  continuous_toFun := continuous_lift e
  continuous_invFun := continuous_lift e.symm

theorem continuous_original [RegularSpace Y] {f : X → Y} :
    Continuous (f ∘ (toBase : Space X κ ≃ X)) ↔ Continuous f :=
  ⟨fun h ↦ codense.continuous_of_regularSpace h,
    fun h ↦ h.comp continuous_toBase⟩

/-- A homeomorphism between the refinements descends over regular spaces. -/
noncomputable def descend [RegularSpace X] [RegularSpace Y] (e : Space X κ ≃ₜ Space Y κ) :
    X ≃ₜ Y where
  toEquiv := (toBase.symm.trans e.toEquiv).trans toBase
  continuous_toFun := codense.continuous_of_regularSpace (continuous_toBase.comp e.continuous)
  continuous_invFun := codense.continuous_of_regularSpace
    (continuous_toBase.comp e.symm.continuous)

/-- Homeomorphisms lift to the refinements, and descend between regular spaces,
with the same underlying function. -/
theorem lift_and_descend :
    (∀ e : X ≃ₜ Y, ∃ f : Space X κ ≃ₜ Space Y κ, ∀ x, toBase (f x) = e (toBase x)) ∧
      (RegularSpace X → RegularSpace Y → ∀ f : Space X κ ≃ₜ Space Y κ,
        ∃ e : X ≃ₜ Y, ∀ x, toBase (f x) = e (toBase x)) :=
  ⟨fun e ↦ ⟨lift κ e, fun _ ↦ rfl⟩, fun _ _ f ↦ ⟨descend f, fun _ ↦ rfl⟩⟩

end TopologyByExample.ThinDeletion
