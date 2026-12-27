/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionMetric
public import TopologyByExample.Spaces.DeletionGames
import TopologyByExample.Theorems.ChoquetCharacterization
import TopologyByExample.Theorems.LocalHausdorffBumps
import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Noncompact spaces with countable deletions

Regular Lindelöf Hausdorff noncompact originals obstruct pseudocompactness.
Complete metrizability without compact neighbourhoods obstructs Menger
selection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

open CoverGames

variable {X : Type} [TopologicalSpace X]

/-- A noncompact regular Lindelöf Hausdorff original obstructs pseudocompactness. -/
theorem not_pseudocompact [T2Space X] [RegularSpace X] [HereditarilyLindelofSpace X]
    (hn : ¬CompactSpace X) : ¬PseudocompactSpace (CountableDeletion X) := by
  rintro ⟨h⟩
  have hp : PseudocompactSpace X :=
    ⟨fun f ↦ h ⟨f ∘ out, f.continuous.comp continuousOut⟩⟩
  have := LocallyHausdorffSpace.of_t2 (X := X)
  exact hn LocallyHausdorffSpace.compact_of_pseudocompact

/-- Complete metrizability and the Menger property would force a compact neighbourhood. -/
theorem not_menger [Nonempty X] [IsCompletelyMetrizableSpace X] [NowhereLocallyCompactSpace X] :
    ¬Wins .point .fin .sequence (CountableDeletion X) := by
  intro h
  have := CechCompleteSpace.of_completelyMetrizable (X := X)
  have := StronglyChoquetSpace.cech (X := X)
  have := menger_lindelof (point_original h)
  let := completelyMetrizableMetric X
  obtain ⟨x, _, U, hu, hx, hk⟩ := StronglyChoquetSpace.cScattered_of_menger (point_original h)
    univ isClosed_univ univ_nonempty
  rw [univ_inter] at hk
  exact nowhereLocallyCompactSpace_iff_no_compact_nhds.mp inferInstance x
    ⟨closure U, mem_of_superset (hu.mem_nhds hx) _root_.subset_closure, hk⟩

/-- The original Baire space is not compact. -/
theorem baire_noncompact : ¬CompactSpace (ℕ → ℕ) :=
  fun _ ↦ TopologyByExample.BaireSpace.not_sigmaCompactSpace inferInstance

/-- No basic neighbourhood in Baire space is contained in a compact set. -/
theorem baire_nowhere : NowhereLocallyCompactSpace (ℕ → ℕ) :=
  PolishSpaces.piNat_nowhereLocallyCompact
    (fun _ ↦ Infinite.not_finite (finite_of_compact_of_discrete (X := ℕ)))

end TopologyByExample.CountableDeletion
