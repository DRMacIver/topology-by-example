/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CompactOpenCounts
public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.Networks
import TopologyByExample.Cardinals.StandardQualitative
import TopologyByExample.Theorems.CpClopen
import TopologyByExample.Theorems.RegularDiagonalSections

/-!
# Counting clopen sets in pseudocompact spaces with a countable network

Represent the clopen sets on a compact second-countable image in a
Boolean cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

open PointwiseFunctionSpace

variable {X : Type*} [TopologicalSpace X]

/-- A pseudocompact space with a countable network has countably many clopen sets. -/
theorem CountableNetwork.countablyManyClopenSets [PseudocompactSpace X] [CountableNetwork X] :
    CountablyManyClopenSets X := by
  have hn : CountableNetwork (ClopenImage X) := by
    obtain ⟨N, hc, hN⟩ := CountableNetwork.out (X := X)
    refine ⟨⟨_, hc.image (Set.image (toClopenImage X)), fun y U ho hy ↦ ?_⟩⟩
    obtain ⟨x, rfl⟩ := surjective_toClopenImage y
    obtain ⟨A, ha, hx, hs⟩ := hN x _ (ho.preimage (toClopenImage X).continuous) hy
    exact ⟨_, mem_image_of_mem _ ha, mem_image_of_mem _ hx, image_subset_iff.mpr hs⟩
  have := PseudocompactSpace.of_surjective (toClopenImage X).continuous surjective_toClopenImage
  have := CountableNetwork.hereditarilyLindelof (X := ClopenImage X)
  have hf : FeeblyCompactSpace (ClopenImage X) := RegularDiagonals.feeble_of_pseudocompact
  have := hf.quasiHClosed.compact
  have := Cardinals.Standard.secondCountable_of_compact (X := ClopenImage X)
  have : CountableKNetwork (ClopenImage X) := CountableKNetwork.of_secondCountable
  have : CountablyManyClopenSets (ClopenImage X) := Cardinals.countablyManyClopenSets_of_compact
  let f (U : {V : Set (ClopenImage X) | IsClopen V}) : {V : Set X | IsClopen V} :=
    ⟨_, U.property.preimage (toClopenImage X).continuous⟩
  refine Function.Surjective.countable (f := f) ?_
  intro U
  obtain ⟨V, hv, he⟩ := clopenImage_preimage U.property
  exact ⟨⟨V, hv⟩, Subtype.ext he⟩

end TopologyByExample
