/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishCutCover
public import TopologyByExample.Theorems.PolishLocalCut
public import TopologyByExample.Theorems.TriageBatch6Theorems

/-!
# Local compactness from local cuts

In a homogeneous locally connected Polish space with a countable dispersion set,
failure of local compactness would force every point to be a local cut point.
Then a countable family of paths would cover the space, contradicting Baire category.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

/-- A homogeneous locally connected Polish space with a countable dispersion set
is locally compact. -/
theorem locallyCompact_of_homogeneous_locallyConnected_cds {X : Type*} [TopologicalSpace X]
    [IsCompletelyMetrizableSpace X] [SeparableSpace X] [LocallyConnectedSpace X]
    [HomogeneousSpace X] [HasCountableDispersionSet X] :
    LocallyCompactSpace X := by
  cases isEmpty_or_nonempty X with
  | inl h => infer_instance
  | inr h =>
    by_contra hn
    have _ : NowhereLocallyCompactSpace X :=
      homogeneous_not_weaklyLocallyCompact_nowhereLocallyCompact (fun _ ↦ hn inferInstance)
    obtain ⟨V, x, ho, hc, hx, hcut⟩ := exists_local_cut_of_cds (X := X)
    apply hn
    have _ : SigmaCompactSpace X := by
      apply sigmaCompact_of_locallyConnected_localCut
      intro y
      obtain ⟨e, rfl⟩ := HomogeneousSpace.out x y
      refine ⟨e '' V, e.isOpenMap _ ho, hc.isPreconnected.image _ e.continuous.continuousOn,
        mem_image_of_mem _ hx, fun hpre ↦ hcut ?_⟩
      rw [← image_singleton, ← Set.image_sdiff e.injective] at hpre
      simpa using hpre.image e.symm e.symm.continuous.continuousOn
    exact homogeneous_sigmaCompact_t2_baire_locallyCompact

end TopologyByExample.PolishSpaces
