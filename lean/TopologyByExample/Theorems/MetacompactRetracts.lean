/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Metacompactness

/-!
# Metacompactness across a neighbourhood retract

Let `F` be a subspace of `X` that is a retract of an open neighbourhood, and let `X ∖ F` be
covered by an open embedded copy of a space `G`. If `F` and `G` are metacompact, so is `X`, and
likewise for countable metacompactness. The retraction pulls a point-finite refinement on `F`
back to the neighbourhood, and an open embedding pushes one on `G` forward.

## Main results

* `TopologyByExample.metacompactSpace_of_neighbourhood_retract`
* `TopologyByExample.countablyMetacompactSpace_of_neighbourhood_retract`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X F G : Type*} [TopologicalSpace X] [TopologicalSpace F] [TopologicalSpace G]

private theorem retract_refinement {j : F → X} {r : X → F} {k : G → X} {N : Set X}
    (hN : IsOpen N) (hr : ContinuousOn r N) (hj : ∀ f, j f ∈ N) (hrj : ∀ f, r (j f) = f)
    (hk : IsOpenEmbedding k) (hc : (range j)ᶜ ⊆ range k) {U : Set (Set X)}
    (hU : ∀ u ∈ U, IsOpen u)
    (hF : ∃ V : Set (Set F), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ x, {v : V | x ∈ (v : Set F)}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ (j ⁻¹' ·) '' U, v ⊆ u)
    (hG : ∃ V : Set (Set G), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ x, {v : V | x ∈ (v : Set G)}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ (k ⁻¹' ·) '' U, v ⊆ u) :
    ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ x, {v : V | x ∈ (v : Set X)}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ U, v ⊆ u := by
  obtain ⟨V, hVo, hVc, hVf, hV⟩ := hF
  obtain ⟨W, hWo, hWc, hWf, hW⟩ := hG
  have hs (v : V) : ∃ u ∈ U, (v : Set F) ⊆ j ⁻¹' u := by
    obtain ⟨_, ⟨u, hu, rfl⟩, h⟩ := hV v v.property
    exact ⟨u, hu, h⟩
  choose s hsU hs using hs
  let A : V → Set X := fun v ↦ (N ∩ r ⁻¹' v) ∩ s v
  let B : W → Set X := fun w ↦ k '' w
  refine ⟨range A ∪ range B, ?_, ?_, fun x ↦ ?_, ?_⟩
  · rintro _ (⟨v, rfl⟩ | ⟨w, rfl⟩)
    · exact (hr.isOpen_inter_preimage hN (hVo v v.property)).inter (hU _ (hsU v))
    · exact hk.isOpenMap _ (hWo w w.property)
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ range j
    · obtain ⟨f, rfl⟩ := hx
      obtain ⟨v, hv, hf⟩ := mem_sUnion.mp (hVc ▸ mem_univ f)
      exact ⟨A ⟨v, hv⟩, Or.inl (mem_range_self _),
        ⟨hj f, by simpa only [mem_preimage, hrj] using hf⟩, hs ⟨v, hv⟩ hf⟩
    · obtain ⟨g, rfl⟩ := hc hx
      obtain ⟨w, hw, hg⟩ := mem_sUnion.mp (hWc ▸ mem_univ g)
      exact ⟨B ⟨w, hw⟩, Or.inr (mem_range_self _), g, hg, rfl⟩
  · have hA : {v : V | x ∈ A v}.Finite := (hVf (r x)).subset fun v hv ↦ hv.1.2
    have hB : {w : W | x ∈ B w}.Finite := by
      by_cases hx : x ∈ range k
      · obtain ⟨g, rfl⟩ := hx
        exact (hWf g).subset fun w hw ↦ hk.injective.mem_set_image.mp hw
      · exact Set.finite_empty.subset fun w hw ↦ hx (image_subset_range _ _ hw)
    refine Finite.of_finite_image (((hA.image A).union (hB.image B)).subset ?_)
      Subtype.val_injective.injOn
    rintro _ ⟨⟨_, ⟨v, rfl⟩ | ⟨w, rfl⟩⟩, hx, rfl⟩
    · exact Or.inl ⟨v, hx, rfl⟩
    · exact Or.inr ⟨w, hx, rfl⟩
  · rintro _ (⟨v, rfl⟩ | ⟨w, rfl⟩)
    · exact ⟨s v, hsU v, inter_subset_right⟩
    · obtain ⟨_, ⟨u, hu, rfl⟩, h⟩ := hW w w.property
      exact ⟨u, hu, image_subset_iff.mpr h⟩

private theorem preimage_cover {Z : Type*} [TopologicalSpace Z] {f : Z → X} (hf : Continuous f)
    {U : Set (Set X)} (hU : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    (∀ u ∈ (f ⁻¹' ·) '' U, IsOpen u) ∧ ⋃₀ ((f ⁻¹' ·) '' U) = univ := by
  refine ⟨?_, eq_univ_of_forall fun z ↦ ?_⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact (hU u hu).preimage hf
  · obtain ⟨u, hu, hz⟩ := mem_sUnion.mp (hc ▸ mem_univ (f z))
    exact ⟨_, ⟨u, hu, rfl⟩, hz⟩

/-- A space is metacompact if it is the union of a metacompact subspace that is a retract of an
open neighbourhood and a metacompact open subspace. -/
theorem metacompactSpace_of_neighbourhood_retract [MetacompactSpace F] [MetacompactSpace G]
    {j : F → X} {r : X → F} {k : G → X} {N : Set X} (hjc : Continuous j)
    (hN : IsOpen N) (hr : ContinuousOn r N) (hj : ∀ f, j f ∈ N) (hrj : ∀ f, r (j f) = f)
    (hk : IsOpenEmbedding k) (hc : (range j)ᶜ ⊆ range k) : MetacompactSpace X := by
  refine ⟨fun U hU hUc ↦ retract_refinement hN hr hj hrj hk hc hU ?_ ?_⟩
  · obtain ⟨h₁, h₂⟩ := preimage_cover hjc hU hUc
    exact MetacompactSpace.pointFinite_refinement _ h₁ h₂
  · obtain ⟨h₁, h₂⟩ := preimage_cover hk.continuous hU hUc
    exact MetacompactSpace.pointFinite_refinement _ h₁ h₂

/-- A space is countably metacompact if it is the union of a countably metacompact subspace that
is a retract of an open neighbourhood and a countably metacompact open subspace. -/
theorem countablyMetacompactSpace_of_neighbourhood_retract [CountablyMetacompactSpace F]
    [CountablyMetacompactSpace G]
    {j : F → X} {r : X → F} {k : G → X} {N : Set X} (hjc : Continuous j)
    (hN : IsOpen N) (hr : ContinuousOn r N) (hj : ∀ f, j f ∈ N) (hrj : ∀ f, r (j f) = f)
    (hk : IsOpenEmbedding k) (hc : (range j)ᶜ ⊆ range k) : CountablyMetacompactSpace X := by
  refine ⟨fun U hUn hU hUc ↦ retract_refinement hN hr hj hrj hk hc hU ?_ ?_⟩
  · obtain ⟨h₁, h₂⟩ := preimage_cover hjc hU hUc
    exact CountablyMetacompactSpace.pointFinite_refinement _ (hUn.image _) h₁ h₂
  · obtain ⟨h₁, h₂⟩ := preimage_cover hk.continuous hU hUc
    exact CountablyMetacompactSpace.pointFinite_refinement _ (hUn.image _) h₁ h₂

end TopologyByExample
