/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointAbsorb
public import TopologyByExample.Spaces.IdealPointActions
public import TopologyByExample.Theorems.IdealPointPairs
public import TopologyByExample.Theorems.IdealPointComposition
public import TopologyByExample.Spaces.IdealPointShape
public import TopologyByExample.Theorems.SparseCubeLocal
public import TopologyByExample.Theorems.SparseCubePaths

/-!
# Two-point actions and compact-open discontinuity on the pointwise groups

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.IdealPoint

namespace System

variable {D Y : Type} [TopologicalSpace Y] (I : System D)

open GroupProduct

/-- Two distinct constants give distinct functions. -/
theorem function_nontrivial [Nontrivial Y] : Nontrivial (I.Functions Y) := by
  obtain ⟨a, b, hn⟩ := exists_pair_ne Y
  exact ⟨⟨⟨fun _ ↦ a, continuous_const⟩, ⟨fun _ ↦ b, continuous_const⟩,
    fun h ↦ hn (congrArg (fun f : I.Functions Y ↦ f.val I.star) h)⟩⟩

variable [AddGroup Y] [IsTopologicalAddGroup Y] [T1Space Y] [Nontrivial Y]
    [Infinite D]

/-- Strong two-homogeneity for zero-dimensional target groups. -/
theorem two_zero [ZeroDimensionalSpace Y] :
    StronglyTwoHomogeneousSpace (I.Functions Y) := by
  have : ZeroDimensionalSpace (I.subgroup Y) := I.function_zero
  have : Nontrivial (I.subgroup Y) := I.function_nontrivial
  apply (Homeomorph.stronglyTwoHomogeneousSpace_iff (I.absorb Y)).mpr
  exact two (X := I.subgroup Y) by_clopen by_clopen

variable [FirstCountableTopology Y] [CompletelyRegularSpace Y]

/-- Strong two-homogeneity for path connected target groups. -/
theorem two_path [PathConnectedSpace Y] :
    StronglyTwoHomogeneousSpace (I.Functions Y) := by
  have : PathConnectedSpace (I.subgroup Y) := (I.functionModel Y).path_connected
  have : Nontrivial (I.subgroup Y) := I.function_nontrivial
  apply (Homeomorph.stronglyTwoHomogeneousSpace_iff (I.absorb Y)).mpr
  exact two (X := I.subgroup Y) (fun a b ↦ by_path (PathConnectedSpace.joined a b))
    (fun a b ↦ by_path (PathConnectedSpace.joined a b))

/-- Either clopen separation or a single nonconstant path suffices
to witness discontinuity of composition. -/
theorem function_discontinuous [Uncountable I.Domain]
    (h : ZeroDimensionalSpace Y ∨ ¬TotallyPathDisconnectedSpace Y) :
    ¬ CompactOpenHomeoGroup (I.Functions Y) := by
  have : NowhereLocallyCompactSpace (I.subgroup Y) := (I.functionModel Y).nowhere
  apply mt (Homeomorph.compactOpenHomeoGroup_iff (I.absorb Y)).mp
  rcases h with hz | hp
  · obtain ⟨b, hb⟩ := exists_ne (0 : Y)
    have : ZeroDimensionalSpace (I.subgroup Y) := I.function_zero
    exact discontinuous (X := I.subgroup Y) hb (by_clopen _ _)
  rw [totallyPathDisconnectedSpace_iff] at hp
  push Not at hp
  obtain ⟨a, b, hj, hn⟩ := hp
  have ht : Joined (a - b) 0 := by
    simpa using hj.map (f := fun y ↦ y - b) (continuous_id.sub continuous_const)
  exact discontinuous (X := I.subgroup Y) (sub_ne_zero.mpr hn) (by_path ht)

end System

end TopologyByExample.IdealPoint
