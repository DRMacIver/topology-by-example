/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanNormal
public import TopologyByExample.Theorems.ProjectionFanSize
public import TopologyByExample.Theorems.ProjectionTagTopology
import TopologyByExample.Theorems.Networks
import Mathlib.Topology.EMetricSpace.Paracompact
import TopologyByExample.Theorems.UltrametricPairs
import TopologyByExample.Spaces.Sphere

/-!
# Covers and discrete kernels of filtered stars

Cut a refinement on the punctured space off near the hub and add back
one member of the original cover. For a neighbourhood assignment, first
cover the sphere by finitely many assigned neighbourhoods. What is left
is a closed subspace of the metrizable sum of the punctured arms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.IndependentProjection.Fan

open Space WedgeAt

variable {ι X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem para [RegularSpace Y] [ParacompactSpace X] {e : X → Y}
    (he : IsOpenEmbedding e) (z : Y) (h : ∀ y, y = z ∨ y ∈ range e) :
    ParacompactSpace Y := by
  constructor
  intro α U hu hc
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ z : z ∈ ⋃ i, U i)
  obtain ⟨C, hn, hcl, hs⟩ := exists_mem_nhds_isClosed_subset ((hu a).mem_nhds ha)
  obtain ⟨β, t, ht, hcov, hf, hr⟩ :=
    ParacompactSpace.locallyFinite_refinement α (fun i ↦ e ⁻¹' U i)
      (fun i ↦ (hu i).preimage he.continuous) (by rw [← preimage_iUnion, hc, preimage_univ])
  let V (b : β) := (e '' t b) \ C
  refine ⟨Option β, Option.elim' (U a) V, ?_, ?_, ?_, ?_⟩
  · rintro (_ | b)
    · exact hu a
    exact (he.isOpenMap _ (ht b)).sdiff hcl
  · refine eq_univ_of_forall fun y ↦ mem_iUnion.mpr ?_
    by_cases hy : y ∈ U a
    · exact ⟨none, hy⟩
    obtain ⟨x, rfl⟩ := (h y).resolve_left (by rintro rfl; contradiction)
    obtain ⟨b, hb⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃ b, t b)
    exact ⟨some b, mem_image_of_mem _ hb, fun h' ↦ hy (hs h')⟩
  · apply LocallyFinite.option_elim'
    intro y
    rcases h y with rfl | ⟨x, rfl⟩
    · refine ⟨C, hn, (finite_empty.subset ?_)⟩
      rintro b ⟨w, hw, hv⟩
      exact (hw.2 hv).elim
    obtain ⟨W, hw, hfin⟩ := hf x
    refine ⟨e '' W, he.isOpenMap.image_mem_nhds hw, hfin.subset ?_⟩
    rintro b ⟨w, ⟨⟨u, hu, rfl⟩, -⟩, v, hv, hh⟩
    exact ⟨u, hu, he.injective hh ▸ hv⟩
  rintro (_ | b)
  · exact ⟨a, Subset.rfl⟩
  obtain ⟨i, hi⟩ := hr b
  exact ⟨i, sdiff_subset.trans (image_subset_iff.mpr hi)⟩

variable {F : Filter ι} {P : Set X} {o : X} {s : Tag.S} [Nonempty ι] [MetrizableSpace X]
  [RegularSpace (Space F P o)] [T1Space (Space F P o)]

theorem tagged_para : ParacompactSpace (Tagged F P o s) := by
  have := arms_metric (ι := ι) (o := o)
  let := metrizableSpaceMetric (WithDiscreteTopology ι × {x : X // x ≠ o})
  have : ParacompactSpace (Space F P o) := para away_open hub cover
  exact Tag.axes.paracompactSpace

theorem tagged_completelyNormal : CompletelyNormalSpace (Tagged F P o s) :=
  (WedgeAt.completelyNormalSpace_iff isClosed_singleton isClosed_singleton).mpr
    ⟨inferInstance, completelyNormal⟩



omit [RegularSpace (Space F P o)] in
/-- Cover the compact sphere first, then find a discrete kernel on the
closed remainder inside the sum of metric arms. -/
theorem tagged_d : VanDouwenDSpace (Tagged F P o s) := by
  classical
  let W := Tagged F P o s
  have hw : IsClosedEmbedding (fun z : W ↦ (retractLeft z, retractRight z)) := Tag.axes
  have : T1Space W := hw.isEmbedding.t1Space
  let e := (inr : Space F P o → W) ∘ away
  have he : IsEmbedding e := (isClosedEmbedding_inr isClosed_singleton).isEmbedding.comp
    away_open.isEmbedding
  have := arms_metric (ι := ι) (o := o)
  have : MetrizableSpace (range e) := he.toHomeomorph.symm.isEmbedding.metrizableSpace
  intro N hn
  have hk := isCompact_range (WedgeAt.continuous_inl (x₀ := s) (y₀ := (hub : Space F P o)))
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover N (fun z ↦ (hn z).2)
    (fun z _ ↦ mem_iUnion.mpr ⟨z, (hn z).1⟩)
  let C := (⋃ x ∈ t, N x)ᶜ
  have hc : IsClosed C :=
    (isOpen_biUnion fun x _ ↦ (hn x).2).isClosed_compl
  have hr : C ⊆ range e := by
    intro z hz
    rcases Tag.parts z with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · exact (hz (ht (mem_range_self _))).elim
    rcases cover b with rfl | ⟨x, rfl⟩
    · exact (hz (ht ⟨s, by simp⟩)).elim
    exact mem_range_self _
  have : MetrizableSpace C := (IsEmbedding.inclusion hr).metrizableSpace
  have := sigmaLocallyFiniteBase_of_metrizableSpace (X := C)
  have := SigmaLocallyFiniteKNetwork.of_basis (X := C)
  have := SigmaLocallyFiniteKNetwork.network (X := C)
  have hd : VanDouwenDSpace C := vanDouwen_of_t1_sigmaLocallyFiniteNetwork
  obtain ⟨D, hcl, hi, hcov⟩ := hd (fun z ↦ Subtype.val ⁻¹' N z.val)
    (fun z ↦ ⟨(hn z.val).1, (hn z.val).2.preimage continuous_subtypeVal⟩)
  have he' := hc.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed.mp hcl
  have hf := t.finite_toSet
  refine ⟨_, hf.isClosed.union he',
    hf.isDiscrete.union (hi.image IsInducing.subtypeVal) hf.isClosed he', ?_⟩
  refine eq_univ_of_forall fun z ↦ mem_iUnion₂.mpr ?_
  by_cases hz : z ∈ C
  · obtain ⟨x, hx, h⟩ := mem_iUnion₂.mp
      (show (⟨z, hz⟩ : C) ∈ ⋃ x ∈ D, Subtype.val ⁻¹' N x.val by rw [hcov]; trivial)
    exact ⟨x.val, .inr (mem_image_of_mem _ hx), h⟩
  obtain ⟨x, hx, h⟩ := mem_iUnion₂.mp (not_not.mp hz)
  exact ⟨x, .inl hx, h⟩

end TopologyByExample.IndependentProjection.Fan
