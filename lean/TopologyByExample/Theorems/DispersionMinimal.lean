/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionSmallTests
public import TopologyByExample.Theorems.MinimalCompact
public import TopologyByExample.Theorems.CollectionwisePaths
public import TopologyByExample.Theorems.MengerClosed
public import TopologyByExample.Theorems.MinimalSeparation

/-!
# Minimal closed sets in spaces of countable dispersion

Every point specialises to a point with countable closure. Countable
metacompactness makes that closure compact, allowing a further specialisation
to a minimal closed subspace. In a T₀ space it is a closed singleton.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.DispersionMinimal

variable {X : Type*} [TopologicalSpace X] [HasCountableDispersionSet X]
  [CountablyMetacompactSpace X]

/-- Every singleton closure contains a countable closed indistinguishability class. -/
theorem minimal : MinimalCompact.SmallClasses X := by
  intro x
  obtain ⟨a, ha, hc⟩ := DispersionSmallTests.small x
  obtain ⟨y, F, hy, hF, hsub, hi⟩ := MinimalSeparation.minimal a
    (hc.isLindelof.isCompact (isCountablyCompact_closure_singleton_of_countablyMetacompact a))
  have hs := closure_minimal (singleton_subset_iff.mpr hy) hF
  exact ⟨y, closure_minimal (singleton_subset_iff.mpr ha) isClosed_closure (hsub hy),
    hc.mono (hs.trans hsub), fun z hz ↦ hi z (hs hz)⟩

/-- A compact neighbourhood at a minimal class can be shrunk. -/
theorem weak [PseudonormalSpace X] [WeaklyLocallyCompactSpace X] :
    LocallyRelativelyCompactSpace X := MinimalCompact.weak minimal

/-- Core-compactness suffices for the same shrinking argument. -/
theorem core [PseudonormalSpace X] [CoreCompactSpace X] :
    LocallyRelativelyCompactSpace X := MinimalCompact.core minimal

variable [T0Space X]

/-- In the T₀ case minimal classes consist of closed points. -/
theorem closedPoint (x : X) : ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) := by
  obtain ⟨y, hy, _, hi⟩ := minimal x
  exact ⟨y, hy, isClosed_of_closure_subset fun z hz ↦ (hi z hz).eq⟩

/-- Limit point compactness suffices once every point specialises to a closed point. -/
theorem countablyCompact (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    CountablyCompactSpace X := by
  refine countablyCompact_of_limitPointCompact_closedPoints finite_empty (fun x ↦ ?_) hl
  obtain ⟨y, hy, hc⟩ := closedPoint x
  exact ⟨y, hy, Or.inl hc⟩

/-- Collectionwise Hausdorffness separates points without common specialisations. -/
theorem paths [CollectionwiseHausdorffSpace X] [PreconnectedSpace X]
    [LocallyInjectivelyPathConnectedSpace X] : InjectivelyPathConnectedSpace X :=
  CollectionwiseHausdorffSpace.paths_of_closedPoints closedPoint

/-- In a C-space these points form a closed discrete kernel for every assignment. -/
theorem vanDouwen [CSpace X] : VanDouwenDSpace X := by
  apply VanDouwenDSpace.of_cSpace_closedPoints
  intro x
  obtain ⟨y, hy, hc⟩ := closedPoint x
  exact ⟨y, hc, specializes_iff_mem_closure.mpr hy⟩

end TopologyByExample.DispersionMinimal
