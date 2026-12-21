/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.WingOrbit
public import TopologyByExample.Spaces.DoubleRay.Covers
public import TopologyByExample.Spaces.DoubleRay.Dimension
public import TopologyByExample.Spaces.DoubleRay.Group
public import TopologyByExample.Spaces.DoubleRay.Local
public import TopologyByExample.Spaces.DoubleRay.Separation
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.SparseTwin013

/-!
# Two wings over the discrete real line

Permutations of the real numbers act simultaneously on all three copies.
The closed copy of the reals gives uncountable extent. The two caps and
the bands over singletons refine every open cover with multiplicity at
most two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.DoubleRay.DiscreteWings

open Space

local notation "D" => (WithDiscreteTopology ℝ)
local notation "Y" => (Space (Link.refl D))

/-- The space contains four poles. -/
theorem nonempty : ¬IsEmpty Y := not_isEmpty_iff.mpr inferInstance

/-- Each point on either open wing is isolated. -/
theorem isolated : HasIsolatedPoint Y := by
  obtain ⟨x⟩ := (inferInstance : Nonempty D)
  refine ⟨wing false x, ?_⟩
  rw [← image_singleton]
  exact wing_open false _ (isOpen_discrete _)

/-- Permutations act transitively on the discrete base. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace Y := by
  classical
  have : HomogeneousSpace D := ⟨fun x y ↦
    ⟨(Equiv.swap x y).toHomeomorphOfDiscrete, Equiv.swap_apply_left x y⟩⟩
  have : FinitelyManyOrbitsSpace D := HomeoGroups.homogeneous_finitelyManyOrbits
  exact DoubleRay.finitelyManyOrbits_refl

/-- The closed base is an uncountable discrete subspace. -/
theorem not_countableExtent : ¬ (∀ s : Set Y, ¬s.Countable → ∃ z, AccPt z (𝓟 s)) :=
  fun h ↦ DiscreteReals.not_countable (countable_of_countableExtent (DoubleRay.extent_iff.mp h))

/-- Singleton neighbourhoods of the closed discrete points lift to disjoint bands. -/
theorem collectionwiseHausdorff : CollectionwiseHausdorffSpace Y := by
  apply DoubleRay.collectionwiseHausdorff_of_base
  constructor
  intro S _ _
  refine ⟨fun x ↦ {x.val}, fun _ ↦ isOpen_discrete _, fun _ ↦ rfl, ?_⟩
  exact fun _ _ h ↦ disjoint_singleton.mpr (mt Subtype.ext h)

private theorem base_metacompact : MetacompactSpace D := by
  constructor
  intro U _ hu
  refine ⟨range (fun x : D ↦ ({x} : Set D)), fun _ _ ↦ isOpen_discrete _, ?_, ?_, ?_⟩
  · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, rfl⟩
  · intro x
    apply Set.Subsingleton.finite
    rintro ⟨_, y, rfl⟩ hy ⟨_, z, rfl⟩ hz
    exact Subtype.ext (congrArg singleton ((show x = y from hy).symm.trans hz))
  · rintro _ ⟨x, rfl⟩
    obtain ⟨u, h, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hu]; trivial)
    exact ⟨u, h, singleton_subset_iff.mpr hx⟩

/-- The singleton refinement on the base gives the singleton bands and the two caps. -/
theorem metacompact : MetacompactSpace Y := by
  have := base_metacompact
  exact DoubleRay.metacompact

/-- Choosing one index at each base point and adding the disjoint caps
gives a shrinking of multiplicity at most two. -/
theorem dimAtMostOne : DimAtMostOneSpace Y := by
  refine ⟨DoubleRay.coveringDimLe (n := 0) ?_⟩
  intro m U _ hc
  choose f hf using fun x : D ↦ mem_iUnion.mp (show x ∈ ⋃ i, U i by rw [hc]; trivial)
  refine ⟨fun i ↦ {x | f x = i}, fun _ ↦ isOpen_discrete _, ?_, ?_, ?_⟩
  · exact fun i x h ↦ (show f x = i from h) ▸ hf x
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨f x, rfl⟩
  · intro x
    exact ncard_le_one_iff_subsingleton.mpr fun i hi j hj ↦ (show f x = i from hi).symm.trans hj

/-- The space is finite-dimensional. -/
theorem finiteDimensional : FiniteDimensionalSpace Y := ⟨1, dimAtMostOne.out⟩

/-- The two caps have dense union. -/
theorem weaklyLindelof : WeaklyLindelofSpace Y := DoubleRay.weaklyLindelof

/-- Specializations through the wings force continuous real functions to be constant. -/
theorem strong : StronglyConnectedSpace Y := DoubleRay.strong _

/-- The discrete base and wings admit regular open neighbourhoods. -/
theorem semiregular : SemiregularSpace Y := DoubleRay.semiregular _

/-- Every point has a countable neighbourhood basis. -/
theorem firstCountable : FirstCountableTopology Y := DoubleRay.firstCountable

/-- Compact neighbourhoods form a basis. -/
theorem locallyCompact : LocallyCompactSpace Y := DoubleRay.locallyCompact

/-- Connected neighbourhoods form a basis. -/
theorem locallyConnected : LocallyConnectedSpace Y := DoubleRay.locallyConnected

/-- The compact-open group law lifts from the discrete copies. -/
theorem compactOpen : CompactOpenHomeoGroup Y := by
  have : CompactOpenHomeoGroup D := HomeoGroups.discrete_compactOpenHomeoGroup
  exact DoubleRay.compactOpen

open Cardinal in
/-- The three copies and the poles have size at most the continuum. -/
theorem size : #Y ≤ 𝔠 := by
  have h : #D ≤ 𝔠 := by rw [mk_congr (WithTopology.equiv ℝ ⊥), mk_real]
  exact DoubleRay.size h h

end TopologyByExample.DoubleRay.DiscreteWings
