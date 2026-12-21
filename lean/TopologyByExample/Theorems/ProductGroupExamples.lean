/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.StoneCech
public import TopologyByExample.Spaces.DescendingComb
public import TopologyByExample.Spaces.RigidTreeLayer
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.ProductGroupSplit
import TopologyByExample.Theorems.FiniteNeighbourhoods

/-!
# Compact-open groups of three cylinders

For closed extensions of the Stone–Čech compactification of the natural
numbers and the rigid tree layer, totally disconnected orbits force
coordinatewise actions. For the descending comb this follows instead
from the Alexandrov topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HomeoGroups.ProductAction

/-- The compact-open homeomorphism group of the cylinder on the closed
extension of βℕ is a topological group. -/
theorem stoneCechNaturals_interval :
    CompactOpenHomeoGroup (ClosedExtension (Ultrafilter ℕ) × unitInterval) := by
  have : CompactOpenHomeoGroup (Ultrafilter ℕ) := compact_t2_compactOpenHomeoGroup
  exact closedExtension_compactOpen_of_compact (.inl inferInstance)

/-- The compact-open homeomorphism group of the cylinder on the closed
extension of the rigid tree layer is a topological group. -/
theorem rigidTreeLayer_interval :
    CompactOpenHomeoGroup (ClosedExtension RigidTreeLayer.X × unitInterval) := by
  have : CompactOpenHomeoGroup RigidTreeLayer.X := rigid_compactOpenHomeoGroup
  exact closedExtension_compactOpen_of_compact (.inl inferInstance)

/-- The compact-open homeomorphism group of the cylinder on the closed
extension of the descending comb is a topological group. -/
theorem descendingComb_interval :
    CompactOpenHomeoGroup (ClosedExtension DescendingComb × unitInterval) := by
  have : CompactOpenHomeoGroup DescendingComb := LocallyFiniteSpace.compactOpen
  exact closedExtension_compactOpen_of_compact (.inr ⟨inferInstance, LocallyFiniteSpace.alexandrov⟩)

end TopologyByExample.HomeoGroups.ProductAction
