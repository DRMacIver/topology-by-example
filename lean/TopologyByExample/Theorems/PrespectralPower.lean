/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Topology.Compactness.LocallyCompact
public import TopologyByExample.Operators.ConsolidatedPart01

/-!
# Compact open bases for powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

/-- Products of compact prespectral spaces are prespectral. -/
theorem prespectralSpace_pi_of_compact {ι : Type*} {Y : ι → Type*}
    [∀ i, TopologicalSpace (Y i)] [∀ i, CompactSpace (Y i)] [∀ i, PrespectralSpace (Y i)] :
    PrespectralSpace (∀ i, Y i) := by
  classical
  apply PrespectralSpace.of_isTopologicalBasis (isTopologicalBasis_pi
    fun i ↦ PrespectralSpace.isTopologicalBasis (X := Y i))
  rintro _ ⟨U, F, hU, rfl⟩
  rw [← Set.univ_pi_ite]
  refine isCompact_univ_pi fun i ↦ ?_
  split
  · exact (hU i ‹_›).2
  · exact isCompact_univ

variable {X : Type*} [TopologicalSpace X]

/-- A countable power is prespectral exactly for compact prespectral factors. -/
theorem prespectralSpace_pi_nat_iff :
    PrespectralSpace (ℕ → X) ↔ PrespectralSpace X ∧ CompactSpace X := by
  refine ⟨fun h ↦ ⟨?_, weaklyLocallyCompactSpace_pi_nat_iff.mp inferInstance⟩,
    fun ⟨_, _⟩ ↦ prespectralSpace_pi_of_compact⟩
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_⟩
  intro x U hx hU
  obtain ⟨K, ⟨ho, hc⟩, hxK, hK⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show (fun _ : ℕ ↦ x) ∈ Function.eval 0 ⁻¹' U from hx) (hU.preimage (continuous_apply 0))
  exact ⟨_, ⟨isOpenMap_eval 0 K ho, hc.image (continuous_apply 0)⟩,
    ⟨_, hxK, rfl⟩, image_subset_iff.mpr hK⟩

/-- A countable power is locally compact exactly for compact locally compact factors. -/
theorem locallyCompactSpace_pi_nat_iff :
    LocallyCompactSpace (ℕ → X) ↔ LocallyCompactSpace X ∧ CompactSpace X := by
  refine ⟨fun h ↦ ⟨⟨?_⟩, weaklyLocallyCompactSpace_pi_nat_iff.mp inferInstance⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩
  intro x U hx
  obtain ⟨K, hn, hK, hc⟩ := h.local_compact_nhds (fun _ ↦ x) (Function.eval 0 ⁻¹' U)
    ((continuous_apply 0).continuousAt.preimage_mem_nhds hx)
  exact ⟨_, (isOpenMap_eval 0).image_mem_nhds hn, image_subset_iff.mpr hK,
    hc.image (continuous_apply 0)⟩

end TopologyByExample
