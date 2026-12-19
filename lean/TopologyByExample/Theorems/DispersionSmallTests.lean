/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PseudonormalPaths
import all TopologyByExample.Theorems.MinimalSeparation
import Mathlib.Topology.Separation.Connected

/-!
# Countable closed sets in point closures

Outside a countable dispersion set every singleton has countable closure. Each point
therefore specialises to a point with countable closure, giving a closed set usable
for pseudonormal separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DispersionSmallTests

variable {X : Type*} [TopologicalSpace X] [HasCountableDispersionSet X]

/-- Every point specialises to a point with countable closure. -/
theorem small (x : X) :
    ∃ y ∈ closure ({x} : Set X), (closure ({y} : Set X)).Countable := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  by_cases h : closure ({x} : Set X) ⊆ D
  · exact ⟨x, subset_closure rfl, hc.mono h⟩
  obtain ⟨y, hy, hn⟩ := not_subset.mp h
  have : TotallyDisconnectedSpace (Dᶜ : Set X) := totallyDisconnectedSpace_subtype_iff.mpr hd
  refine ⟨y, hy, (hc.insert y).mono fun z hz ↦ ?_⟩
  by_cases hzD : z ∈ D
  · exact mem_insert_of_mem _ hzD
  have hs : (⟨y, hn⟩ : (Dᶜ : Set X)) ⤳ ⟨z, hzD⟩ :=
    (subtype_specializes_iff _ _).mpr (specializes_iff_mem_closure.mpr hz)
  exact Or.inl (congrArg Subtype.val hs.eq.symm)

/-- The smaller singleton closure is a nonempty countable closed subset of the first. -/
theorem tests : MinimalSeparation.SmallTests X := by
  intro x
  obtain ⟨y, hy, hc⟩ := small x
  exact ⟨_, ⟨y, subset_closure rfl⟩, hc, isClosed_closure,
    closure_minimal (singleton_subset_iff.mpr hy) isClosed_closure⟩

variable [PseudonormalSpace X]

/-- Pseudonormal Lindelöf spaces with a countable dispersion set are normal. -/
theorem normal [LindelofSpace X] : NormalSpace X :=
  MinimalSeparation.normal_lindelof tests

/-- Closedness of the relation of intersecting point closures allows splicing of paths. -/
theorem paths [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace X :=
  MinimalSeparation.paths tests

end TopologyByExample.DispersionSmallTests
