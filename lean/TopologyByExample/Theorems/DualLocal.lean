/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DualLabels
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.FiniteNeighbourhoods
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.TinyBundle012
import Mathlib.Tactic.TypeStar

/-!
# Local finiteness of the dual label space

The restrictions of any finite labelling give a finite open neighbourhood.
Its image under the covering projection is still finite and open.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DualLabels

variable {G : Type*} [Group G]

/-- Each orbit lies in a T₀ open chart. -/
theorem t0 : T0Space (Space G) := by
  apply T0Space.of_open_cover
  intro x
  obtain ⟨a, rfl⟩ := quotient_covering.surjective x
  obtain ⟨e, ha, he⟩ := quotient_covering.isCoveringMap.isLocalHomeomorph a
  exact ⟨e.target, he.symm ▸ e.map_source ha, e.open_target, e.toHomeomorphSourceTarget.t0Space⟩

/-- The orbits of restrictions of a representative form a finite open neighbourhood. -/
theorem locallyFinite : LocallyFiniteSpace (Space G) := by
  constructor
  intro x
  obtain ⟨a, rfl⟩ := quotient_covering.surjective x
  have ho := quotient_covering.isCoveringMap.isOpenMap _ (open_principal a)
  exact ⟨project '' principal a, ho.mem_nhds (mem_image_of_mem _ (mem_principal a)),
    (finite_principal a).image project⟩

/-- Every point has a least open neighbourhood. -/
theorem alexandrov : AlexandrovDiscrete (Space G) := by
  have : LocallyFiniteSpace (Space G) := locallyFinite
  exact LocallyFiniteSpace.alexandrov

/-- A finite subcover by finite neighbourhoods makes each compact set finite. -/
theorem anticompact : AnticompactSpace (Space G) := by
  have : LocallyFiniteSpace (Space G) := locallyFinite
  exact LocallyFiniteSpace.anticompact

/-- Intersections of compact saturated subsets are finite, hence compact. -/
theorem coherent : CoherentSpace (Space G) := by
  have : AnticompactSpace (Space G) := anticompact
  exact coherentSpace_of_anticompactSpace

/-- Stratify by the finite sizes of the least neighbourhoods. -/
theorem countableDimensional : CountableDimensionalSpace (Space G) := by
  have : LocallyFiniteSpace (Space G) := locallyFinite
  exact LocallyFiniteSpace.countableDimensional

/-- The finite least neighbourhoods give continuous compact-open group operations. -/
theorem compactOpen : CompactOpenHomeoGroup (Space G) := by
  have : LocallyFiniteSpace (Space G) := locallyFinite
  exact LocallyFiniteSpace.compactOpen

end TopologyByExample.DualLabels
