/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneStagesTests
public import TopologyByExample.Theorems.StarExtentClosures
public import TopologyByExample.Theorems.MengerClosed
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Spaces.FixedPointPseudocircle

/-!
# Covering tests by closed specialisations

A countable set meeting every singleton closure without a closed point
suffices for two applications. Countable extent gives the point star
property. A weak base at infinity and Lindelöfness give a countable
cover by relatively compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OnePointTests

open RadialMore CoverGames StarCover

variable {X : Type*} [TopologicalSpace X]

/-- Closed specialisations suffice for the Menger D-space theorem. -/
theorem dSpace_menger_tHalf (h : THalfSpace X)
    (hm : Wins .point .fin .sequence X) : VanDouwenDSpace X := by
  apply VanDouwenDSpace.of_menger_closedPoints _ hm
  intro x
  obtain ⟨y, hy, hc⟩ := h.closedPoint x
  exact ⟨y, hc, specializes_iff_mem_closure.mpr hy⟩

/-- The same argument works for a σ-locally finite network. -/
theorem dSpace_network_tHalf (h : THalfSpace X) [SigmaLocallyFiniteNetwork X] :
    VanDouwenDSpace X := by
  apply VanDouwenDSpace.of_network_closedPoints
  intro x
  obtain ⟨y, hy, hc⟩ := h.closedPoint x
  exact ⟨y, hc, specializes_iff_mem_closure.mpr hy⟩

/-- A singleton closure missing a dispersion set is connected and
totally disconnected, hence a singleton. -/
private theorem dispersion_test {D : Set X} (hd : IsTotallyDisconnected Dᶜ) (x : X) :
    ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X) ∨ p ∈ D := by
  by_cases h : (D ∩ closure ({x} : Set X)).Nonempty
  · obtain ⟨p, hp, hx⟩ := h
    exact ⟨p, hx, Or.inr hp⟩
  have hs : closure ({x} : Set X) ⊆ Dᶜ := fun p hp hD ↦ h ⟨p, hD, hp⟩
  have hx := subset_closure (mem_singleton x)
  exact ⟨x, hx, Or.inl (isClosed_of_closure_subset fun _ hy ↦
    hd _ hs isPreconnected_singleton.closure hy hx)⟩

/-- A countable dispersion set accounts for all exceptions to the
closed point test. -/
theorem strong_star_dispersion [HasCountableDispersionSet X]
    (h : ∀ S : Set X, ¬S.Countable → ∃ x, AccPt x (𝓟 S)) : StronglyStarLindelof X := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  exact StronglyStarLindelof.of_closedPoints hc (dispersion_test hd) h

/-- The fixed-point property gives closed specialisations directly. -/
theorem strong_star_fixed [FixedPointProperty X]
    (h : ∀ S : Set X, ¬S.Countable → ∃ x, AccPt x (𝓟 S)) : StronglyStarLindelof X := by
  refine StronglyStarLindelof.of_closedPoints countable_empty (fun x ↦ ?_) h
  obtain ⟨p, hp, hc⟩ := FixedPointProperty.closed_specialization x
  exact ⟨p, specializes_iff_mem_closure.mp hp, Or.inl hc⟩

variable [Weak (OnePoint X)] [LindelofSpace X]

/-- Add points of a countable dispersion set to the relative stages. -/
theorem sigma_dispersion [HasCountableDispersionSet X] : SigmaRelative X := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  apply sigma_of_exceptions hc
  intro x
  obtain ⟨p, hp, he⟩ := dispersion_test hd x
  exact ⟨p, hp, he.imp_left fun h ↦ by rw [h.closure_eq]; exact isCompact_singleton⟩

/-- The fixed-point property needs no exceptions. -/
theorem sigma_fixed [FixedPointProperty X] : SigmaRelative X := by
  apply sigma_of_closed_points
  intro x
  obtain ⟨p, hp, hc⟩ := FixedPointProperty.closed_specialization x
  exact ⟨p, specializes_iff_mem_closure.mp hp, hc⟩

end TopologyByExample.OnePointTests
