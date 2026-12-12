/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37

/-!
# Lifting subcontinua through prescribed points

A continuous map from a continuum onto a hereditarily indecomposable continuum is
confluent. We use boundary bumping to give a stronger criterion for finding
subcontinua inside closed sets with prescribed images.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.TierS.Op0088


variable {A B X : Type*} [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace X]
  [CompactSpace A] [T2Space A] [CompactSpace B] [T2Space B] [T2Space X]
  {f : A → X} {g : B → X} {s : Set A} {t : Set B}

/-- Hereditary indecomposability forces nesting of intersecting subcontinua. -/
theorem nested_of_hi (h : IsHereditarilyIndecomposable X) : HasNestedSubcontinua X := by
  intro U V hU hu hV hv hi
  by_contra! hn
  obtain ⟨x, hxu, hxv⟩ := not_subset.mp hn.1
  obtain ⟨y, hyv, hyu⟩ := not_subset.mp hn.2
  let K := U ∪ V
  have hC : IsCompact K := hU.union hV
  have hK : IsConnected K := ⟨⟨x, Or.inl hxu⟩, hu.union' hi hv⟩
  have hnK : K.Nontrivial :=
    ⟨x, Or.inl hxu, y, Or.inr hyv, fun he ↦ hxv (he.symm ▸ hyv)⟩
  have hind := h.2 K hC hK hnK
  let i : K → X := Subtype.val
  have ci : Continuous i := continuous_subtypeVal
  have : CompactSpace K := isCompact_iff_compactSpace.mp hC
  have hU' : i '' (i ⁻¹' U) = U :=
    image_preimage_eq_of_subset (fun a ha ↦ ⟨⟨a, Or.inl ha⟩, rfl⟩)
  have hV' : i '' (i ⁻¹' V) = V :=
    image_preimage_eq_of_subset (fun a ha ↦ ⟨⟨a, Or.inr ha⟩, rfl⟩)
  apply hind.2
  refine ⟨hind.1, i ⁻¹' U, i ⁻¹' V, (hU.isClosed.preimage ci).isCompact,
    ⟨⟨⟨x, Or.inl hxu⟩, hxu⟩, ?_⟩, ?_, (hV.isClosed.preimage ci).isCompact,
    ⟨⟨⟨y, Or.inr hyv⟩, hyv⟩, ?_⟩, ?_, ?_⟩
  · exact IsInducing.subtypeVal.isPreconnected_image.mp (hU'.symm ▸ hu)
  · exact fun e ↦ hyu (show (⟨y, Or.inr hyv⟩ : K) ∈ i ⁻¹' U from e.symm ▸ mem_univ _)
  · exact IsInducing.subtypeVal.isPreconnected_image.mp (hV'.symm ▸ hv)
  · exact fun e ↦ hxv (show (⟨x, Or.inl hxu⟩ : K) ∈ i ⁻¹' V from e.symm ▸ mem_univ _)
  · exact eq_univ_of_forall fun z ↦ z.property

private theorem closedComponent {E : Set A} (hE : IsClosed E) {a : A} (ha : a ∈ E) :
    IsClosed (connectedComponentIn E a) := by
  have : CompactSpace E := isCompact_iff_compactSpace.mp hE.isCompact
  rw [connectedComponentIn_eq_image ha]
  exact (isClosed_connectedComponent.isCompact.image continuous_subtypeVal).isClosed

/-- A closed set which traps every subcontinuum through a point missing some target
value contains a subcontinuum through that point reaching all the target values. -/
theorem exists_covering (hf : Continuous f) (hs : IsClosed s) (hc : IsPreconnected s)
    {K : Set X} (hK : K ⊆ f '' s) {E : Set A} (hE : IsClosed E)
    {a : A} (ha : a ∈ s) (haE : a ∈ E)
    (htrap : ∀ u ⊆ s, IsClosed u → IsPreconnected u → a ∈ u → ¬ K ⊆ f '' u → u ⊆ E) :
    ∃ u ⊆ s, IsClosed u ∧ IsPreconnected u ∧ a ∈ u ∧ u ⊆ E ∧ K ⊆ f '' u := by
  let C := connectedComponentIn (s ∩ E) a
  have hC : IsClosed C := closedComponent (hs.inter hE) ⟨ha, haE⟩
  have haC : a ∈ C := mem_connectedComponentIn ⟨ha, haE⟩
  have hsub : C ⊆ s ∩ E := connectedComponentIn_subset _ _
  refine ⟨C, hsub.trans inter_subset_left, hC, isPreconnected_connectedComponentIn,
    haC, hsub.trans inter_subset_right, ?_⟩
  by_contra hn
  obtain ⟨y, hy, hy'⟩ := not_subset.mp hn
  obtain ⟨z, hz, hfz⟩ := hK hy
  have hd : Disjoint (f '' C) {y} := disjoint_singleton_right.mpr hy'
  obtain ⟨U, V, hU, hV, hCU, hyV, hUV⟩ :=
    SeparatedNhds.of_isCompact_isCompact (hC.isCompact.image hf) isCompact_singleton hd
  let D := s \ f ⁻¹' V
  have haD : a ∈ D :=
    ⟨ha, hUV.notMem_of_mem_left (hCU (mem_image_of_mem _ haC))⟩
  have hzV : z ∈ f ⁻¹' V := hyV hfz
  obtain ⟨b, hb, hb'⟩ := connectedComponentIn_diff_inter_closure_nonempty hc hs.isCompact
    (hV.preimage hf) ⟨z, hz, hzV⟩ haD
  let F := connectedComponentIn D a
  have hF : F ⊆ D := connectedComponentIn_subset _ _
  have hFs : F ⊆ s := hF.trans sdiff_subset
  have hFa : a ∈ F := mem_connectedComponentIn haD
  have hFE : F ⊆ E := by
    apply htrap F hFs (closedComponent (hs.sdiff (hV.preimage hf)) haD)
      isPreconnected_connectedComponentIn hFa
    intro h
    obtain ⟨w, hw, hw'⟩ := h hy
    exact (hF hw).2 (hyV hw')
  have hFC : F ⊆ C :=
    isPreconnected_connectedComponentIn.subset_connectedComponentIn hFa (subset_inter hFs hFE)
  exact (hUV.closure_right hU).notMem_of_mem_left (hCU (mem_image_of_mem _ (hFC hb)))
    (hf.closure_preimage_subset V hb')

/-- Lift a subcontinuum of the image through a specified point of its preimage. -/
theorem lift_through (h : HasNestedSubcontinua X) (hf : Continuous f)
    (hs : IsClosed s) (hc : IsPreconnected s) {K : Set X}
    (hK : K ⊆ f '' s) (hKc : IsCompact K) (hKp : IsPreconnected K)
    {a : A} (ha : a ∈ s) (haK : f a ∈ K) :
    ∃ u ⊆ s, IsClosed u ∧ IsPreconnected u ∧ a ∈ u ∧ f '' u = K := by
  obtain ⟨u, hus, hu, hup, hau, huK, hKu⟩ :=
    exists_covering hf hs hc hK (hKc.isClosed.preimage hf) ha haK (by
      intro v _ hv hvp hav hn
      have hi : (f '' v ∩ K).Nonempty := ⟨f a, mem_image_of_mem f hav, haK⟩
      exact image_subset_iff.mp ((h _ _ (hv.isCompact.image hf)
        (hvp.image f hf.continuousOn) hKc hKp hi).resolve_right hn))
  exact ⟨u, hus, hu, hup, hau, Subset.antisymm (image_subset_iff.mpr huK) hKu⟩

end TopologyByExample.OpenProblems.TierS.Op0088
