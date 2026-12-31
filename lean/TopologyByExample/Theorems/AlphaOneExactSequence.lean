/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudoRelative
public import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.Theorems.DowkerTransfers

/-!
# Sequential compactness and pseudoradiality at infinity

A sequence failing to tend to infinity visits some closed compact set
infinitely often. Thus sequential compactness of the compactification
amounts to testing sequential compactness on just these subsets.
Pseudoradiality suffices and itself passes back to the open subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The preimage of a pseudoradial space by an open embedding is pseudoradial. -/
theorem RadialMore.Pseudo.of_openEmbedding [h : RadialMore.Pseudo Y] {f : X → Y}
    (hf : IsOpenEmbedding f) : RadialMore.Pseudo X := by
  constructor
  intro A ha
  let B := f '' A ∪ (range f)ᶜ
  have hc : RadialMore.ChainClosed B := by
    intro S _ _ _ hs y ht
    by_cases hy : y ∈ range f
    · obtain ⟨x, rfl⟩ := hy
      obtain ⟨i, hi⟩ := eventually_atTop.mp
        (ht.eventually (hf.isOpen_range.mem_nhds (mem_range_self x)))
      have hm (s : S) : (max i s).val ∈ f '' A :=
        (hs (max i s).property).resolve_right (not_not.mpr (hi _ (le_max_left i s)))
      choose g hg hge using hm
      have hmax : Tendsto (fun s : S ↦ max i s) atTop atTop :=
        tendsto_atTop_mono (fun _ ↦ le_max_right _ _) tendsto_id
      have hlim : Tendsto g atTop (𝓝 x) := hf.isEmbedding.tendsto_nhds_iff.mpr
        ((ht.comp hmax).congr fun s ↦ (hge s).symm)
      exact .inl (mem_image_of_mem f (ha.mem hg hlim))
    exact .inr hy
  have he : f ⁻¹' B = A := by
    ext x
    exact ⟨fun hx ↦ hf.injective.mem_set_image.mp
      (hx.resolve_right (not_not.mpr (mem_range_self x))),
      fun hx ↦ .inl (mem_image_of_mem f hx)⟩
  exact he ▸ (h.out _ hc).preimage hf.continuous

namespace OnePointTests

/-- Pseudoradiality passes back to the ordinary points. -/
theorem pseudo_of_onePoint [RadialMore.Pseudo (OnePoint X)] : RadialMore.Pseudo X :=
  RadialMore.Pseudo.of_openEmbedding isOpenEmbedding_coe

/-- Sequential compactness of the compactification is detected by
closed compact subsets of the original space. -/
theorem seqCompact_iff : SeqCompactSpace (OnePoint X) ↔
    ∀ K : Set X, IsClosed K → IsCompact K → IsSeqCompact K := by
  constructor
  · intro h K hc hk u hu
    have hK := isClosed_image_coe.mpr ⟨hc, hk⟩
    obtain ⟨z, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq
      (fun n ↦ (u n : OnePoint X))
    obtain ⟨x, hx, rfl⟩ := hK.mem_of_tendsto ht (Eventually.of_forall fun n ↦
      mem_image_of_mem _ (hu (φ n)))
    exact ⟨x, hx, φ, hφ, isOpenEmbedding_coe.isEmbedding.tendsto_nhds_iff.mpr ht⟩
  intro h
  constructor
  intro u _
  by_cases hu : Tendsto u atTop (𝓝 ∞)
  · exact ⟨∞, mem_univ _, id, strictMono_id, hu⟩
  rw [hasBasis_nhds_infty.tendsto_right_iff] at hu
  push Not at hu
  obtain ⟨K, ⟨hc, hk⟩, hfreq⟩ := hu
  have hm : ∃ᶠ n in atTop, u n ∈ ((↑) : X → OnePoint X) '' K := by
    refine hfreq.mono fun n hn ↦ ?_
    cases he : u n with
    | infty => exact (hn (.inr he)).elim
    | coe x =>
      refine ⟨x, ?_, rfl⟩
      exact by_contra fun hx ↦ hn (.inl ⟨x, hx, he.symm⟩)
  obtain ⟨z, -, φ, hφ, ht⟩ :=
    ((h K hc hk).image OnePoint.continuous_coe.seqContinuous).subseq_of_frequently_in hm
  exact ⟨z, mem_univ _, φ, hφ, ht⟩

/-- The compactification of a pseudoradial space is sequentially compact. -/
theorem seqCompact_pseudo [RadialMore.Pseudo X] : SeqCompactSpace (OnePoint X) := by
  refine seqCompact_iff.mpr fun K hc hk ↦ isSeqCompact_iff_seqCompactSpace.mpr ?_
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : RadialMore.Pseudo K := RadialMore.Pseudo.of_closedEmbedding hc.isClosedEmbedding_subtypeVal
  exact RadialMore.Pseudo.seqCompactSpace

end OnePointTests

end TopologyByExample
