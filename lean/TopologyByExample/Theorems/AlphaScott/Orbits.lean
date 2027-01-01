/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Open homeomorphism orbits in a B-space

Each open orbit contains a point with a least neighbourhood, hence
every point in it has a least neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A B-space with open homeomorphism orbits is Alexandrov. -/
theorem alexandrovDiscrete_of_bSpace_of_openOrbits [BSpace X] [OpenOrbitsSpace X] :
    AlexandrovDiscrete X := by
  refine ⟨fun S hS ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_⟩
  obtain ⟨y, ⟨e, he⟩, hy, -⟩ := BSpace.exists_open_saturation _
    (OpenOrbitsSpace.out x) x ⟨Homeomorph.refl X, rfl⟩
  have ho : IsOpen (saturation {x}) := by
    have hi := e.symm.isOpenMap _ hy
    rw [Homeomorph.image_saturation, image_singleton, ← he, e.symm_apply_apply] at hi
    exact hi
  refine ⟨saturation {x}, fun z hz U hu ↦ ?_, ho, mem_saturation_singleton _⟩
  rw [saturation_singleton_eq] at hz
  exact specLE_iff_forall_isOpen.mp hz U (hS U hu) (hx U hu)

end TopologyByExample
