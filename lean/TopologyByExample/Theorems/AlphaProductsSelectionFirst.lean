/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsSelectionInvolutions
public import TopologyByExample.Theorems.PointwisePi
public import TopologyByExample.Theorems.LeafBundle026
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.AlphaTwoUpgradeRadial
public import TopologyByExample.Theorems.AlphaTwoUpgradeRules
import TopologyByExample.Theorems.Subspaces.Traces
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import all TopologyByExample.Theorems.CountableWeakBases

/-!
# Čech-complete spaces with open abelian orbits

Following the continuity criterion, each orbit admits a topological
group structure of pointwise countable type. The character criteria for
such groups apply orbit by orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.Alpha.SemitopologicalGroups

open CdhLocallyCompact HomeoGroups

variable {X : Type*} [TopologicalSpace X] [h : CechCompleteSpace X]
  [AbelianHomeomorphismGroup X]

/-- Evaluation yields a topological group structure in the homogeneous case. -/
theorem admits_of_cech [HomogeneousSpace X] [Nonempty X] :
    AdmitsTopologicalGroupStructure X := by
  obtain ⟨g, _⟩ := has_separate_mul (X := X)
  exact ⟨g, topological_of_cech⟩

variable [OpenOrbitsSpace X]

/-- Each orbit is a topological group of pointwise countable type. -/
theorem group_orbit (x : X) :
    AdmitsTopologicalGroupStructure (orbit x) ∧ PointwiseCountableType (orbit x) := by
  have := CechCompleteSpace.of_closedEmbedding
    (clopen_orbit x).isClosed.isClosedEmbedding_subtypeVal
  have := CdhOrbits.homogeneous_orbit x
  have := abelianHomeomorphismGroup_of_isClopen (clopen_orbit x)
  have : Nonempty (orbit x) := ⟨x, mem_orbit_self x⟩
  exact ⟨admits_of_cech, pointwiseCountableType_of_cechComplete⟩

/-- The order of each homeomorphism divides two. -/
theorem involutive_of_cech (f : X ≃ₜ X) : Involutive f := by
  intro x
  have := CdhOrbits.homogeneous_orbit x
  have := abelianHomeomorphismGroup_of_isClopen (clopen_orbit x)
  have : UniquelyHomogeneousSpace (orbit x) := homogeneous_abelian_uniquelyHomogeneous
  have := (group_orbit x).1
  obtain ⟨g, _⟩ := AdmitsTopologicalGroupStructure.out (X := orbit x)
  let e : orbit x ≃ₜ orbit x := f.subtype fun _ ↦ (map_mem_orbit_iff f).symm
  exact congrArg Subtype.val (order_two e ⟨x, mem_orbit_self x⟩)

/-- The homeomorphism group is torsion. -/
theorem torsion_of_cech : TorsionHomeomorphismGroup X :=
  ⟨fun f ↦ ⟨2, by decide, funext (involutive_of_cech f)⟩⟩

/-- The weakest and strongest α-properties agree. -/
theorem one_of_cech [Space .four X] : Space .one X := by
  apply RadialMore.Weak.local_alphaOne
  intro x
  obtain ⟨hg, ht⟩ := group_orbit x
  have : Space .four (orbit x) := of_embedding IsEmbedding.subtypeVal
  exact ⟨orbit x, (clopen_orbit x).isOpen.mem_nhds (mem_orbit_self x),
    CompactGroup.one_of_local ht⟩

/-- Countable π-character, radiality and complete normality give
first countability on each orbit. -/
theorem first_of_cech (ht : CountablePiCharacter X ∨ RadialSpace X ∨ CompletelyNormalSpace X) :
    FirstCountableTopology X := by
  apply RadialMore.Weak.local_firstCountable
  intro x
  obtain ⟨hg, hc⟩ := group_orbit x
  refine ⟨orbit x, (clopen_orbit x).isOpen.mem_nhds (mem_orbit_self x), ?_⟩
  rcases ht with hp | hr | hn
  · have := Subspaces.piCharacter_open (clopen_orbit x).isOpen.isOpenEmbedding_subtypeVal
    exact first_of_group_pi
  · exact CompactGroup.first_countable hc
      (.inl (CompactHausdorff.radial_of_isEmbedding IsEmbedding.subtypeVal))
  exact CompactGroup.first_countable hc (.inr inferInstance)

end TopologyByExample.Alpha.SemitopologicalGroups
