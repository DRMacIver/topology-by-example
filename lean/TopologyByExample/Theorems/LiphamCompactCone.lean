/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeBlowUp
import Mathlib.Tactic.TypeStar

/-!
# Paracompactness of cone blow-ups with compact fibre

The product of the identity with the cone height is closed when the fibre is compact.
This gives closed neighbourhoods of the entire fibre inside any open set containing it.
The remaining graph admits locally finite refinements by metrizability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ConeBlowUp

variable {M : Type*} [MetricSpace M] {p : M} {D : Type*} [TopologicalSpace D]
  [Nonempty D] [SeparableSpace D] [CompactSpace D]

private theorem closed_nhds_fibre {W : Set (ConeBlowUp M p D)} (ho : IsOpen W)
    (hw : range fibre ⊆ W) :
    ∃ K ⊆ W, IsClosed K ∧ ∀ d : D, K ∈ 𝓝 (fibre d) := by
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp ho
  have : CompactSpace (UniformCone D) := UniformCone.compactSpace_iff.mpr inferInstance
  let q : M × UniformCone D → M × ℝ := Prod.map id UniformCone.height
  have hq : IsProperMap q := isProperMap_id.prodMap UniformCone.continuous_height.isProperMap
  have hp : (p, (1 : ℝ)) ∈ (q '' Uᶜ)ᶜ := by
    rintro ⟨⟨x, c⟩, hc, he⟩
    have hx : x = p := congrArg Prod.fst he
    have ht : c ∈ range (UniformCone.base : D → UniformCone D) := by
      rw [UniformCone.range_base]
      exact congrArg Prod.snd he
    obtain ⟨d, rfl⟩ := ht
    subst x
    exact hc (hw (mem_range_self d))
  obtain ⟨V, hv, hvc, hvs⟩ := exists_mem_nhds_isClosed_subset
    ((hq.isClosedMap _ hu.isClosed_compl).isOpen_compl.mem_nhds hp)
  have hf : Continuous (q ∘ (Subtype.val : ConeBlowUp M p D → M × UniformCone D)) :=
    hq.continuous.comp continuous_subtypeVal
  refine ⟨(q ∘ Subtype.val) ⁻¹' V, ?_, hvc.preimage hf, fun d ↦ hf.continuousAt hv⟩
  intro z hz
  by_contra hn
  exact hvs hz (mem_image_of_mem q hn)

/-- Replacing a point of a metric space by a compact fibre gives a paracompact cone blow-up. -/
theorem paracompactSpace_of_compact : ParacompactSpace (ConeBlowUp M p D) := by
  constructor
  intro ι U ho hc
  let f := fibre (M := M) (p := p) (D := D)
  let g := graph (M := M) (p := p) (D := D)
  have hf : IsCompact (range f) := isCompact_range isClosedEmbedding_fibre.continuous
  obtain ⟨I, hi⟩ := hf.elim_finite_subcover U ho (by rw [hc]; exact subset_univ _)
  obtain ⟨K, hks, hkc, hkn⟩ := closed_nhds_fibre
    (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho i) hi
  have hg : IsOpenEmbedding g := isOpenEmbedding_graph
  obtain ⟨V, hvo, hvc, hvf, hvs⟩ := precise_refinement (fun i ↦ g ⁻¹' U i)
    (fun i ↦ (ho i).preimage hg.continuous) (by rw [← preimage_iUnion, hc, preimage_univ])
  let R (i : ι) := g '' V i \ K
  have hrf : LocallyFinite R := by
    intro z
    by_cases hz : z.val.1 = p
    · obtain ⟨d, rfl⟩ := (mem_range_fibre_iff z).mpr hz
      refine ⟨K, hkn d, finite_empty.subset ?_⟩
      rintro i ⟨y, hy, hyk⟩
      exact (hy.2 hyk).elim
    obtain ⟨x, rfl⟩ := (mem_range_graph_iff z).mpr hz
    obtain ⟨T, ht, hfin⟩ := hvf x
    refine ⟨g '' T, hg.isOpenMap.image_mem_nhds ht, hfin.subset ?_⟩
    rintro i ⟨y, ⟨⟨a, ha, rfl⟩, -⟩, b, hb, he⟩
    exact ⟨a, ha, hg.injective he ▸ hb⟩
  let S (i : I) := U i.val
  refine ⟨I ⊕ ι, Sum.elim S R, ?_, ?_, (locallyFinite_of_finite S).sumElim hrf, ?_⟩
  · rintro (i | i)
    · exact ho i.val
    · exact (hg.isOpenMap _ (hvo i)).sdiff hkc
  · apply eq_univ_of_forall
    intro z
    by_cases hz : z ∈ K
    · obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp (hks hz)
      exact mem_iUnion.mpr ⟨Sum.inl ⟨i, hi⟩, hzi⟩
    have hne : z.val.1 ≠ p := by
      intro he
      obtain ⟨d, rfl⟩ := (mem_range_fibre_iff z).mpr he
      exact hz (mem_of_mem_nhds (hkn d))
    obtain ⟨x, rfl⟩ := (mem_range_graph_iff z).mpr hne
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hvc x
    exact mem_iUnion.mpr ⟨Sum.inr i, mem_image_of_mem g hi, hz⟩
  · rintro (i | i)
    · exact ⟨i.val, Subset.rfl⟩
    · exact ⟨i, sdiff_subset.trans (image_subset_iff.mpr (hvs i))⟩

end TopologyByExample.ConeBlowUp
