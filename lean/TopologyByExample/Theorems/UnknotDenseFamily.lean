/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnknotMatch
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Dense collections of compacta in the Hilbert cube

A countable disjoint family of Z-copies of a compact space is dense if every
map of that space into the cube is approximable by embeddings onto members.
Any two such families can be matched by an ambient homeomorphism arbitrarily
close to the identity. Adding singletons with a distinct label gives countable
dense homogeneity of the complement.

## Reference

Jan van Mill, *A countable dense homogeneous space with a dense rigid open subspace*,
Fundamenta Mathematicae 201 (2008), 91–98, §3, Proposition 3.1(b) and its application
in §4. DOI 10.4064/fm201-1-3.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.Unknot

/-- Van Mill's dense collection of disjoint copies of `K` in the Hilbert cube. -/
structure DenseFamily (K : Type) [TopologicalSpace K] (F : Set (Set Cube)) : Prop where
  /-- Only countably many copies are removed. -/
  countable : F.Countable
  /-- Distinct copies do not meet. -/
  disjoint : F.Pairwise Disjoint
  /-- Each member is the image of a Z-embedding. -/
  copy : ∀ A ∈ F, ∃ f : C(K, Cube), IsZEmbedding f ∧ range f = A
  /-- Embeddings onto members are dense among all maps. -/
  dense : Dense {f : C(K, Cube) | IsZEmbedding f ∧ range f ∈ F}

variable {K : Type} [TopologicalSpace K] {F G : Set (Set Cube)} {D E : Set Cube}

/-- Every Z-set in the cube has dense complement. -/
theorem IsZSet.dense_compl {A : Set Cube} (hA : IsZSet A) : Dense Aᶜ := by
  intro x
  apply mem_closure_iff.mpr
  intro V hv hx
  have ho : ∀ U ∈ ({V, {x}ᶜ} : Set (Set Cube)), IsOpen U := by
    simp only [mem_insert_iff, mem_singleton_iff]
    rintro U (rfl | rfl)
    · exact hv
    · exact isClosed_singleton.isOpen_compl
  have hc : ⋃₀ ({V, {x}ᶜ} : Set (Set Cube)) = univ := by
    apply eq_univ_of_forall
    intro y
    by_cases hy : y = x
    · exact mem_sUnion.mpr ⟨V, by simp, hy.symm ▸ hx⟩
    · exact mem_sUnion.mpr ⟨{x}ᶜ, by simp, hy⟩
  obtain ⟨f, -, hf, hf'⟩ := hA.2 _ ho hc
  obtain ⟨U, hu, hxu, hfu⟩ := hf' x
  simp only [mem_insert_iff, mem_singleton_iff] at hu
  rcases hu with rfl | rfl
  · exact ⟨f x, hfu, hf x⟩
  · exact False.elim (hxu rfl)

namespace DenseFamily

theorem isZSet (hf : DenseFamily K F) {A : Set Cube} (h : A ∈ F) : IsZSet A := by
  obtain ⟨f, h₁, rfl⟩ := hf.copy A h
  exact h₁.2

theorem nonempty (hf : DenseFamily K F) : F.Nonempty := by
  obtain ⟨f, _, h⟩ := hf.dense.nonempty
  exact ⟨_, h⟩

/-- The complement of the union of the family is dense. -/
theorem dense_compl (hf : DenseFamily K F) : Dense (⋃₀ F)ᶜ := by
  rw [sUnion_eq_biUnion, compl_iUnion₂]
  exact dense_biInter_of_isOpen (fun _ h ↦ (hf.isZSet h).1.isOpen_compl) hf.countable
    (fun _ h ↦ (hf.isZSet h).dense_compl)

/-- Label the copies and the points separately. -/
private def pieces (F : Set (Set Cube)) (D : Set Cube) : Set (Bool × Set Cube) :=
  (fun S ↦ (false, S)) '' F ∪ (fun x ↦ (true, {x})) '' D

