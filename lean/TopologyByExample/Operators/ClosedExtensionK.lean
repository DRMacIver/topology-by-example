/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Closed extensions and compact covers

Every nonempty open of the closed extension is the result of adjoining the new
point to an open set. This operation preserves properness and transports k-covers
and their countable subcovers in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologyByExample.CoverGames

namespace TopologyByExample.ClosedExtension

variable {X : Type*}

private def enlarge (s : Set X) : Set (ClosedExtension X) := insert point (some '' s)

private theorem trace_enlarge (s : Set X) : some ⁻¹' enlarge s = s := by
  simp [enlarge]

private theorem enlarge_trace {s : Set (ClosedExtension X)} (hp : point ∈ s) :
    enlarge (some ⁻¹' s) = s := by
  ext z
  cases z with
  | point => simp [enlarge, hp]
  | coe x => simp [enlarge]

variable [TopologicalSpace X]

private theorem covers_enlarge {U : Set (Set X)} (h : Covers .compact U) :
    Covers .compact (enlarge '' U) := by
  intro K hK
  obtain ⟨u, hu, hsub⟩ := h _ (isClosedEmbedding_some.isCompact_preimage hK)
  refine ⟨_, mem_image_of_mem _ hu, fun z hz ↦ ?_⟩
  cases z with
  | point => exact mem_insert _ _
  | coe x => exact Or.inr (mem_image_of_mem _ (hsub hz))

/-- A closed extension is k-Lindelöf exactly when the original space is. -/
theorem kLindelof_iff :
    CountableSubcover .compact (ClosedExtension X) ↔ CountableSubcover .compact X := by
  constructor
  · intro h
    constructor
    intro U hU
    have hl : Legal .compact (enlarge '' U) := by
      refine ⟨hU.1.image _, ?_, ?_, covers_enlarge hU.2.2.2⟩
      · rintro _ ⟨u, hu, rfl⟩
        exact isOpen_insert_point_image (hU.2.1 _ hu)
      · rintro _ ⟨u, hu, he⟩
        have he' := trace_enlarge u
        rw [he, preimage_univ] at he'
        exact hU.2.2.1 (by simp) (he'.symm ▸ hu)
    obtain ⟨W, hw, hct, hc⟩ := h.out _ hl
    refine ⟨Set.preimage some '' W, ?_, hct.image _, fun K hK ↦ ?_⟩
    · rintro _ ⟨w, h, rfl⟩
      obtain ⟨u, hu, rfl⟩ := hw h
      rwa [trace_enlarge]
    · obtain ⟨w, hw, hs⟩ := hc _ ((show IsCompact K from hK).image continuous_some)
      exact ⟨_, mem_image_of_mem _ hw, image_subset_iff.mp hs⟩
  · intro h
    constructor
    intro V hV
    have hc : Covers .compact (enlarge ⁻¹' V) := by
      intro K hK
      obtain ⟨v, hv, hs⟩ := hV.2.2.2 _ (((show IsCompact K from hK).image
        continuous_some).insert point)
      refine ⟨some ⁻¹' v, ?_, image_subset_iff.mp ((subset_insert _ _).trans hs)⟩
      rw [mem_preimage, enlarge_trace (hs (mem_insert _ _))]
      exact hv
    have hl : Legal .compact (enlarge ⁻¹' V) := by
      obtain ⟨u, hu, -⟩ := hc _ isCompact_empty
      refine ⟨⟨u, hu⟩, fun s hs ↦ ?_, fun h1 h2 ↦ hV.2.2.1 h1 ?_, hc⟩
      · simpa only [trace_enlarge] using (hV.2.1 (enlarge s) hs).preimage continuous_some
      · simpa only [mem_preimage, enlarge, image_univ, insert_point_range_some] using h2
    obtain ⟨W, hw, hct, hc⟩ := h.out _ hl
    exact ⟨_, image_subset_iff.mpr hw, hct.image _, covers_enlarge hc⟩

end TopologyByExample.ClosedExtension
