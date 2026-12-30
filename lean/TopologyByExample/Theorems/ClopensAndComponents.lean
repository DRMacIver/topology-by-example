/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenAlgebras
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.LocalHomotopy

/-!
# Clopen sets and isolated points

Extremal disconnectedness identifies the algebra of regular open sets
with the clopen algebra. In an R₀ space isolated points give clopen
singletons, so a connected set meeting one is a singleton itself.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In an extremally disconnected space regular open sets are exactly clopen sets. -/
theorem regularOpen_eq_clopen [ExtremallyDisconnected X] :
    {U : Set X | IsRegularOpen U} = {U : Set X | IsClopen U} := by
  ext U
  refine ⟨fun h ↦ IsRegularOpen.isClopen h, fun h ↦ ?_⟩
  change IsClopen U at h
  exact isRegularOpen_iff.mpr (by rw [h.isClosed.closure_eq, h.isOpen.interior_eq])

/-- Countability of the clopen algebra bounds the regular open algebra as well
in an extremally disconnected space. -/
theorem countable_regularOpen_of_extremallyDisconnected [ExtremallyDisconnected X]
    (hc : CountablyManyClopenSets X) : CountablyManyRegularOpenSets X := by
  unfold CountablyManyRegularOpenSets
  rw [regularOpen_eq_clopen]
  exact hc

/-- A connected neighbourhood meeting the isolated points of an R₀ space
is itself a singleton. -/
theorem discrete_of_openComponents_denseIsolated [R0Space X]
    (hc : LocalHomotopy.OpenComponents X) (hd : DenseIsolatedPoints X) : DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  have hu := LocalHomotopy.components_iff.mp hc x
  obtain ⟨y, hy, ho⟩ := mem_closure_iff.mp (hd x) _ hu mem_connectedComponent
  change IsOpen ({y} : Set X) at ho
  have hcl : IsClopen ({y} : Set X) := by
    refine ⟨closure_subset_iff_isClosed.mp ?_, ho⟩
    intro z hz
    rw [← specializes_iff_mem_closure, specializes_comm] at hz
    exact hz.mem_open ho rfl
  have he : x = y := isPreconnected_connectedComponent.subset_isClopen hcl
    ⟨y, hy, rfl⟩ mem_connectedComponent
  exact he.symm ▸ ho

end TopologyByExample

end
