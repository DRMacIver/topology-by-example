/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NovakTightness
public import TopologyByExample.Theorems.LinesWithOrigins

/-!
# Doubling a nonprincipal point of Novák's space

Splitting one point into finitely many origins preserves both countable compactness
and anticompactness. For a nonprincipal ultrafilter in Novák's space, doubling it also
gives a pair of points without disjoint neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

namespace WithOrigins

variable {X I : Type*} [TopologicalSpace X] {p : X}

/-- The finitely many countably compact sheets cover the space. -/
theorem countablyCompactSpace [CountablyCompactSpace X] [Finite I] :
    CountablyCompactSpace (WithOrigins X p I) := by
  refine ⟨?_⟩
  rw [← iUnion_range_chart]
  apply isCountablyCompact_iUnion
  intro i
  rw [← image_univ]
  exact CountablyCompactSpace.isCountablyCompact_univ.image (continuous_chart i)

/-- Projection sends a compact subset to a finite set, with each point lifted to at most one
point per sheet. -/
theorem anticompactSpace [AnticompactSpace X] [Finite I] :
    AnticompactSpace (WithOrigins X p I) where
  finite_of_isCompact K hK := by
    have h := AnticompactSpace.finite_of_isCompact _ (hK.image continuous_proj)
    have hf : (sheets (proj '' K) : Set (WithOrigins X p I)).Finite :=
      finite_iUnion fun i ↦ h.image (chart i)
    apply hf.subset
    intro q hq
    obtain ⟨x, i, rfl⟩ := exists_mk q
    exact mem_iUnion.mpr ⟨i, x, mem_image_of_mem proj hq, rfl⟩

/-- Projection retracts the space onto any one sheet, so countable tightness descends. -/
theorem countablyTightSpace_of_withOrigins [Nonempty I]
    [h : CountablyTightSpace (WithOrigins X p I)] : CountablyTightSpace X := by
  obtain ⟨i⟩ := ‹Nonempty I›
  refine ⟨fun A x hx ↦ ?_⟩
  have hcl : chart i x ∈ closure (chart i '' A : Set (WithOrigins X p I)) :=
    image_closure_subset_closure_image (continuous_chart i) (mem_image_of_mem _ hx)
  obtain ⟨C, hc, hcnt, hmem⟩ := h.out _ _ hcl
  refine ⟨proj '' C, ?_, hcnt.image _,
    image_closure_subset_closure_image continuous_proj (mem_image_of_mem _ hmem)⟩
  rintro _ ⟨z, hz, rfl⟩
  obtain ⟨y, hy, rfl⟩ := hc hz
  exact hy

end WithOrigins

/-- Countable tightness can be checked on the open sheets. -/
theorem WithOrigins.countablyTightSpace {X I : Type*} [TopologicalSpace X] [T1Space X]
    [h : CountablyTightSpace X] {p : X} : CountablyTightSpace (WithOrigins X p I) := by
  refine ⟨fun A q hq ↦ ?_⟩
  obtain ⟨x, i, rfl⟩ := exists_mk q
  have hx : x ∈ closure (chart i ⁻¹' A) :=
    (isOpenMap_chart i).preimage_closure_subset_closure_preimage hq
  obtain ⟨B, hB, hc, hb⟩ := h.out _ _ hx
  exact ⟨chart i '' B, image_subset_iff.mpr hB, hc.image _,
    image_closure_subset_closure_image (continuous_chart i) (mem_image_of_mem _ hb)⟩

namespace DoubleNovak

open NovakSpace NovakAccumulation

/-- Fix a nonprincipal point of Novák's space. -/
def point : Carrier :=
  let S : Family := ⟨principals, principals_countable, principals_infinite⟩
  ⟨(meets_accumulation S).choose, Or.inr (meets_accumulation S).choose_spec.1⟩

/-- The chosen ultrafilter is in the closure of the principal points. -/
theorem point_neBot : (𝓝[≠] point).NeBot := by
  have hn : point.val ∉ principals :=
    (meets_accumulation ⟨principals, principals_countable, principals_infinite⟩).choose_spec.2.2
  rw [← mem_closure_iff_nhdsWithin_neBot, IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  refine closure_mono ?_ (denseRange_pure point.val)
  rintro _ ⟨n, rfl⟩
  refine ⟨⟨pure n, Or.inl (mem_range_self n)⟩, ?_, rfl⟩
  intro he
  exact hn ⟨n, congrArg Subtype.val he⟩

/-- Novák's space with a nonprincipal point doubled. -/
abbrev Space := WithOrigins Carrier point Bool

/-- Points are closed in the doubled space. -/
theorem t1Space : T1Space Space := inferInstance

/-- The distinct origins have no disjoint neighbourhoods. -/
theorem not_t2Space : ¬T2Space Space :=
  have := point_neBot
  WithOrigins.not_t2Space

/-- The doubled space is countably compact. -/
theorem countablyCompactSpace : CountablyCompactSpace Space :=
  WithOrigins.countablyCompactSpace

/-- Compact subsets are finite. -/
theorem anticompactSpace : AnticompactSpace Space :=
  have := NovakSpace.anticompactSpace
  WithOrigins.anticompactSpace

/-- The doubled space fails countable tightness, as does either sheet. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Space :=
  fun _ ↦ NovakSpace.not_countablyTightSpace
    (WithOrigins.countablyTightSpace_of_withOrigins (I := Bool) (p := point))

end DoubleNovak

end TopologyByExample