private theorem pieces_nonempty (hf : DenseFamily K F) (D : Set Cube) :
    (pieces F D).Nonempty := (hf.nonempty.image _).mono subset_union_left

private theorem pieces_countable (hf : DenseFamily K F) (hD : D.Countable) :
    (pieces F D).Countable := (hf.countable.image _).union (hD.image _)

private theorem pieces_disjoint (hf : DenseFamily K F) (hD : D ⊆ (⋃₀ F)ᶜ) :
    (pieces F D).Pairwise fun p q ↦ Disjoint p.2 q.2 := by
  intro p hp q hq hne
  rcases hp with ⟨S, hS, rfl⟩ | ⟨x, hx, rfl⟩ <;>
    rcases hq with ⟨T, hT, rfl⟩ | ⟨y, hy, rfl⟩
  · exact hf.disjoint hS hT fun he ↦ hne (by rw [he])
  · exact disjoint_singleton_right.mpr fun h ↦ hD hy (mem_sUnion.mpr ⟨S, hS, h⟩)
  · exact disjoint_singleton_left.mpr fun h ↦ hD hx (mem_sUnion.mpr ⟨T, hT, h⟩)
  · exact disjoint_singleton.mpr fun he ↦ hne (by rw [he])

private theorem pieces_points (x : Cube) (hE : Dense E) (G : Set (Set Cube)) :
    CanMatch (true, {x}) (pieces G E) := by
  let f := fun y : Cube ↦ ContinuousMap.const Unit y
  have hf (y) : IsZEmbedding (f y) := by
    refine ⟨(f y).continuous.isClosedEmbedding (fun _ _ _ ↦ Subsingleton.elim _ _), ?_⟩
    rw [show range (f y) = {y} from range_const]
    exact isZSet_singleton _
  refine ⟨Unit, inferInstance, inferInstance, f x, hf x, range_const, ?_⟩
  have hd : Dense (f '' E) :=
    (Homeomorph.continuousMapOfUnique (X := Unit) (Y := Cube)).surjective.denseRange.dense_image
      (by fun_prop) hE
  apply hd.mono
  rintro _ ⟨y, hy, rfl⟩
  exact ⟨hf _, Or.inr ⟨y, hy, Prod.ext rfl (show range (f y) = {y} from range_const).symm⟩⟩

variable [CompactSpace K]

private theorem canMatch (hf : DenseFamily K F) (hg : DenseFamily K G)
    (hE : D.Nonempty → Dense E) : CanMatchAll (pieces F D) (pieces G E) := by
  rintro _ (⟨S, hS, rfl⟩ | ⟨x, hx, rfl⟩)
  · obtain ⟨f, h₁, he⟩ := hf.copy S hS
    refine ⟨K, inferInstance, inferInstance, f, h₁, he, hg.dense.mono ?_⟩
    rintro g ⟨hg', hrg⟩
    exact ⟨hg', Or.inl ⟨_, hrg, rfl⟩⟩
  · exact pieces_points x (hE ⟨x, hx⟩) G


private theorem map_members {h : Cube ≃ₜ Cube}
    (hm : MapsTo (carry h) (pieces F D) (pieces G E)) :
    MapsTo (fun S ↦ h '' S) F G := by
  intro S hs
  have hi : (false, S) ∈ pieces F D := Or.inl ⟨_, hs, rfl⟩
  rcases hm hi with ⟨T, ht, he⟩ | ⟨x, hx, he⟩
  · change h '' S ∈ G
    exact (show T = h '' S from congrArg Prod.snd he) ▸ ht
  · exact Bool.noConfusion (congrArg Prod.fst he)

private theorem map_points {h : Cube ≃ₜ Cube}
    (hm : MapsTo (carry h) (pieces F D) (pieces G E)) : MapsTo h D E := by
  intro x hx
  have hi : (true, {x}) ∈ pieces F D := Or.inr ⟨_, hx, rfl⟩
  rcases hm hi with ⟨T, ht, he⟩ | ⟨y, hy, he⟩
  · exact Bool.noConfusion (congrArg Prod.fst he)
  · have he' : {y} = h '' ({x} : Set Cube) := congrArg Prod.snd he
    rw [image_singleton, singleton_eq_singleton_iff] at he'
    exact he' ▸ hy

