/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PeanoRecognitionDispersion
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.TinyBundle017
import TopologyByExample.Theorems.HomeomorphInvariance
import TopologyByExample.Spaces.CWCircleBase

/-!
# Recognising the real line from contractibility and dispersion

Contractibility supplies paths and rules out the compact alternative in the
classification of homogeneous Polish continua with a countable dispersion set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X] [IsCompletelyMetrizableSpace X] [SeparableSpace X]
  [ContractibleSpace X] [HomogeneousSpace X] [HasCountableDispersionSet X]

/-- A nontrivial contractible homogeneous Polish space with a countable dispersion
set is homeomorphic to the real line. -/
theorem line_of_contractible_dispersion [Nontrivial X] : Nonempty (X ≃ₜ ℝ) := by
  let := upgradeIsCompletelyMetrizable X
  have : SecondCountableTopology X := UniformSpace.secondCountable_of_separable X
  have hn : ¬ PunctiformSpace X := by
    intro hp
    obtain ⟨x, y, hxy⟩ := exists_pair_ne X
    have := punctiform_totallyPathDisconnected (X := X)
    exact hxy (TotallyPathDisconnectedSpace.eq_of_joined x y (PathConnectedSpace.joined x y))
  have := locallyConnected_of_homogeneous_cds_not_punctiform hn
  apply line_of_homogeneous_dispersion
  intro hc
  obtain ⟨e⟩ := circle_of_homogeneous_dispersion (X := X)
  exact CWManifolds.circle_not_contractible (e.contractibleSpace_iff.mp inferInstance)

/-- The orderability conclusion also covers the one-point space. -/
theorem orderable_of_contractible_dispersion :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  rcases subsingleton_or_nontrivial X with h | h
  · let o := LinearOrder.lift' (fun _ : X ↦ (0 : ℕ)) (fun _ _ _ ↦ Subsingleton.elim _ _)
    exact ⟨o, ⟨Subsingleton.elim _ _⟩⟩
  obtain ⟨e⟩ := line_of_contractible_dispersion (X := X)
  exact (Homeomorph.linearlyOrderable_iff e).2 ⟨inferInstance, inferInstance⟩

end TopologyByExample.PolishSpaces
