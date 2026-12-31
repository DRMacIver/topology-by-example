/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
import TopologyByExample.Theorems.DomainTheoryCore
import all TopologyByExample.Theorems.FilteredCoincidences
import Mathlib.Tactic.TypeStar

/-!
# Compact subsets of totally disconnected subspaces of coherent spaces

Suppose the points of a totally disconnected subspace have no other
generalisations in its closure and have no other specialisations outside
a fixed closed set. In a coherent compactly generated space these
conditions imply relative closedness of compact subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CoherentDispersion

variable {X K : Type*} [TopologicalSpace X] [TopologicalSpace K] {Y A L : Set X}

private theorem meets_all {t : K} {F : Set K → Set A} (hf : Monotone F)
    (hc : ∀ N, IsClosed N → IsCompact (F N)) (hn : ∀ N ∈ 𝓝 t, (F N).Nonempty)
    (ht : IsTotallyDisconnected A) :
    ∃ z : A, ∀ N ∈ 𝓝 t, IsClosed N → z ∈ F N := by
  let 𝒞 := {B | ∃ N ∈ 𝓝 t, IsClosed N ∧ F N = B}
  have hne : 𝒞.Nonempty := ⟨F univ, univ, univ_mem, isClosed_univ, rfl⟩
  have hd : DirectedOn (· ⊇ ·) 𝒞 := by
    rintro _ ⟨N, hN, hcN, rfl⟩ _ ⟨M, hM, hcM, rfl⟩
    exact ⟨F (N ∩ M), ⟨_, inter_mem hN hM, hcN.inter hcM, rfl⟩,
      hf inter_subset_left, hf inter_subset_right⟩
  have hk : ∀ B ∈ 𝒞, IsCompact B := by
    rintro _ ⟨N, -, hN, rfl⟩
    exact hc N hN
  have hp : ∀ B ∈ 𝒞, (B ∩ univ).Nonempty := by
    rintro _ ⟨N, hN, -, rfl⟩
    rw [inter_univ]
    exact hn N hN
  obtain ⟨B, -, -, hirr, hB⟩ := exists_irreducible_closed_inter_nonempty_of_isCompact
    hne hd hk isClosed_univ hp
  have : TotallyDisconnectedSpace A := totallyDisconnectedSpace_subtype_iff.mpr ht
  have hb := isTotallyDisconnected_of_totallyDisconnectedSpace B B Subset.rfl
    hirr.isConnected.isPreconnected
  obtain ⟨z, hz⟩ := hirr.nonempty
  refine ⟨z, fun N hN hcl ↦ ?_⟩
  obtain ⟨a, ha, hab⟩ := hB (F N) ⟨_, hN, hcl, rfl⟩
  exact hb hab hz ▸ ha

variable [CoherentSpace X]