private theorem match_pieces (hf : DenseFamily K F) (hg : DenseFamily K G)
    (hcD : D.Countable) (hcE : E.Countable) (hD : E.Nonempty → Dense D)
    (hE : D.Nonempty → Dense E) (hd : D ⊆ (⋃₀ F)ᶜ) (he : E ⊆ (⋃₀ G)ᶜ)
    {U : Set (Cube ≃ₜ Cube)} (hU : U ∈ 𝓝 (Homeomorph.refl Cube)) :
    ∃ h ∈ U, (fun S ↦ h '' S) '' F = G ∧ h '' ⋃₀ F = ⋃₀ G ∧ h '' D = E := by
  obtain ⟨h, hu, h₁, h₂⟩ := match_families (canMatch hf hg hE) (canMatch hg hf hD)
    (pieces_disjoint hf hd) (pieces_disjoint hg he)
    (pieces_countable hf hcD) (pieces_countable hg hcE)
    (pieces_nonempty hf _) (pieces_nonempty hg _) hU
  have him : (fun S ↦ h '' S) '' F = G := by
    apply subset_antisymm (map_members h₁).image_subset
    intro S hs
    exact ⟨_, map_members h₂ hs, congrArg Prod.snd (carry_symm h.symm (false, S))⟩
  refine ⟨h, hu, him, ?_, subset_antisymm (map_points h₁).image_subset ?_⟩
  · rw [← him, sUnion_image, sUnion_eq_biUnion, image_iUnion₂]
  · intro x hx
    exact ⟨_, map_points h₂ hx, h.apply_symm_apply x⟩

/-- Van Mill's matching theorem for dense collections of compacta. -/
theorem match_sets (hf : DenseFamily K F) (hg : DenseFamily K G)
    {U : Set (Cube ≃ₜ Cube)} (hU : U ∈ 𝓝 (Homeomorph.refl Cube)) :
    ∃ h ∈ U, (fun S ↦ h '' S) '' F = G ∧ h '' ⋃₀ F = ⋃₀ G := by
  obtain ⟨h, hu, h₁, h₂, -⟩ := match_pieces hf hg countable_empty countable_empty
    (by simp) (by simp) (empty_subset _) (empty_subset _) hU
  exact ⟨h, hu, h₁, h₂⟩

/-- The complementary subspace of a dense family is countable dense homogeneous. -/
theorem countableDenseHomogeneous (hf : DenseFamily K F) :
    CountableDenseHomogeneousSpace ↥((⋃₀ F)ᶜ) := by
  constructor
  intro D E hcD hD hcE hE
  let Y := (⋃₀ F)ᶜ
  let i : Y → Cube := Subtype.val
  have hi : DenseRange i := hf.dense_compl.denseRange_subtypeVal
  have hd : i '' D ⊆ Y := by rintro _ ⟨x, -, rfl⟩; exact x.property
  have he : i '' E ⊆ Y := by rintro _ ⟨x, -, rfl⟩; exact x.property
  obtain ⟨h, -, -, hu, hm⟩ := match_pieces hf hf (hcD.image i) (hcE.image i)
    (fun _ ↦ hi.dense_image continuous_subtypeVal hD)
    (fun _ ↦ hi.dense_image continuous_subtypeVal hE) hd he univ_mem
  have heq (x : Cube) : x ∈ Y ↔ h x ∈ Y := by
    apply not_congr
    conv_rhs => rw [← hu]
    exact (h.injective.mem_set_image).symm
  let e : Y ≃ₜ Y := h.subtype heq
  refine ⟨e, Subtype.val_injective.image_injective ?_⟩
  rw [image_image]
  exact (image_image h i D).symm.trans hm

end DenseFamily

end TopologyByExample.Unknot
