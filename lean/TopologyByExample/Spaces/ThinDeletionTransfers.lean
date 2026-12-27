/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionCategory
public import TopologyByExample.Theorems.PiBases

/-!
# Basic properties of bounded refinements

Nonempty opens refine each other in both topologies. Real-valued
functions and clopen sets stay the same.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem pi_weight [h : CountablePiWeight X] : CountablePiWeight (Space X κ) := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out
  refine ⟨_, ⟨?_, ?_⟩, hn.image (preimage toBase)⟩
  · rintro _ ⟨U, hu, rfl⟩
    exact ⟨(hb _ hu).1.preimage continuous_toBase, (hb _ hu).2.preimage toBase.surjective⟩
  · intro W hw hn
    obtain ⟨U, hu, hn, hs⟩ := inside hw hn
    obtain ⟨V, hv, hsub⟩ := hr U hu hn
    exact ⟨_, mem_image_of_mem _ hv, (preimage_mono hsub).trans hs⟩

theorem pi_second [SecondCountableTopology X] : CountablePiWeight (Space X κ) :=
  have := CountablePiWeight.of_second (X := X)
  pi_weight

theorem crowded [PerfectSpace X] : ¬HasIsolatedPoint (Space X κ) := by
  rintro ⟨x, hx⟩
  obtain ⟨V, hv, hn, hs⟩ := inside hx (singleton_nonempty _)
  have : NeBot (𝓝[≠] (toBase x)) :=
    perfectSpace_iff_forall_not_isolated.mp (inferInstance : PerfectSpace X) _
  obtain ⟨z, hz, hn⟩ := (dense_compl_singleton (toBase x)).inter_open_nonempty V hv hn
  exact hn (congrArg toBase (show toBase.symm z = x from hs hz))

theorem connected [PreconnectedSpace X] : PreconnectedSpace (Space X κ) :=
  by
    constructor
    simpa using IdealRefinement.isPreconnected (J := ideal X κ) isPreconnected_univ
      codense.codenseOn_univ

theorem separated [TotallySeparatedSpace X] : TotallySeparatedSpace (Space X κ) :=
  codense.totallySeparatedSpace_iff.mpr inferInstance

theorem functionally [FunctionallyHausdorffSpace X] :
    FunctionallyHausdorffSpace (Space X κ) :=
  codense.functionallyHausdorffSpace_iff.mpr inferInstance

theorem pseudo_iff : PseudocompactSpace (Space X κ) ↔ PseudocompactSpace X :=
  codense.pseudocompactSpace_iff

theorem baire [BaireSpace X] : BaireSpace (Space X κ) :=
  baire_iff.mpr inferInstance

end TopologyByExample.ThinDeletion
