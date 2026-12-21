/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay.Dimension
public import TopologyByExample.Spaces.DoubleRay.Group
public import TopologyByExample.Spaces.DoubleRay.Local
public import TopologyByExample.Spaces.DoubleRay.Separation
public import TopologyByExample.Spaces.DoubleRay.Sober
public import TopologyByExample.Spaces.DoubleRay.Coherent
public import TopologyByExample.Spaces.DoubleRay.Covers
public import TopologyByExample.Spaces.LongRay
import TopologyByExample.Spaces.LongSpaceCardinalities
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.OrderedBound
import TopologyByExample.Theorems.HomeomorphismGroupOperators

/-!
# Two open copies over the long ray

The long ray is an ordered space with covering dimension at most one.
Its compact intervals and connected neighbourhoods give continuity of
the group operations on its homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Topology

namespace TopologyByExample.DoubleRay.Long

/-- The two open copies and the poles preserve the size bound. -/
theorem size : #(Space LongRay) ≤ 𝔠 :=
  DoubleRay.size (show #LongRay = 𝔠 from LongSpaceCardinalities.longRay).le

private theorem ordered : GeneralizedOrderedSpace LongRay :=
  generalizedOrdered_of_orderable ⟨inferInstance, inferInstance⟩

/-- Extend the zero-dimensional decomposition of the long ray to the three copies. -/
theorem countableDimensional : CountableDimensionalSpace (Space LongRay) := by
  have := ordered
  exact DoubleRay.countableDimensional GeneralizedOrderedSpace.countableDimensional

/-- The dimension bound increases by at most one from the ordered base. -/
theorem finiteDimensional : FiniteDimensionalSpace (Space LongRay) := by
  have := ordered
  exact DoubleRay.finiteDimensional ⟨1, (GeneralizedOrderedSpace.dimAtMostOne (X := LongRay)).out⟩

private theorem ray_connected : LocallyConnectedSpace LongRay :=
  locallyConnectedSpace_of_orderTopology

/-- The compact-open group law on the long ray lifts to the new space. -/
theorem compactOpen : CompactOpenHomeoGroup (Space LongRay) := by
  have := ray_connected
  have : CompactOpenHomeoGroup LongRay :=
    HomeoGroups.locallyCompact_locallyConnected_t2_compactOpenHomeoGroup
  exact DoubleRay.compactOpen

/-- Every point has a countable neighbourhood base. -/
theorem firstCountable : FirstCountableTopology (Space LongRay) := DoubleRay.firstCountable

/-- Compact neighbourhoods can be chosen inside any prescribed neighbourhood. -/
theorem locallyCompact : LocallyCompactSpace (Space LongRay) := DoubleRay.locallyCompact

/-- Connected neighbourhoods form a base. -/
theorem locallyConnected : LocallyConnectedSpace (Space LongRay) := by
  have := ray_connected
  exact DoubleRay.locallyConnected

/-- Intersections of compact saturated sets are compact. -/
theorem coherent : CoherentSpace (Space LongRay) := DoubleRay.coherent

/-- Irreducible closed sets have generic points. -/
theorem quasiSober : QuasiSober (Space LongRay) := DoubleRay.quasiSober

/-- The long ray and the two caps are countably compact. -/
theorem countablyCompact : CountablyCompactSpace (Space LongRay) := DoubleRay.countablyCompact

/-- Regular open sets form a base. -/
theorem semiregular : SemiregularSpace (Space LongRay) := DoubleRay.semiregular _

/-- Every real-valued continuous function is constant. -/
theorem strong : StronglyConnectedSpace (Space LongRay) := DoubleRay.strong _

/-- No point is isolated. -/
theorem noIsolated : ¬HasIsolatedPoint (Space LongRay) := DoubleRay.noIsolated _

/-- Pairwise disjoint bands separate every closed discrete set. -/
theorem collectionwiseHausdorff : CollectionwiseHausdorffSpace (Space LongRay) :=
  DoubleRay.collectionwiseHausdorff _

/-- The two caps have dense union. -/
theorem weaklyLindelof : WeaklyLindelofSpace (Space LongRay) := DoubleRay.weaklyLindelof

/-- Both wings are open Baire subspaces. -/
theorem baire : BaireSpace (Space LongRay) := by
  have : BaireSpace LongRay := baireSpace_of_regularSpace_of_weaklyLocallyCompactSpace
  exact DoubleRay.baire

/-- The base is closed, countably compact and noncompact. -/
theorem not_metaLindelof : ¬MetaLindelofSpace (Space LongRay) := DoubleRay.not_metaLindelof

end TopologyByExample.DoubleRay.Long