private theorem specialisation [CompactSpace K] [T2Space K] {f : K → X} (hf : Continuous f)
    {t : K} (ht : t ∈ closure (f ⁻¹' A)) (ha : IsCompact A) (hs : A ⊆ Y)
    (hy : IsTotallyDisconnected Y)
    (hup : ∀ a ∈ Y, ∀ z ∈ closure Y, z ⤳ a → z = a) :
    ∃ a ∈ A, a ⤳ f t := by
  let F (N : Set K) := (Subtype.val : A → X) ⁻¹' saturation (f '' N)
  have hm : Monotone F := fun _ _ h _ hz U hu ↦ hz U ⟨hu.1, (image_mono h).trans hu.2⟩
  have hk (N : Set K) (hN : IsClosed N) : IsCompact (F N) := by
    have h := CoherentSpace.isCompact_inter _ _ (IsCompact.saturation (hN.isCompact.image hf))
      (isSaturated_saturation _) (IsCompact.saturation ha) (isSaturated_saturation _)
    change IsCompact ((Subtype.val : A → X) ⁻¹' saturation (f '' N))
    rw [IsEmbedding.subtypeVal.isCompact_iff, image_preimage_eq_inter_range, Subtype.range_val]
    have he : A = saturation A ∩ closure Y := by
      refine Subset.antisymm (subset_inter (subset_saturation _) (hs.trans subset_closure)) ?_
      rintro z ⟨hz, hzY⟩
      obtain ⟨a, ha, haz⟩ := mem_saturation_iff.mp hz
      exact (hup a (hs ha) z hzY (specLE_iff_specializes.mp haz)).symm ▸ ha
    rw [he, ← inter_assoc]
    exact h.inter_right isClosed_closure
  have hn (N : Set K) (hN : N ∈ 𝓝 t) : (F N).Nonempty := by
    obtain ⟨x, hx, hxa⟩ := mem_closure_iff_nhds.mp ht N hN
    exact ⟨⟨f x, hxa⟩, subset_saturation _ (mem_image_of_mem _ hx)⟩
  obtain ⟨z, hz⟩ := meets_all hm hk hn (fun B hB ↦ hy B (hB.trans hs))
  exact ⟨z, z.property, specializes_of_mem_saturated_images hf hz⟩

variable [CompactlyGeneratedSpace X]

/-- Allowing a fixed closed set of exceptions, compact subsets of a totally
disconnected subspace whose points have no further specialisations or
generalisations are closed. -/
theorem closed_union (ha : IsCompact A) (hs : A ⊆ Y) (hy : IsTotallyDisconnected Y)
    (hup : ∀ a ∈ Y, ∀ z ∈ closure Y, z ⤳ a → z = a)
    (hl : IsClosed L) (hdown : ∀ a ∈ Y, ∀ z, a ⤳ z → z = a ∨ z ∈ L) :
    IsClosed (A ∪ L) := by
  refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦ ?_
  refine isClosed_of_closure_subset fun t ht ↦ ?_
  rw [preimage_union, closure_union, (hl.preimage hf).closure_eq] at ht
  rcases ht with ht | ht
  · obtain ⟨a, ha, haz⟩ := specialisation hf ht ha hs hy hup
    rcases hdown a (hs ha) _ haz with he | hl
    · exact Or.inl (he.symm ▸ ha)
    exact Or.inr hl
  exact Or.inr ht

/-- A compact Hausdorff image satisfying the hypotheses of the closedness
criterion, disjoint from the exceptional set, is itself Hausdorff. -/
theorem separate [CompactSpace K] [T2Space K] {g : K → X} (hg : Continuous g)
    {P : Set K} (hp : IsClosed P) (he : g '' P = Y) (hy : IsTotallyDisconnected Y)
    (hup : ∀ a ∈ Y, ∀ z ∈ closure Y, z ⤳ a → z = a)
    (hl : IsClosed L) (hd : Disjoint Y L)
    (hdown : ∀ a ∈ Y, ∀ z, a ⤳ z → z = a ∨ z ∈ L)
    {x y : X} (hx : x ∈ Y) (hY : y ∈ Y) (hne : x ≠ y) :
    ∃ U V : Set X, IsOpen U ∧ x ∈ U ∧ IsOpen V ∧ y ∈ V ∧ ∀ a ∈ Y, a ∈ U → a ∉ V := by
  have him : ∀ t ∈ P, g t ∈ Y := fun t ht ↦ he ▸ mem_image_of_mem g ht
  have hfib (z : X) (hz : z ∈ Y) : IsClosed (P ∩ g ⁻¹' {z}) := by
    have eq : P ∩ g ⁻¹' {z} = P ∩ g ⁻¹' closure {z} := by
      refine Subset.antisymm (inter_subset_inter_right _ (preimage_mono subset_closure)) ?_
      rintro t ⟨ht, hm⟩
      exact ⟨ht, (hup _ (him t ht) z (subset_closure hz)
        (specializes_iff_mem_closure.mpr hm)).symm⟩
    rw [eq]
    exact hp.inter (isClosed_closure.preimage hg)
  obtain ⟨U, V, hu, hv, hxu, hyv, huv⟩ := normal_separation (hfib x hx) (hfib y hY)
    (disjoint_left.mpr fun t h h' ↦ hne ((show g t = x from h.2).symm.trans h'.2))
  have hopen (W : Set K) (hw : IsOpen W) : IsOpen (g '' (P \ W) ∪ L)ᶜ :=
    (closed_union ((hp.sdiff hw).isCompact.image hg)
      (image_subset_iff.mpr fun t ht ↦ him t ht.1) hy hup hl hdown).isOpen_compl
  refine ⟨_, _, hopen U hu, ?_, hopen V hv, ?_, ?_⟩
  · rintro (⟨t, ht, ht'⟩ | h)
    · exact ht.2 (hxu ⟨ht.1, ht'⟩)
    exact disjoint_left.mp hd hx h
  · rintro (⟨t, ht, ht'⟩ | h)
    · exact ht.2 (hyv ⟨ht.1, ht'⟩)
    exact disjoint_left.mp hd hY h
  · intro z hz h h'
    obtain ⟨t, ht, rfl⟩ := (show z ∈ g '' P from he.symm ▸ hz)
    exact disjoint_left.mp huv (show t ∈ U from by_contra fun hu ↦ h (.inl ⟨t, ⟨ht, hu⟩, rfl⟩))
      (by_contra fun hv ↦ h' (.inl ⟨t, ⟨ht, hv⟩, rfl⟩))

end TopologyByExample.CoherentDispersion
