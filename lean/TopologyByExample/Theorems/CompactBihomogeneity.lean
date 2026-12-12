/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactStrongTransitivity
public import TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

/-!
# Bihomogeneity of compact homogeneous strongly locally homogeneous spaces

Separate distinct components by a clopen set. Within one component, remove the
target point and move the second point by a homeomorphism supported in the
punctured component, which is open and preconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set
open TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap
open TopologyByExample.OpenProblems.Solutions.Sweep29HTwoHomogeneous

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

private theorem maps_component (f : X ≃ₜ X) {x y z : X} (h : f x = y)
    (hz : z ∈ connectedComponent x) : f z ∈ connectedComponent y := by
  rw [← h]
  exact f.continuous.image_connectedComponent_subset x (mem_image_of_mem f hz)

/-- In a locally bumpable T₁ space each punctured component is open. -/
theorem isOpen_punctured_component [T1Space X] (hb : LocalBump X) (y : X) :
    IsOpen (connectedComponent y \ {y}) := by
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨V, ho, hxV, hV, hm⟩ := hb x {y}ᶜ isOpen_compl_singleton hx.2
  refine ⟨V, fun z hz ↦ ⟨?_, hV hz⟩, ho, hxV⟩
  obtain ⟨f, rfl, hf⟩ := hm z hz
  exact maps_component f (hf y (by simp)) hx.1

/-- Puncturing a nontrivial component of a compact homogeneous space at any point
leaves it preconnected. -/
theorem isPreconnected_punctured_component [CompactSpace X] [HomogeneousSpace X]
    {x y : X} (hx : x ∈ connectedComponent y) (hne : x ≠ y) :
    IsPreconnected (connectedComponent y \ {y}) := by
  let C := connectedComponent y
  let a : C := ⟨y, mem_connectedComponent⟩
  have : Nontrivial C := ⟨⟨⟨x, hx⟩, a, fun h ↦ hne (congrArg Subtype.val h)⟩⟩
  have : PreconnectedSpace C := Subtype.preconnectedSpace isPreconnected_connectedComponent
  have : CompactSpace C := isCompact_iff_compactSpace.mp isClosed_connectedComponent.isCompact
  obtain ⟨p, _, hp⟩ := exists_ne_preconnected_compl a
  obtain ⟨g, hg⟩ := HomogeneousSpace.out p.val y
  have him : (g ∘ Subtype.val) '' ({p}ᶜ : Set C) = connectedComponent y \ {y} := by
    ext z
    constructor
    · rintro ⟨v, hv, rfl⟩
      have hvC : v.val ∈ connectedComponent p.val := by
        rw [← connectedComponent_eq p.property]
        exact v.property
      exact ⟨maps_component g hg hvC, fun he ↦ hv (Subtype.ext
        (g.injective ((show g v.val = y from he).trans hg.symm)))⟩
    · rintro ⟨hz, hne'⟩
      have hzC : g.symm z ∈ C := by
        change g.symm z ∈ connectedComponent y
        rw [connectedComponent_eq p.property]
        exact maps_component g.symm (g.symm_apply_eq.mpr hg.symm) hz
      refine ⟨⟨g.symm z, hzC⟩, fun he ↦ hne' ?_, g.apply_symm_apply z⟩
      exact (g.symm_apply_eq.mp (congrArg Subtype.val he)).trans hg
  rw [← him]
  exact hp.image _ (g.continuous.comp continuous_subtypeVal).continuousOn

/-- A compact Hausdorff homogeneous strongly locally homogeneous space is bihomogeneous. -/
theorem bihomogeneous_of_compact_homogeneous_stronglyLocallyHomogeneous
    [CompactSpace X] [T2Space X] [HomogeneousSpace X] [StronglyLocallyHomogeneousSpace X] :
    BihomogeneousSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  by_cases hne : x = y
  · exact ⟨Homeomorph.refl X, hne, hne.symm⟩
  obtain ⟨f, hf⟩ := HomogeneousSpace.out x y
  by_cases hx : x ∈ connectedComponent y
  · have hb : LocalBump X := localBump_of_stronglyLocallyHomogeneous
    have hy : y ∈ connectedComponent x := by
      rw [← connectedComponent_eq hx]
      exact mem_connectedComponent
    have hfy : f y ≠ y := fun h ↦ hne (f.injective (hf.trans h.symm))
    obtain ⟨g, hg, hfix⟩ := exists_supported_of_isPreconnected hb
      (isOpen_punctured_component hb y) (isPreconnected_punctured_component hx hne)
      ⟨maps_component f hf hy, hfy⟩ ⟨hx, hne⟩
    exact ⟨f.trans g, by simpa [hf] using hfix y (by simp), hg⟩
  · rw [connectedComponent_eq_iInter_isClopen, mem_iInter] at hx
    push Not at hx
    obtain ⟨⟨U, hU, hy⟩, hxU⟩ := hx
    let A := Uᶜ ∩ f ⁻¹' U
    have hA : IsClopen A := hU.compl.inter (hU.preimage f.continuous)
    have hxA : x ∈ A := ⟨hxU, by simpa [hf] using hy⟩
    have hd : ∀ z ∈ A, f z ∉ A := fun _ hz he ↦ he.1 hz.2
    let k := clopenSwap f A hA hd
    have hk : k x = y := (clopenSwap_apply_of_mem _ _ _ _ hxA).trans hf
    exact ⟨k, hk, by rw [← hk]; exact k.symm_apply_apply x⟩

end TopologyByExample.HomeoGroups
