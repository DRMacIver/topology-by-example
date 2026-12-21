/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AronszajnWindowCone
public import TopologyByExample.Spaces.DoubleRay.Coherent
public import TopologyByExample.Spaces.DoubleRay.Covers
public import TopologyByExample.Spaces.DoubleRay.Dimension
public import TopologyByExample.Spaces.DoubleRay.Group
public import TopologyByExample.Spaces.DoubleRay.Homotopy
public import TopologyByExample.Spaces.DoubleRay.Local
public import TopologyByExample.Spaces.DoubleRay.Separation
public import TopologyByExample.Spaces.DoubleRay.Sober
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.HomeomorphismGroupOperators

/-!
# Two wings over the cone with windows

The Aronszajn window cone has an uncountable closed discrete set at the
top of the cone. This set remains closed and discrete in the space obtained
by adding two open copies of the cone and the poles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Topology

namespace TopologyByExample.DoubleRay.Windows

local notation "Cone" => (WindowCone.Space WindowCone.W)
local notation "Y" => (Space (Link.refl Cone))

attribute [local instance] WindowCone.Concrete.hausdorff WindowCone.Concrete.locallyCompact
  WindowCone.Concrete.locallyConnected WindowCone.Concrete.firstCountable
  WindowCone.Concrete.contractible WindowCone.Concrete.metacompact

private theorem cone_nontrivial : Nontrivial Cone := by
  apply not_subsingleton_iff_nontrivial.mp
  intro h
  exact WindowCone.Concrete.not_countableExtent fun s hs ↦ (hs (Set.to_countable s)).elim

attribute [local instance] cone_nontrivial

/-- The space contains the poles. -/
theorem nonempty : ¬IsEmpty Y := not_isEmpty_iff.mpr inferInstance

/-- The closed cone retains its uncountable closed discrete set. -/
theorem not_countableExtent : ¬ (∀ s : Set Y, ¬s.Countable → ∃ z, AccPt z (𝓟 s)) :=
  fun h ↦ WindowCone.Concrete.not_countableExtent (DoubleRay.extent_iff.mp h)

/-- The contraction of the cone acts simultaneously on all three copies. -/
theorem contractible : ContractibleSpace Y := DoubleRay.contractible _

/-- The three copies and four poles have cardinality at most the continuum. -/
theorem size : #Y ≤ 𝔠 :=
  DoubleRay.size WindowCone.Concrete.cardinal WindowCone.Concrete.cardinal

/-- Each of the three copies has a countable cover by zero-dimensional subspaces. -/
theorem countableDimensional : CountableDimensionalSpace Y :=
  DoubleRay.countableDimensional WindowCone.Concrete.countableDimensional
    WindowCone.Concrete.countableDimensional

/-- The dimension is at most one more than that of the cone. -/
theorem finiteDimensional : FiniteDimensionalSpace Y :=
  DoubleRay.finiteDimensional WindowCone.Concrete.finiteDimensional

/-- The homeomorphism group of the cone is a topological group in the
compact-open topology, and this property lifts to the extension. -/
theorem compactOpen : CompactOpenHomeoGroup Y := by
  have : CompactOpenHomeoGroup Cone :=
    HomeoGroups.locallyCompact_locallyConnected_t2_compactOpenHomeoGroup
  exact DoubleRay.compactOpen

/-- Countable neighbourhood bases on the cone lift to the three copies. -/
theorem firstCountable : FirstCountableTopology Y := DoubleRay.firstCountable

/-- Each point has a basis of compact neighbourhoods. -/
theorem locallyCompact : LocallyCompactSpace Y := DoubleRay.locallyCompact

/-- Connected open bands and the two caps supplement the connected wing neighbourhoods. -/
theorem locallyConnected : LocallyConnectedSpace Y := DoubleRay.locallyConnected

/-- Compact sets on the Hausdorff cone have compact intersections. -/
theorem coherent : CoherentSpace Y := by
  have : CoherentSpace Cone := ⟨fun _ _ h _ k _ ↦ h.inter k⟩
  exact DoubleRay.coherent

/-- Every irreducible closed set has a generic point. -/
theorem quasiSober : QuasiSober Y := DoubleRay.quasiSober

/-- The regular open neighbourhoods of the cone yield a regular open basis. -/
theorem semiregular : SemiregularSpace Y := DoubleRay.semiregular _

/-- The poles and the wings force continuous real functions to be constant. -/
theorem strong : StronglyConnectedSpace Y := DoubleRay.strong _

/-- Neither the connected nontrivial wings nor the remaining points admit
an isolated point. -/
theorem noIsolated : ¬HasIsolatedPoint Y := DoubleRay.noIsolated _

/-- Disjoint open expansions of closed discrete sets lift from the cone. -/
theorem collectionwiseHausdorff : CollectionwiseHausdorffSpace Y :=
  DoubleRay.collectionwiseHausdorff_of_base _ WindowCone.Concrete.collectionwiseHausdorff

/-- Point-finite refinements lift from the cone. -/
theorem metacompact : MetacompactSpace Y := DoubleRay.metacompact

/-- At most two members of any open cover suffice for dense union. -/
theorem weaklyLindelof : WeaklyLindelofSpace Y := DoubleRay.weaklyLindelof

/-- The two open copies of the locally compact Hausdorff cone form a dense Baire subspace. -/
theorem baire : BaireSpace Y := by
  have : BaireSpace Cone := baireSpace_of_regularSpace_of_weaklyLocallyCompactSpace
  exact DoubleRay.baire

end TopologyByExample.DoubleRay.Windows
