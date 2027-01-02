/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.Spaces.RigidSplit.Punctured
import TopologyByExample.Theorems.HomeomorphismPieces.CompactOpenSets

/-!
# A strongly 2-homogeneous space whose homeomorphism group is a topological group

Let `X` be a locally compact zero-dimensional Hausdorff space such that no homeomorphism of `X` maps
a compact open set onto a proper subset of itself. Then inversion is continuous in the compact-open
topology on the homeomorphism group. Indeed, if a homeomorphism `g` maps a compact open set `D` into
its image under a homeomorphism `f`, then `g` and `f` map `D` onto the same set.

We take the group of sequences of integers modulo two with the points of a rigid subgroup doubled
and remove one point. This space has the property by the results on the measure of images under
continuous injections. It is not compact, not connected and not discrete, and every pair
of different points can be moved to every other such pair by a homeomorphism.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.RigidHomeo

open FrontierMined _root_.TopologyByExample.RigidSplit

/-- The homeomorphism group is a topological group if no compact open set is mapped onto a proper
subset of itself. -/
public theorem compactOpenHomeoGroup {X : Type*} [TopologicalSpace X] [LocallyCompactSpace X]
    [ZeroDimensionalSpace X]
    (hX : ∀ C : Set X, IsCompact C → IsOpen C → ∀ h : X ≃ₜ X, h '' C ⊆ C → h '' C = C) :
    CompactOpenHomeoGroup X := TopologyByExample.compactOpenHomeoGroup hX

/-- There is a space that is not compact, not connected and not discrete, is strongly
2-homogeneous and has a topological homeomorphism group in the compact-open topology. -/
public theorem op5110 :
    HomeomorphismGroupsRowMUA5x097CompactOpenHomeoGroupAndStrongly2HomogeneouH895F9F :=
  ⟨Punctured, inferInstance, Punctured.not_compactSpace, Punctured.compactOpen,
    Punctured.not_preconnectedSpace, Punctured.not_discreteTopology,
    Punctured.stronglyTwoHomogeneous, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.RigidHomeo
