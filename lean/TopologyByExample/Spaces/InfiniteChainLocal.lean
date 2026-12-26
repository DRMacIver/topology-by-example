/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InfiniteChainProjection
public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Topology.Compactness.LocallyCompact

/-!
# Local compactness and compact open bases

Push compact neighbourhoods forward along the open projection. In the
opposite direction cut each pullback down by the level restriction.
This leaves its projection unchanged and thus preserves compactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.InfiniteChain

open OpenProblems.SpmAndArxivSurveys OpenProblems.Solutions.CoSober
open ChainExt

variable {Z : Type*} [TopologicalSpace Z] [PreirreducibleSpace Z] [CompactSpace Z]
  [T1Space Z] [Nontrivial Z] (o : Z)

/-- Local compactness transfers in both directions. -/
theorem locallyCompact_iff (h : ClosedResiduals o) :
    LocallyCompactSpace (Space o) ↔ LocallyCompactSpace Z := by
  have hp : IsOpenQuotientMap (proj o) :=
    ⟨fun z ↦ ⟨mu o z, rfl⟩, continuous_proj o, isOpenMap_proj o h⟩
  refine ⟨fun _ ↦ hp.locallyCompactSpace, fun _ ↦ ⟨?_⟩⟩
  intro y U hu
  obtain ⟨V, hv, ho, hy⟩ := mem_nhds_iff.mp hu
  obtain ⟨A, ha, hx, hs⟩ := refine_open o h ho hy
  obtain ⟨B, hb, hba, hc⟩ := local_compact_nhds (ha.mem_nhds hx)
  have hw := (isOpen_window o y).mem_nhds (mem_window o y)
  refine ⟨proj o ⁻¹' B ∩ window o y, inter_mem (hp.continuous.continuousAt hb) hw,
    (inter_subset_inter_left _ (preimage_mono hba)).trans (hs.trans hv), ?_⟩
  rwa [isCompact_iff o h, image_window]

/-- A basis of compact open sets transfers in both directions. -/
theorem prespectral_iff (h : ClosedResiduals o) :
    PrespectralSpace (Space o) ↔ PrespectralSpace Z := by
  constructor
  · intro hc
    refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_⟩
    intro z U hz hu
    obtain ⟨V, ⟨ho, hv⟩, hx, hs⟩ := hc.isTopologicalBasis.exists_subset_of_mem_open
      (a := mu o z) hz (hu.preimage (continuous_proj o))
    exact ⟨proj o '' V, ⟨isOpenMap_proj o h _ ho, hv.image (continuous_proj o)⟩,
      ⟨mu o z, hx, rfl⟩, image_subset_iff.mpr hs⟩
  intro hc
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_⟩
  intro y U hy hu
  obtain ⟨A, ha, hx, hs⟩ := refine_open o h hu hy
  obtain ⟨B, ⟨ho, hb⟩, hB, hba⟩ := hc.isTopologicalBasis.exists_subset_of_mem_open hx ha
  refine ⟨proj o ⁻¹' B ∩ window o y, ⟨(ho.preimage (continuous_proj o)).inter
    (isOpen_window o y), ?_⟩, ⟨hB, mem_window o y⟩,
    (inter_subset_inter_left _ (preimage_mono hba)).trans hs⟩
  rwa [isCompact_iff o h, image_window]

end TopologyByExample.InfiniteChain
