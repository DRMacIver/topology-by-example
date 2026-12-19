/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteDenseCovers
public import TopologyByExample.Theorems.OpenOrbitCompactGames
public import TopologyByExample.Theorems.StrategicCompactBounds
import all TopologyByExample.Theorems.CompactGameSelections
import all TopologyByExample.Theorems.FiniteDenseCovers
import all TopologyByExample.Theorems.OpenOrbitCompactGames
import all TopologyByExample.Theorems.StarFiniteGame
import Mathlib.Tactic.TypeStar

/-!
# Compact neighbourhoods from local π-bases and a k-Menger strategy

A sequence escaping every compact set cannot cluster in a pseudoradial or
compactly coherent space. Apply this to one countable local π-base and
then to the bases given by second category or countable π-character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.CoverGames.StrategicBounds

open SatE Sapirovskii

variable {X : Type*} [TopologicalSpace X]

/-- A single countable local π-base suffices to obtain a compact set
with nonempty interior. -/
theorem not_nowhere_of_piBase (ht : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X)
    (hp : ∃ p : X, ∃ B : Set (Set X), Sapirovskii.IsLocalPiBase p B ∧ B.Countable)
    (h : Wins .compact .fin .history X) : ¬ NowhereLocallyCompactSpace X := by
  intro hn
  have hb : CompactBounds X := ht.elim (fun _ ↦ of_kOne h) (fun _ ↦ of_pseudoradial h)
  obtain ⟨f, p, hc, he⟩ := cluster_escaping_at hp h hb hn
  obtain ⟨m, hm⟩ :=
    eventually_atTop.mp (he _ (IsCompact.saturation (isCompact_singleton (x := p))))
  let D := ⋃ i, closure ({f (i + m)} : Set X)
  have hd : IsClosed D := by
    refine closed_union_of_finite_trace ht _ (fun _ ↦ isClosed_closure) fun K hk ↦ ?_
    obtain ⟨b, hb'⟩ := eventually_atTop.mp (he _ (IsCompact.saturation hk))
    exact eventually_atTop.mpr ⟨b, fun i hi x hx hxi ↦
      hb' _ (hi.trans (Nat.le_add_right i m)) (mem_saturation_iff.mpr ⟨x, hx, hxi⟩)⟩
  have hp' : p ∉ D := by
    intro hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact hm _ (Nat.le_add_left m i) (mem_saturation_iff.mpr ⟨_, rfl, hi⟩)
  obtain ⟨i, hi, hge⟩ := ((mapClusterPt_iff_frequently.mp hc _
    (hd.isOpen_compl.mem_nhds hp')).and_eventually (eventually_ge_atTop m)).exists
  exact hi (mem_iUnion.mpr ⟨i - m, by rw [Nat.sub_add_cancel hge]; exact subset_closure rfl⟩)

section PiCharacter

variable [CountablePiCharacter X]

/-- A strategically k-Menger k₁-space with countable π-character has a
compact neighbourhood somewhere if it is nonempty. -/
theorem not_nowhere_of_kOne [CompactlyCoherentSpace X] (hne : ¬ IsEmpty X)
    (h : Wins .compact .fin .history X) : ¬ NowhereLocallyCompactSpace X :=
  not_nowhere_of_piBase (.inl inferInstance)
    ⟨(not_isEmpty_iff.mp hne).some, CountablePiCharacter.out _⟩ h

/-- The countable π-character test in a nonempty pseudoradial space. -/
theorem not_nowhere_of_pseudoradial [RadialMore.Pseudo X] (hne : ¬ IsEmpty X)
    (h : Wins .compact .fin .history X) : ¬ NowhereLocallyCompactSpace X :=
  not_nowhere_of_piBase (.inr inferInstance)
    ⟨(not_isEmpty_iff.mp hne).some, CountablePiCharacter.out _⟩ h

variable [OpenOrbitsSpace X]

/-- Open orbits supply the compact neighbourhood at each point in the k₁ case. -/
theorem weaklyLocallyCompact_pi_kOne [CompactlyCoherentSpace X]
    (h : Wins .compact .fin .history X) : WeaklyLocallyCompactSpace X :=
  weaklyLocallyCompact_pi (.inl inferInstance) h (of_kOne h)

/-- Open orbits supply the compact neighbourhood at each point in the pseudoradial case. -/
theorem weaklyLocallyCompact_pi_pseudoradial [RadialMore.Pseudo X]
    (h : Wins .compact .fin .history X) : WeaklyLocallyCompactSpace X :=
  weaklyLocallyCompact_pi (.inr inferInstance) h (of_pseudoradial h)

end PiCharacter

variable [SemiregularSpace X]

/-- Compact neighbourhoods somewhere in a second category k₁-space of size ℵ₁. -/
theorem not_nowhere_of_secondCategory_alephOne_kOne [CompactlyCoherentSpace X]
    (hc : ¬ IsMeagre (univ : Set X)) (hs : Cardinal.mk X = Cardinal.aleph 1)
    (h : Wins .compact .fin .history X) : ¬ NowhereLocallyCompactSpace X :=
  not_nowhere_of_piBase (.inl inferInstance) (piBase_of_secondCategory hc (.inr hs) h) h

/-- Compact neighbourhoods somewhere in a second category pseudoradial space of size ℵ₁. -/
theorem not_nowhere_of_secondCategory_alephOne_pseudoradial [RadialMore.Pseudo X]
    (hc : ¬ IsMeagre (univ : Set X)) (hs : Cardinal.mk X = Cardinal.aleph 1)
    (h : Wins .compact .fin .history X) : ¬ NowhereLocallyCompactSpace X :=
  not_nowhere_of_piBase (.inr inferInstance) (piBase_of_secondCategory hc (.inr hs) h) h

variable [HereditarilyLindelofSpace X]

/-- Compact neighbourhoods somewhere in a second category hereditarily Lindelöf k₁-space. -/
theorem not_nowhere_of_secondCategory_kOne [CompactlyCoherentSpace X]
    (hc : ¬ IsMeagre (univ : Set X)) (h : Wins .compact .fin .history X) :
    ¬ NowhereLocallyCompactSpace X :=
  not_nowhere_of_piBase (.inl inferInstance) (piBase_of_secondCategory hc (.inl ‹_›) h) h

/-- The hereditarily Lindelöf test in a second category pseudoradial space. -/
theorem not_nowhere_of_secondCategory_pseudoradial [RadialMore.Pseudo X]
    (hc : ¬ IsMeagre (univ : Set X)) (h : Wins .compact .fin .history X) :
    ¬ NowhereLocallyCompactSpace X :=
  not_nowhere_of_piBase (.inr inferInstance) (piBase_of_secondCategory hc (.inl ‹_›) h) h

end TopologyByExample.CoverGames.StrategicBounds
