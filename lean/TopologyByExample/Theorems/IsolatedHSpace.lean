/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DistinguishedPoints
public import TopologyByExample.Theorems.IsolatedInjectivePaths
public import TopologyByExample.Theorems.TinyBundle013
import Mathlib.Tactic.TypeStar

/-!
# H-space structures from isolated points

A clopen singleton provides a strict two-sided unit. The singleton of an
isolated point is closed under the R₀ axiom, local injective path connectedness
or openness of all homeomorphism orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A clopen singleton supplies a strict unit by taking the constant sequence
of clopen sets in the multiplication construction. -/
theorem admitsHSpace_of_clopen_singleton {e : X} (he : IsClopen ({e} : Set X)) :
    AdmitsHSpaceStructure X :=
  admitsHSpace_of_clopen_sequence e (fun _ ↦ {e}) (fun _ ↦ he)
    (fun _ ↦ rfl) (fun _ h ↦ ⟨0, h⟩)

variable [HasIsolatedPoint X]

/-- In an R₀ space every isolated point is closed and can serve as a unit. -/
theorem admitsHSpace_of_r0_isolated [R0Space X] : AdmitsHSpaceStructure X := by
  obtain ⟨e, he⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  refine admitsHSpace_of_clopen_singleton ⟨isClosed_of_closure_subset ?_, he⟩
  exact fun _ hx ↦ (specializes_iff_mem_closure.mpr hx).symm.mem_open he rfl

/-- Local injective path connectedness makes isolated singletons clopen. -/
theorem admitsHSpace_of_locallyInjectivelyPathConnected_isolated
    [LocallyInjectivelyPathConnectedSpace X] : AdmitsHSpaceStructure X := by
  obtain ⟨e, he⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  exact admitsHSpace_of_clopen_singleton
    ⟨isClosed_singleton_of_locallyInjectivelyPathConnected he, he⟩

/-- In a space with open homeomorphism orbits, an isolated point can serve as a unit. -/
theorem admitsHSpace_of_openOrbits_isolated [OpenOrbitsSpace X] : AdmitsHSpaceStructure X := by
  obtain ⟨e, he⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  exact admitsHSpace_of_clopen_singleton ⟨OpenOrbitsSpace.isClosed_of_isOpen_singleton he, he⟩

end TopologyByExample
