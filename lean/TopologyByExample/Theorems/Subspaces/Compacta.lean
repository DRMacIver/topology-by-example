/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.CompactHausdorffBatch7Yakovlev
import TopologyByExample.Theorems.CountableChainCondition

/-!
# Subspaces of Corson and Eberlein compacta

Pulling back a point-countable refinement of an ambient open family proves
hereditary meta-Lindelöfness. Applying the compact metrizability criteria
to the closure gives stronger conclusions for small subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Subspaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}

/-- Every subspace of a Corson compactum is meta-Lindelöf. -/
theorem metaLindelof_of_corson [CorsonCompactSpace X] (hf : IsEmbedding f) :
    MetaLindelofSpace Y := by
  constructor
  intro U ho hc
  choose V hv he using fun u : U ↦ hf.isOpen_iff.mp (ho u u.property)
  obtain ⟨J, W, hw, href, hcnt, hcov⟩ :=
    CompactHausdorff.corsonCompact_hereditarilyMetaLindelof hv
  let R (j : J) := f ⁻¹' W j
  refine ⟨fun _ ↦ range R, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨j, rfl⟩
    exact (hw j).preimage hf.continuous
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨u, hu, hy⟩ := Refinements.member hc y
    have h : f y ∈ ⋃ j, W j := by
      rw [hcov]
      exact mem_iUnion.mpr ⟨⟨u, hu⟩, show y ∈ f ⁻¹' V ⟨u, hu⟩ by rwa [he]⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    exact mem_sUnion.mpr ⟨_, mem_range_self (f := R) j, hj⟩
  · rintro _ ⟨j, rfl⟩
    obtain ⟨u, hsub⟩ := href j
    exact ⟨u, u.property, (preimage_mono hsub).trans (he u).le⟩
  · intro y
    refine ((hcnt (f y)).image R).mono ?_
    rintro _ ⟨⟨j, rfl⟩, hj⟩
    exact ⟨j, hj, rfl⟩

/-- Compact subspaces inherit the Corson property by restricting coordinates. -/
theorem corson_of_compact [h : CorsonCompactSpace X] [CompactSpace Y] (hf : IsEmbedding f) :
    CorsonCompactSpace Y := by
  obtain ⟨_, _, Γ, e, he, hs⟩ := h.out
  have : CompactSpace (range f) := isCompact_iff_compactSpace.mp (isCompact_range hf.continuous)
  exact (Homeomorph.corsonCompactSpace_iff hf.toHomeomorph).mpr
    ⟨inferInstance, inferInstance, Γ, e ∘ Subtype.val, he.comp .subtypeVal, fun z ↦ hs z.val⟩

/-- Compact subspaces inherit the Eberlein property by restricting coordinates. -/
theorem eberlein_of_compact [h : EberleinCompactSpace X] [CompactSpace Y] (hf : IsEmbedding f) :
    EberleinCompactSpace Y := by
  obtain ⟨_, _, Γ, e, he, hs⟩ := h.out
  have : CompactSpace (range f) := isCompact_iff_compactSpace.mp (isCompact_range hf.continuous)
  exact (Homeomorph.eberleinCompactSpace_iff hf.toHomeomorph).mpr
    ⟨inferInstance, inferInstance, Γ, e ∘ Subtype.val, he.comp .subtypeVal, fun z ↦ hs z.val⟩

private theorem embeddingClosure (hf : IsEmbedding f) :
    ∃ g : Y → closure (range f), IsEmbedding g ∧ DenseRange g :=
  ⟨_, (IsEmbedding.inclusion subset_closure).comp hf.toHomeomorph.isEmbedding,
    ((denseRange_inclusion_iff subset_closure).mpr subset_rfl).comp
      hf.toHomeomorph.surjective.denseRange (continuous_inclusion subset_closure)⟩

/-- A separable subspace of a Corson compactum is second countable and metrizable. -/
theorem metrizable_of_corson_separable [CorsonCompactSpace X] [SeparableSpace Y]
    (hf : IsEmbedding f) : MetrizableSpace Y ∧ SecondCountableTopology Y := by
  have := CompactHausdorff.corsonCompact_compact (X := X)
  have : CompactSpace (closure (range f)) :=
    isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : CorsonCompactSpace (closure (range f)) := corson_of_compact IsEmbedding.subtypeVal
  obtain ⟨g, hg, hd⟩ := embeddingClosure hf
  have := (show IsDenseInducing g from ⟨hg.isInducing, hd⟩).separableSpace
  have := CompactHausdorff.corsonCompact_separable_metrizable (X := closure (range f))
  exact ⟨hg.metrizableSpace, hg.secondCountableTopology⟩

/-- A subspace of an Eberlein compactum satisfying the countable chain condition
is second countable and metrizable. -/
theorem metrizable_of_eberlein_ccc [h : EberleinCompactSpace X] (hf : IsEmbedding f)
    (hc : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : MetrizableSpace Y ∧ SecondCountableTopology Y := by
  have := h.out.1
  have : CompactSpace (closure (range f)) :=
    isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : EberleinCompactSpace (closure (range f)) := eberlein_of_compact IsEmbedding.subtypeVal
  obtain ⟨g, hg, hd⟩ := embeddingClosure hf
  have : MetrizableSpace (closure (range f)) := by
    apply CompactHausdorff.eberleinCompact_ccc_metrizable
    intro S ho hp
    refine (countable_setOf_preimage_nonempty_of_ccc hg.continuous hc
      (fun s hs ↦ (ho s hs).1) hp).mono ?_
    intro V hv
    exact ⟨hv, hd.exists_mem_open (ho V hv).1 (ho V hv).2⟩
  exact ⟨hg.metrizableSpace, hg.secondCountableTopology⟩

end TopologyByExample.Subspaces
