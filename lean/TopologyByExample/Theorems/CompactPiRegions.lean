/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalPiBases
public import TopologyByExample.Theorems.StrategicCompactRegions
import Mathlib.Tactic.TypeStar

/-!
# A countable local π-base in a somewhere dense compact set

A σ-compact space of second category has a somewhere dense compact
subset. Under semiregularity and countable tightness
this provides the point needed in the k-cover game argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

open Sapirovskii

variable {X : Type*} [TopologicalSpace X] [SemiregularSpace X] [CountablyTightSpace X]

/-- A somewhere dense compact set contains a point with a
countable local π-base in the ambient space. -/
theorem CountablePiCharacter.exists_of_somewhereDense {K : Set X} (hk : IsCompact K)
    (hne : (interior (closure K)).Nonempty) :
    ∃ x ∈ K, ∃ B : Set (Set X), IsLocalPiBase x B ∧ B.Countable := by
  have hw : WayBelowOpen K K := by
    refine ⟨Subset.rfl, fun U ho hc ↦ ?_⟩
    rw [sUnion_eq_biUnion] at hc
    obtain ⟨D, hd, hf, hs⟩ := hk.elim_finite_subcover_image (c := id) ho hc
    exact ⟨D, hd, hf, by simpa only [id_eq, sUnion_eq_biUnion] using hs⟩
  exact exists_of_wayBelow (V := fun _ ↦ K) (fun _ ↦ hne) hw (fun _ ↦ hw)

/-- Second category gives a countable local π-base somewhere in a
semiregular σ-compact space of countable tightness. -/
theorem CountablePiCharacter.exists_of_sigmaCompact [SigmaCompactSpace X]
    (hc : ¬ IsMeagre (univ : Set X)) :
    ∃ x : X, ∃ B : Set (Set X), IsLocalPiBase x B ∧ B.Countable := by
  by_contra hn
  apply hc
  rw [← iUnion_compactCovering]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  apply Set.not_nonempty_iff_eq_empty.mp
  intro h
  obtain ⟨x, -, hx⟩ := exists_of_somewhereDense (isCompact_compactCovering X n) h
  exact hn ⟨x, hx⟩

namespace CoverGames.StrategicBounds

/-- Countable tightness gives a compact neighbourhood somewhere in the
second-category compactly coherent case. -/
theorem not_nowhere_of_tight_kOne [CompactlyCoherentSpace X]
    (hc : ¬ IsMeagre (univ : Set X)) (h : Wins .compact .fin .history X) :
    ¬ NowhereLocallyCompactSpace X := by
  have := sigma_of_kOne h
  exact not_nowhere_of_piBase (.inl inferInstance)
    (CountablePiCharacter.exists_of_sigmaCompact hc) h

/-- In the pseudoradial case countable tightness also supplies σ-compactness. -/
theorem not_nowhere_of_tight_pseudoradial [RadialMore.Pseudo X]
    (hc : ¬ IsMeagre (univ : Set X)) (h : Wins .compact .fin .history X) :
    ¬ NowhereLocallyCompactSpace X := by
  have := sigma_of_tight_pseudoradial h
  exact not_nowhere_of_piBase (.inr inferInstance)
    (CountablePiCharacter.exists_of_sigmaCompact hc) h

end CoverGames.StrategicBounds

end TopologyByExample
