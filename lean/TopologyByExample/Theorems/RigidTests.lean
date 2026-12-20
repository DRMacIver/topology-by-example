/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidEnvelope
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Operators.SmythPowerdomain.Basic

/-!
# Compact sets in the rigid envelope

Every countable set of tree vertices is closed, so a compact set meets
the tree only finitely often. The part of a compact Hausdorff test map
landing on the original space has closed domain. Thus weak Hausdorffness
passes to the envelope. Well-filteredness descends to the original space
by pulling filtered families back along the closed embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.Spaces.RigidEnvelope

open Space

variable {Z : Type} [TopologicalSpace Z] [Fact (#Z ≤ 2 ^ 𝔠)]

/-- Compact subsets of the envelope contain only finitely many tree vertices. -/
theorem compact_nodes {K : Set (Space Z)} (hk : IsCompact K) : (node ⁻¹' K).Finite := by
  by_contra hi
  obtain ⟨A, ha, hc, hinf⟩ := Set.Infinite.exists_subset_countable_infinite hi
  have he := (treeEmbedding (Z := Z)).injective
  have hd : IsDiscrete ((node : Tree → Space Z) '' A) := by
    apply isDiscrete_iff_forall_mem_exists_isClosed.mpr
    intro s hs
    have hn := closedNodes (Z := Z) (node ⁻¹' s) ((hc.image node).mono hs |>.preimage he)
    rw [image_preimage_eq_of_subset (hs.trans (image_subset_range _ _))] at hn
    exact ⟨s, hn, inter_eq_self_of_subset_left hs⟩
  exact (hinf.image he.injOn) ((hk.of_isClosed_subset (closedNodes A hc)
    (image_subset_iff.mpr ha)).finite hd)

/-- The rigid envelope of a weak Hausdorff space is weak Hausdorff. -/
theorem weakHausdorff [WeakHausdorffSpace Z] : WeakHausdorffSpace (Space Z) where
  out K _ _ _ g hg := by
    let D := g ⁻¹' range base
    have : CompactSpace D := isCompact_iff_compactSpace.mp
      (baseEmbedding.isClosed_range.preimage hg).isCompact
    choose f hf using fun x : D ↦ show g x ∈ range base from x.property
    have he : base ∘ f = g ∘ (Subtype.val : D → K) := funext hf
    have hcont : Continuous f := baseEmbedding.isInducing.continuous_iff.mpr
      (he.symm ▸ hg.comp continuous_subtypeVal)
    have hclosed := baseEmbedding.isClosedMap _ (WeakHausdorffSpace.isClosed_range hcont)
    have hfin := compact_nodes (isCompact_range hg)
    have hsplit : range g = base '' range f ∪ node '' (node ⁻¹' range g) := by
      ext x
      constructor
      · rintro ⟨k, rfl⟩
        cases hx : g k with
        | base z =>
          let a : D := ⟨k, z, hx.symm⟩
          exact Or.inl ⟨_, mem_range_self a, (hf a).trans hx⟩
        | node y => exact Or.inr ⟨y, ⟨k, hx⟩, rfl⟩
      · rintro (⟨_, ⟨y, rfl⟩, rfl⟩ | ⟨y, h, rfl⟩)
        · exact ⟨y, (hf y).symm⟩
        exact h
    rw [hsplit]
    exact hclosed.union (closedNodes _ hfin.countable)

/-- Well-filteredness of the envelope descends to its base. -/
theorem wellFiltered_base [T1Space Z] [h : WellFilteredSpace (Space Z)] :
    WellFilteredSpace Z where
  exists_subset_of_sInter_subset 𝒦 hn hd hk U ho hu := by
    let f := (base : Z → Space Z)
    have hi := (baseEmbedding (Z := Z)).injective
    have hd' : DirectedOn (· ⊇ ·) ((f '' ·) '' 𝒦) := by
      rintro _ ⟨A, ha, rfl⟩ _ ⟨B, hb, rfl⟩
      obtain ⟨C, hc, hca, hcb⟩ := hd A ha B hb
      exact ⟨_, mem_image_of_mem _ hc, image_mono hca, image_mono hcb⟩
    have hk' : ∀ K ∈ (f '' ·) '' 𝒦, IsCompact K ∧ IsSaturated K := by
      rintro _ ⟨A, ha, rfl⟩
      exact ⟨(hk A ha).1.image baseEmbedding.continuous, SmythPowerdomain.isSaturated_of_t1Space _⟩
    have hs : ⋂₀ ((f '' ·) '' 𝒦) ⊆ (f '' Uᶜ)ᶜ := by
      rintro _ hx ⟨x, hxu, rfl⟩
      exact hxu (hu (mem_sInter.mpr fun A ha ↦
        hi.mem_set_image.mp (mem_sInter.mp hx _ (mem_image_of_mem _ ha))))
    obtain ⟨_, ⟨A, ha, rfl⟩, hA⟩ := h.exists_subset_of_sInter_subset _
      (hn.image _) hd' hk' _ (baseEmbedding.isClosedMap _ ho.isClosed_compl).isOpen_compl hs
    refine ⟨A, ha, fun x hx ↦ by_contra fun hx' ↦ ?_⟩
    exact hA (mem_image_of_mem _ hx) (mem_image_of_mem _ hx')

end TopologyByExample.Spaces.RigidEnvelope
