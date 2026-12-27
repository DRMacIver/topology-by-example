/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Two-dimensional Cantor manifolds and their kernel

The two-dimensional kernel is the union of the compact two-dimensional
sets left connected after every closed zero-dimensional deletion.
A continuous injection on such a compact set preserves this property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.JacksonMauldin

open PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A two-dimensional Cantor manifold in an ambient space. -/
structure Manifold (C : Set X) : Prop where
  /-- The manifold is compact. -/
  compact : IsCompact C
  /-- Its covering dimension is at most two. -/
  upper : CoveringDimLe C 2
  /-- Its covering dimension is not at most one. -/
  lower : ¬CoveringDimLe C 1
  /-- No closed subset of dimension at most zero disconnects it. -/
  uncut : ∀ S : Set X, IsClosed S → S ⊆ C → CoveringDimLe S 0 → IsConnected (C \ S)

/-- The union of the two-dimensional Cantor manifolds in a space. -/
def kernel (X : Type*) [TopologicalSpace X] : Set X :=
  {x | ∃ C : Set X, Manifold C ∧ x ∈ C}

variable {C : Set X}

theorem Manifold.connected (h : Manifold C) : IsConnected C := by
  simpa only [sdiff_empty] using h.uncut ∅ isClosed_empty (empty_subset _) (by
    intro m U ho hu
    exact ⟨U, ho, fun _ ↦ Subset.rfl, hu, fun x ↦ isEmptyElim x⟩)

section Image

variable [T2Space X] [T2Space Y] {f : X → Y}

omit [T2Space X] in
/-- An injection continuous on a compact set is a homeomorphism on that set. -/
def imageHomeo (hc : IsCompact C) (hf : ContinuousOn f C) (hi : InjOn f C) :
    C ≃ₜ (f '' C) := by
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have h : Continuous (Equiv.Set.imageOfInjOn f C hi) :=
    hf.domRestrict.subtype_mk _
  exact h.homeoOfEquivCompactToT2

theorem Manifold.image (h : Manifold C) (hf : ContinuousOn f C) (hi : InjOn f C) :
    Manifold (f '' C) := by
  let e := imageHomeo h.compact hf hi
  refine ⟨h.compact.image_of_continuousOn hf, Homeomorph.coveringDimLe_of_homeomorph e h.upper,
    fun hd ↦ h.lower (Homeomorph.coveringDimLe_of_homeomorph e.symm hd), ?_⟩
  intro S hs hsc hd
  let D := C ∩ f ⁻¹' S
  have hD : IsClosed D := hf.preimage_isClosed_of_isClosed h.compact.isClosed hs
  have hsub : D ⊆ C := inter_subset_left
  have hdim : CoveringDimLe D 0 := by
    have he : f '' D = S := by
      unfold D
      rw [image_inter_preimage, inter_eq_self_of_subset_right hsc]
    let e' := imageHomeo (h.compact.of_isClosed_subset hD hsub) (hf.mono hsub) (hi.mono hsub)
    exact Homeomorph.coveringDimLe_of_homeomorph e'.symm (he.symm ▸ hd)
  have he : f '' (C \ D) = f '' C \ S := by
    ext y
    constructor
    · rintro ⟨x, ⟨hx, hn⟩, rfl⟩
      exact ⟨mem_image_of_mem _ hx, fun h' ↦ hn ⟨hx, h'⟩⟩
    · rintro ⟨⟨x, hx, rfl⟩, hn⟩
      exact ⟨x, ⟨hx, fun h' ↦ hn h'.2⟩, rfl⟩
  rw [← he]
  exact (h.uncut _ hD hsub hdim).image f (hf.mono sdiff_subset)

theorem kernel_preimage (e : X ≃ₜ Y) : e ⁻¹' kernel Y = kernel X := by
  ext x
  constructor
  · rintro ⟨C, hc, hx⟩
    exact ⟨_, hc.image e.symm.continuous.continuousOn e.symm.injective.injOn,
      ⟨e x, hx, e.symm_apply_apply x⟩⟩
  · rintro ⟨C, hc, hx⟩
    exact ⟨_, hc.image e.continuous.continuousOn e.injective.injOn, mem_image_of_mem e hx⟩

end Image

end TopologyByExample.JacksonMauldin
