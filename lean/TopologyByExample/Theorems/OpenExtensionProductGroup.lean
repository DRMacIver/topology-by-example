/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProductGroupExamples
public import TopologyByExample.Theorems.CompactOpenSaturatedCover
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.FiniteNeighbourhoods

/-!
# Compact-open groups of products with open extensions

When the first factor is Alexandrov and the second is the open extension
of a T₁ space without isolated points, the points with least open
neighbourhoods form the closed layer over the extension point. Compactness
of the original second factor gives compact traces on the other layer for
all compact saturated sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.HomeoGroups.ProductAction

open OpenExtension

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem compact_trace [CompactSpace Y] {K : Set (X × OpenExtension Y)}
    (hk : IsCompact K) (hs : IsSaturated K) :
    IsCompact ((Prod.map id OpenExtension.some : X × Y → X × OpenExtension Y) ⁻¹' K) := by
  let j : X × Y → X × OpenExtension Y := Prod.map id OpenExtension.some
  refine isCompact_iff_ultrafilter_le_nhds'.mpr fun f hf ↦ ?_
  obtain ⟨⟨x, z⟩, hx, ht⟩ := hk.ultrafilter_le_nhds' (f.map j) (Ultrafilter.mem_map.mpr hf)
  cases z with
  | coe y =>
    have hj : IsEmbedding j := IsEmbedding.id.prodMap isEmbedding_some
    exact ⟨(x, y), hx, tendsto_id'.mp (hj.tendsto_nhds_iff.mpr ht)⟩
  | point =>
    obtain ⟨y, _, hy⟩ := isCompact_univ.ultrafilter_le_nhds' (f.map Prod.snd) univ_mem
    have hx' : Tendsto Prod.fst f.toFilter (𝓝 x) :=
      (continuous_fst.tendsto (x, (point : OpenExtension Y))).comp
        (show Tendsto j f.toFilter (𝓝 (x, point)) from ht)
    have hy' : Tendsto Prod.snd f.toFilter (𝓝 y) := hy
    refine ⟨(x, y), ?_, tendsto_id'.mp (hx'.prodMk_nhds hy')⟩
    exact isSaturated_iff_forall_specLE.mp hs _ hx (x, OpenExtension.some y)
      (specLE_iff_specializes.mpr (specializes_rfl.prod (specializes_point _)))

private theorem least_neighbourhood [AlexandrovDiscrete X] [T1Space Y]
    (hy : ¬HasIsolatedPoint Y) (z : X × OpenExtension Y) :
    IsOpen (saturation {z}) ↔ z.2 = point := by
  obtain ⟨x, z⟩ := z
  cases z with
  | point =>
    have he : saturation {(x, (point : OpenExtension Y))} = Prod.fst ⁻¹' saturation {x} := by
      ext ⟨a, b⟩
      rw [saturation_singleton_eq, mem_ofPred, mem_preimage, saturation_singleton_eq,
        mem_ofPred, specLE_iff_specializes, specLE_iff_specializes]
      exact ⟨fun h ↦ h.map continuous_fst, fun h ↦ h.prod (specializes_point b)⟩
    rw [he]
    have ho : IsOpen (saturation {x}) := isOpen_sInter (fun _ h ↦ h.1)
    exact iff_of_true (ho.preimage continuous_fst) rfl
  | coe y =>
    refine iff_of_false (fun ho ↦ hy ⟨y, ?_⟩) (some_ne_point y)
    let i : Y → X × OpenExtension Y := fun b ↦ (x, OpenExtension.some b)
    have hi : IsEmbedding i := (isEmbedding_prodMkRight x).comp isEmbedding_some
    have he : i ⁻¹' saturation {i y} = {y} := by
      ext b
      rw [mem_preimage, saturation_singleton_eq, mem_ofPred, specLE_iff_specializes,
        hi.isInducing.specializes_iff, mem_singleton_iff]
      exact ⟨Specializes.eq, fun h ↦ h ▸ specializes_rfl⟩
    rw [← he]
    exact ho.preimage hi.continuous

/-- In a product with an Alexandrov factor, adjoining a point to the other
factor by open extension preserves the compact-open group property when
both layers have it and the second factor is compact T₁ without isolated points. -/
theorem compactOpen_prod_openExtension [AlexandrovDiscrete X] [CompactSpace Y] [T1Space Y]
    [CompactOpenHomeoGroup X] [CompactOpenHomeoGroup (X × Y)] (hy : ¬HasIsolatedPoint Y) :
    CompactOpenHomeoGroup (X × OpenExtension Y) := by
  let i : X → X × OpenExtension Y := fun x ↦ (x, point)
  let j : X × Y → X × OpenExtension Y := Prod.map id OpenExtension.some
  have hi : range i = Prod.snd ⁻¹' {point} := by
    ext ⟨x, z⟩
    exact ⟨by rintro ⟨a, h⟩; exact (congrArg Prod.snd h).symm,
      fun h ↦ ⟨x, Prod.ext rfl (show z = point from h).symm⟩⟩
  have hj : range j = (range i)ᶜ := by
    rw [hi]
    ext ⟨x, z⟩
    cases z with
    | point =>
      exact iff_of_false (by rintro ⟨⟨a, b⟩, h⟩; exact some_ne_point b (congrArg Prod.snd h))
        (fun h ↦ h rfl)
    | coe y => exact iff_of_true ⟨(x, y), rfl⟩ (some_ne_point y)
  have hc : IsClosedEmbedding i :=
    ⟨isEmbedding_prodMkLeft point, hi.symm ▸ isClosed_singleton_point.preimage continuous_snd⟩
  have h (e : X × OpenExtension Y ≃ₜ X × OpenExtension Y) (z : X × OpenExtension Y) :
      e z ∈ range i ↔ z ∈ range i := by
    rw [hi, mem_preimage, mem_preimage, mem_singleton_iff, mem_singleton_iff,
      ← least_neighbourhood hy, ← least_neighbourhood hy, ← image_singleton,
      ← Homeomorph.image_saturation, e.isOpen_image]
  refine compactOpenHomeoGroup_of_saturated_cover hc.isEmbedding
    (show IsEmbedding j from IsEmbedding.id.prodMap isEmbedding_some)
    (by rw [hj, union_compl_self]) (fun hk _ ↦ hc.isCompact_preimage hk) compact_trace h ?_
  intro e z
  rw [hj, mem_compl_iff, mem_compl_iff, h]

/-- The closed extension of the descending comb times the open extension
of the interval has a topological compact-open homeomorphism group. -/
theorem descendingComb_openExtension_interval :
    CompactOpenHomeoGroup (ClosedExtension DescendingComb × OpenExtension unitInterval) := by
  have : AlexandrovDiscrete DescendingComb := LocallyFiniteSpace.alexandrov
  have : CompactOpenHomeoGroup (ClosedExtension DescendingComb) :=
    closedExtension_compactOpenHomeoGroup_iff.mpr LocallyFiniteSpace.compactOpen
  have := descendingComb_interval
  apply compactOpen_prod_openExtension
  rintro ⟨⟨x, hx⟩⟩
  exact (isClopen_iff.mp ⟨isClosed_singleton, hx⟩).elim
    (singleton_nonempty x).ne_empty (singleton_ne_univ x)

end TopologyByExample.HomeoGroups.ProductAction
