/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPointPathComponents
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.IsolatedUnit
public import TopologyByExample.Theorems.UltraHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.SpecializationContractions
import Mathlib.Tactic.TypeStar

/-!
# Open components with a common specialisation

Open path components with focal points refine every open cover. Conversely,
in any ultraparacompact space with open components, the components are
compact contractible neighbourhoods and each supplies a homotopy unit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A cover member containing the common specialisation contains the whole path component. -/
theorem CountableClosedPointSeparation.ultraparacompact (h : CountableClosedPointSeparation X)
    (hc : CompactPointClosures X) (hn : ¬ContainsCantorSet X)
    (ho : LocalHomotopy.OpenPathComponents X) : UltraparacompactSpace X := by
  constructor
  intro U hU hcov
  refine ⟨fun _ ↦ range (pathComponent (X := X)), fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact LocalHomotopy.paths_iff.mp ho x
  · exact eq_univ_of_forall fun x ↦ ⟨_, ⟨x, rfl⟩, mem_pathComponent_self x⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨p, -, hs⟩ := h.component hc hn x
    obtain ⟨u, hu, hp⟩ := Refinements.member hcov p
    exact ⟨u, hu, fun y hy ↦ (hs y hy).mem_open (hU u hu) hp⟩
  · rintro x _ ⟨⟨y, rfl⟩, hy⟩ _ ⟨⟨z, rfl⟩, hz⟩
    exact (pathComponent_congr hy).symm.trans (pathComponent_congr hz)

namespace UltraparacompactSpace

variable [UltraparacompactSpace X] (ho : LocalHomotopy.OpenComponents X)

private theorem centre (x : X) :
    ∃ p ∈ connectedComponent x, ∀ y ∈ connectedComponent x, y ⤳ p := by
  obtain ⟨p, hp⟩ := least x
  exact ⟨p, (hp x mem_connectedComponent).mem_closed isClosed_connectedComponent
    mem_connectedComponent, hp⟩

include ho

/-- A connected component is a closed compact neighbourhood of each of its points. -/
theorem relative_of_open : LocallyRelativelyCompactSpace X := by
  refine locallyRelativelyCompactSpace_iff_closed.mpr fun x ↦ ?_
  obtain ⟨p, -, hp⟩ := centre x
  refine ⟨connectedComponent x, (LocalHomotopy.components_iff.mp ho x).mem_nhds
    mem_connectedComponent, isClosed_connectedComponent, ?_⟩
  exact (isCompact_saturation_singleton p).of_isClosed_subset isClosed_connectedComponent
    fun y hy ↦ mem_saturation_iff.mpr ⟨p, rfl, (hp y hy).mem_closure⟩

/-- The components contract to their common specialisations. -/
theorem weak_of_open : LocalHomotopy.WeakLocalContractible X := by
  intro x
  obtain ⟨p, hp, hs⟩ := centre x
  refine ⟨connectedComponent x, (LocalHomotopy.components_iff.mp ho x).mem_nhds
    mem_connectedComponent, ?_⟩
  exact SpecializationContractions.contractible_of_extremum (⟨p, hp⟩ : connectedComponent x)
    (.inl fun y ↦ (subtype_specializes_iff _ _).mpr (hs _ y.property))

/-- Any nonempty clopen component supplies a homotopy unit. -/
theorem unit_of_open (hne : ¬IsEmpty X) : AdmitsHSpaceStructure X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  obtain ⟨p, hp, hs⟩ := centre x
  exact IsolatedUnit.of_clopen
    ⟨isClosed_connectedComponent, LocalHomotopy.components_iff.mp ho x⟩ hp hs

end UltraparacompactSpace

end TopologyByExample
