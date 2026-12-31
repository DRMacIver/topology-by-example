/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Networks

/-!
# Networks in C-spaces

Taking the interior of the saturation of each member turns a network in a
C-space into an open base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CSpace

open Cardinals

variable {X : Type*} [TopologicalSpace X] [h : CSpace X]

/-- The interiors of the saturations of the members of a network form a base. -/
theorem isTopologicalBasis_of_network {N : Set (Set X)} (hn : IsNetwork N) :
    IsTopologicalBasis ((fun B ↦ interior (saturation B)) '' N) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨B, _, rfl⟩
    exact isOpen_interior
  intro x U hx ho
  obtain ⟨y, hy, hxy⟩ := h.exists_mem_interior_saturation U ho x hx
  obtain ⟨B, hb, hyb, hbu⟩ := hn y U ho hy
  have hs : saturation ({y} : Set X) ⊆ saturation B :=
    fun _ hz V hv ↦ mem_sInter.mp hz V ⟨hv.1, singleton_subset_iff.mpr (hv.2 hyb)⟩
  exact ⟨_, mem_image_of_mem _ hb, interior_mono hs hxy,
    fun _ hz ↦ mem_sInter.mp (interior_subset hz) U ⟨ho, hbu⟩⟩

/-- Every C-space with a countable network is second countable. -/
theorem secondCountable_of_countableNetwork [hn : CountableNetwork X] :
    SecondCountableTopology X := by
  obtain ⟨N, hc, hN⟩ := hn.out
  exact (isTopologicalBasis_of_network hN).secondCountableTopology (hc.image _)

end TopologyByExample.CSpace
