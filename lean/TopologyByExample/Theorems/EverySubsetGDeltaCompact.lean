/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EverySubsetGDelta
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.Disconnectedness
import Mathlib.Tactic.TypeStar

/-!
# Scatteredness in Q-spaces

A nonempty closed subspace with the Baire property and countable π-character
has an isolated point. Apply this criterion to the closure of a candidate
dense-in-itself set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.EverySubsetGDelta
variable {X : Type*} [TopologicalSpace X]

/-- Heredity of the Q-space property. -/
theorem subtype (h : EverySubsetGDelta X) (S : Set X) : EverySubsetGDelta S :=
  of_injective continuous_subtypeVal Subtype.val_injective h

/-- Closed Baire subspaces of countable π-character detect scatteredness. -/
theorem scattered (h : EverySubsetGDelta X)
    (ht : ∀ S : Set X, IsClosed S → BaireSpace S ∧ CountablePiCharacter S) :
    ScatteredSpace X := by
  constructor
  intro S hs
  by_contra hn
  have : Nonempty (closure S) := (ne_empty_iff_nonempty.mp hn).closure.to_subtype
  obtain ⟨_, _⟩ := ht (closure S) isClosed_closure
  obtain ⟨x, hx⟩ := ((h.subtype (closure S)).isolated
    VolterraSpace.of_baire.weakly).exists_isOpen_singleton
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp hx
  have hxu : x.val ∈ U := show x ∈ Subtype.val ⁻¹' U from he.symm ▸ mem_singleton x
  obtain ⟨y, ⟨hyu, hy⟩, hne⟩ := preperfect_iff_nhds.mp hs.perfect_closure.preperfect
    x.val x.property U (hu.mem_nhds hxu)
  have hm : (⟨y, hy⟩ : closure S) ∈ Subtype.val ⁻¹' U := hyu
  rw [he] at hm
  exact hne (congrArg Subtype.val (mem_singleton_iff.mp hm))

/-- Locally compact Hausdorff Q-spaces are scattered. -/
theorem scattered_of_weakly_locally_compact [WeaklyLocallyCompactSpace X] [T2Space X]
    (h : EverySubsetGDelta X) : ScatteredSpace X := by
  apply h.scattered
  intro S hs
  have := hs.weaklyLocallyCompactSpace
  have := firstCountable_of_weaklyLocallyCompact_of_gdeltaPoints
    (X := S) fun x ↦ h.subtype S {x}
  exact ⟨baireSpace_of_regularSpace_of_weaklyLocallyCompactSpace, CountablePiCharacter.of_first⟩

/-- Countably compact regular Q-spaces are scattered. -/
theorem scattered_of_countably_compact [CountablyCompactSpace X] [RegularSpace X]
    (h : EverySubsetGDelta X) : ScatteredSpace X := by
  apply h.scattered
  intro S hs
  have := isCountablyCompact_iff_countablyCompactSpace.mp hs.isCountablyCompact
  have := firstCountable_of_countablyCompact_of_gdeltaPoints
    (X := S) fun x ↦ h.subtype S {x}
  exact ⟨baireSpace_of_countablyCompactSpace_of_regularSpace, CountablePiCharacter.of_first⟩

end TopologyByExample.EverySubsetGDelta
