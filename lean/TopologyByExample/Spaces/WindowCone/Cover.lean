/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WindowCone.Cone
import TopologyByExample.Spaces.WindowCone.Basic
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.OrderedBound
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.Consolidated.Sweep30Part03

/-!
# Covering properties of a cone with open windows

Below height one the cone is σ-compact. The positive-height cylinders
over the individual windows are second countable and pairwise disjoint.
Together these give a point-finite open cover by metacompact subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.WindowCone

open UniformCone

variable {L : Type} [TopologicalSpace L] {W : Set L}

/-- A point-finite open cover by metacompact subspaces suffices for metacompactness. -/
private theorem metacompact_cover {X ι : Type} [TopologicalSpace X] (S : ι → Set X)
    (ho : ∀ i, IsOpen (S i)) (hc : ∀ x, ∃ i, x ∈ S i)
    (hf : ∀ x, {i | x ∈ S i}.Finite) (hm : ∀ i, MetacompactSpace (S i)) :
    MetacompactSpace X := by
  classical
  refine ⟨fun U hu hcov ↦ ?_⟩
  have h (i : ι) := (hm i).pointFinite_refinement
    (preimage (Subtype.val : S i → X) '' U) (by
      rintro _ ⟨u, h, rfl⟩
      exact (hu u h).preimage continuous_subtypeVal) (by
      refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨u, h, hx⟩ := mem_sUnion.mp (hcov ▸ mem_univ x.val : x.val ∈ ⋃₀ U)
      exact mem_sUnion.mpr ⟨_, ⟨u, h, rfl⟩, hx⟩)
  choose V hv hvcover hvfinite href using h
  let T (i : ι) := image (Subtype.val : S i → X) '' V i
  refine ⟨⋃ i, T i, ?_, ?_, ?_, ?_⟩
  · intro t ht
    obtain ⟨i, v, hv', rfl⟩ := mem_iUnion.mp ht
    exact (ho i).isOpenEmbedding_subtypeVal.isOpenMap _ (hv i v hv')
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := hc x
    obtain ⟨v, hv', hx⟩ := mem_sUnion.mp
      (hvcover i ▸ mem_univ (⟨x, hi⟩ : S i) : (⟨x, hi⟩ : S i) ∈ ⋃₀ V i)
    exact mem_sUnion.mpr ⟨_, mem_iUnion.mpr ⟨i, _, hv', rfl⟩, ⟨⟨x, hi⟩, hx, rfl⟩⟩
  · intro x
    have hfin (i : ι) (hi : x ∈ S i) : {t ∈ T i | x ∈ t}.Finite := by
      apply ((hvfinite i ⟨x, hi⟩).image (fun v : V i ↦ Subtype.val '' (v.val))).subset
      rintro t ⟨⟨v, hv', rfl⟩, z, hz, rfl⟩
      exact ⟨⟨v, hv'⟩, hz, rfl⟩
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((hf x).biUnion hfin).subset
    rintro _ ⟨⟨t, ht⟩, hx, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp ht
    have hs : t ⊆ S i := by
      obtain ⟨v, _, rfl⟩ := hi
      exact fun _ ⟨z, _, hz⟩ ↦ hz ▸ z.property
    exact mem_biUnion (hs hx) ⟨hi, hx⟩
  · intro t ht
    obtain ⟨i, v, hv', rfl⟩ := mem_iUnion.mp ht
    obtain ⟨_, ⟨u, hu', rfl⟩, hsub⟩ := href i v hv'
    exact ⟨u, hu', image_subset_iff.mpr hsub⟩

/-- An open part of a uniform cone cut out by disjoint second-countable windows
at height one is metacompact. -/
theorem metacompact [Nonempty L] [CompactSpace L] [T2Space L] (w : Windows W) :
    MetacompactSpace (Space W) := by
  have : CompactSpace (UniformCone L) := UniformCone.compactSpace
  let e (i : OmegaOne) : w.piece i × ConeHeight → UniformCone L :=
    of ∘ Prod.map Subtype.val id
  have he (i : OmegaOne) : IsOpenEmbedding (e i) :=
    isOpenEmbedding_of.comp ((w.isOpen i).isOpenEmbedding_subtypeVal.prodMap .id)
  let S : Option OmegaOne → Set (Space W)
    | none => {x | height x.val < 1}
    | some i => Subtype.val ⁻¹' range (e i)
  apply metacompact_cover S
  · rintro (_ | i)
    · exact isOpen_lt (continuous_height.comp continuous_subtypeVal) continuous_const
    exact (he i).isOpen_range.preimage continuous_subtypeVal
  · rintro ⟨z, hz | ⟨p, hp, rfl⟩⟩
    · exact ⟨none, hz⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (w.cover.symm ▸ hp.1 : p.1 ∈ ⋃ i, w.piece i)
    exact ⟨some i, (⟨p.1, hi⟩, p.2), rfl⟩
  · intro x
    have h : {i | x.val ∈ range (e i)}.Subsingleton := by
      rintro i ⟨p, hp⟩ j ⟨q, hq⟩
      have hxy : p.1.val = q.1.val :=
        congrArg Prod.fst (of_injective (hp.trans hq.symm))
      exact by_contra fun hn ↦ disjoint_left.mp (w.disjoint hn) p.1.property
        (hxy.symm ▸ q.1.property)
    apply ((h.finite.image some).insert none).subset
    rintro (_ | i) hi
    · exact Or.inl rfl
    exact Or.inr ⟨i, hi, rfl⟩
  · rintro (_ | i)
    · change MetacompactSpace {x : Space W | height x.val < 1}
      have : SigmaCompactSpace {x : Space W | height x.val < 1} :=
        isSigmaCompact_iff_sigmaCompactSpace.mp sigmaCompact_below
      infer_instance
    have := w.small i
    have := (he i).isEmbedding.toHomeomorph.symm.isEmbedding.secondCountableTopology
    let f (z : S (some i)) : range (e i) := ⟨z.val.val, z.property⟩
    have hf : IsInducing ((Subtype.val : range (e i) → UniformCone L) ∘ f) :=
      (IsInducing.subtypeVal (t := region W)).comp (IsInducing.subtypeVal (t := S (some i)))
    have := (IsInducing.subtypeVal.of_comp_iff.mp hf).secondCountableTopology
    infer_instance

/-- Every subspace of the uniform cone over a linearly ordered space
has countable dimension. -/
theorem countableDimensional [LinearOrder L] [OrderTopology L] (W : Set L) :
    CountableDimensionalSpace (Space W) := by
  have : GeneralizedOrderedSpace L :=
    generalizedOrdered_of_orderable ⟨inferInstance, inferInstance⟩
  have : CountableDimensionalSpace L := GeneralizedOrderedSpace.countableDimensional
  have : CountableDimensionalSpace (UniformCone L) :=
    OpenProblems.Solutions.Sweep30F1Toolkit.uniformCone_countableDimensional
  exact PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

end TopologyByExample.WindowCone
