/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Sweep29FToolkit
public import TopologyByExample.OpenProblems.Solutions.Sweep29FIrrationalPlane
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.RigidCompactCombAttachment
public import TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
public import TopologyByExample.Spaces.HighDimDispersionPolishSpace
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
public import TopologyByExample.Theorems.PolishSpacesCompactDim
public import TopologyByExample.Theorems.TriageBatch6Theorems

/-!
# Witness spaces for Polish spaces rows of this sweep

Facts about sums and products of library Polish spaces, collected under uniform names and used
as witnesses for open rows of the Polish spaces study. Each fact is derived from library results
on the summands or factors and the transfer lemmas of `Sweep29FToolkit`; the arguments are
short and not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Solutions.Sweep29FWitnesses

open TopologyByExample TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep29FToolkit

/-! ### Basic facts -/

/-- The Hilbert cube is homogeneous. -/
instance hilbertCube_homogeneousSpace : HomogeneousSpace (ℕ → I) := hilbertCube_homogeneous

/-- The Hilbert cube is bihomogeneous. -/
instance hilbertCube_bihomogeneousSpace : BihomogeneousSpace (ℕ → I) := hilbertCube_bihomogeneous

/-- `Bool` is bihomogeneous. -/
theorem bool_bihomogeneous : BihomogeneousSpace Bool :=
  have := bool_admitsTopologicalGroupStructure
  admitsTopologicalGroupStructure_bihomogeneous

/-- `ℕ` is bihomogeneous. -/
theorem nat_bihomogeneous : BihomogeneousSpace ℕ :=
  have := nat_admitsTopologicalGroupStructure
  admitsTopologicalGroupStructure_bihomogeneous

/-- A discrete space with two distinct points is not preconnected. -/
theorem not_preconnected_of_discrete {D : Type*} [TopologicalSpace D] [DiscreteTopology D]
    {a b : D} (hab : a ≠ b) : ¬PreconnectedSpace D := fun _ ↦
  hab (continuous_id.isConst_of_preconnectedSpace a b)

/-- `ℕ` is not compact. -/
theorem nat_not_compact : ¬CompactSpace ℕ := fun _ ↦
  Infinite.not_finite (finite_of_compact_of_discrete (X := ℕ))

/-- Baire space is nowhere locally compact. -/
theorem baire_nowhereLocallyCompact : NowhereLocallyCompactSpace (ℕ → ℕ) :=
  piNat_nowhereLocallyCompact nat_not_compact

/-- The Cantor set has no isolated point. -/
theorem cantor_not_hasIsolatedPoint : ¬HasIsolatedPoint (ℕ → Bool) := piNat_not_hasIsolatedPoint

/-- The Cantor set is not locally connected. -/
theorem cantor_not_locallyConnected : ¬LocallyConnectedSpace (ℕ → Bool) := fun _ ↦ by
  have _ : DiscreteTopology (ℕ → Bool) := discreteTopology_of_locallyConnectedSpace
  exact cantor_not_hasIsolatedPoint ⟨⟨fun _ ↦ true, isOpen_discrete _⟩⟩

/-- The Cantor set is countable dense homogeneous. -/
theorem cantor_countableDenseHomogeneous : CountableDenseHomogeneousSpace (ℕ → Bool) :=
  compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous
    cantor_not_hasIsolatedPoint

/-- `ℝ` is not totally path-disconnected. -/
theorem real_not_totallyPathDisconnected : ¬TotallyPathDisconnectedSpace ℝ := fun h ↦
  zero_ne_one (h.eq_of_joined (0 : ℝ) 1 (JoinedIn.joined (JoinedIn.of_segment_subset
    (subset_univ _))))

/-- `ℝ` is not totally disconnected. -/
theorem real_not_totallyDisconnected : ¬TotallyDisconnectedSpace ℝ := fun _ ↦
  zero_ne_one ((subsingleton_of_preconnected_totallyDisconnected (α := ℝ)).elim 0 1)

/-- The Hilbert cube is not a singleton-type space: it is nontrivial. -/
theorem hilbertCube_not_subsingleton : ¬Subsingleton (ℕ → I) := fun h ↦
  zero_ne_one (congrFun (h.elim (fun _ ↦ (0 : I)) (fun _ ↦ 1)) 0)

/-! ### `Q ⊕ Q` -/

/-- `Q ⊕ Q` is homogeneous. -/
theorem hcSum_homogeneous : HomogeneousSpace ((ℕ → I) ⊕ (ℕ → I)) :=
  sum_homogeneous_of_homogeneous_self

/-- `Q ⊕ Q` is not preconnected. -/
theorem hcSum_not_preconnected : ¬PreconnectedSpace ((ℕ → I) ⊕ (ℕ → I)) :=
  not_preconnectedSpace_sum

/-- `Q ⊕ Q` is not finite-dimensional. -/
theorem hcSum_not_finiteDimensional : ¬FiniteDimensionalSpace ((ℕ → I) ⊕ (ℕ → I)) :=
  fun h ↦ not_finiteDimensionalSpace_hilbertCube (sum_finiteDimensional_iff.1 h).1

/-! ### `Q × Bool` -/

/-- `Q × Bool` is bihomogeneous. -/
theorem hcBool_bihomogeneous : BihomogeneousSpace ((ℕ → I) × Bool) :=
  have := bool_bihomogeneous
  prod_bihomogeneous

/-- `Q × Bool` is not preconnected. -/
theorem hcBool_not_preconnected : ¬PreconnectedSpace ((ℕ → I) × Bool) :=
  not_preconnected_prod_right (not_preconnected_of_discrete Bool.false_ne_true)

/-- `Q × Bool` is not countable-dimensional. -/
theorem hcBool_not_countableDimensional : ¬CountableDimensionalSpace ((ℕ → I) × Bool) :=
  prod_not_countableDimensional_of_left hilbertCube_not_countableDimensional

/-! ### `Q × ℕ` -/

/-- `Q × ℕ` is bihomogeneous. -/
theorem hcNat_bihomogeneous : BihomogeneousSpace ((ℕ → I) × ℕ) :=
  have := nat_bihomogeneous
  prod_bihomogeneous

/-- `Q × ℕ` is homogeneous. -/
theorem hcNat_homogeneous : HomogeneousSpace ((ℕ → I) × ℕ) :=
  have := hcNat_bihomogeneous
  bihomogeneous_homogeneous

/-- `Q × ℕ` admits no topological group structure: otherwise the identity component, a copy of
the Hilbert cube, would be a nontrivial topological group with the fixed-point property. -/
theorem hcNat_not_admitsTopologicalGroupStructure :
    ¬AdmitsTopologicalGroupStructure ((ℕ → I) × ℕ) := fun _ ↦ by
  have _ : AdmitsTopologicalGroupStructure (ℕ → I) :=
    admitsTopologicalGroupStructure_of_prod_discrete (D := ℕ)
  have _ : FixedPointProperty (ℕ → I) := fixedPointProperty_hilbertCube
  exact hilbertCube_not_subsingleton admitsTopologicalGroupStructure_fixedPointProperty_subsingleton

/-- `Q × ℕ` is not compact. -/
theorem hcNat_not_compact : ¬CompactSpace ((ℕ → I) × ℕ) := not_compact_prod_right nat_not_compact

/-- `Q × ℕ` is not preconnected. -/
theorem hcNat_not_preconnected : ¬PreconnectedSpace ((ℕ → I) × ℕ) :=
  not_preconnected_prod_right (not_preconnected_of_discrete (zero_ne_one (α := ℕ)))

/-- `Q × ℕ` is not path connected. -/
theorem hcNat_not_pathPreconnected : ¬PathPreconnectedSpace ((ℕ → I) × ℕ) := fun _ ↦
  hcNat_not_preconnected inferInstance

/-! ### `ℝ × Q` -/

/-- `ℝ × Q` is path connected. -/
theorem realHc_pathPreconnected : PathPreconnectedSpace (ℝ × (ℕ → I)) :=
  have : ContractibleSpace (ℝ × (ℕ → I)) :=
    prod_contractible_iff.2 ⟨realLine_contractible, hilbertCube_contractible⟩
  contractible_pathPreconnected

/-- `ℝ × Q` does not have the fixed-point property. -/
theorem realHc_not_fixedPointProperty : ¬FixedPointProperty (ℝ × (ℕ → I)) :=
  prod_not_fixedPointProperty_of_left realLine_not_fixedPointProperty

/-- `ℝ × Q` is not finite-dimensional. -/
theorem realHc_not_finiteDimensional : ¬FiniteDimensionalSpace (ℝ × (ℕ → I)) :=
  prod_not_finiteDimensional_of_right not_finiteDimensionalSpace_hilbertCube

/-- `ℝ × Q` is not countable-dimensional. -/
theorem realHc_not_countableDimensional : ¬CountableDimensionalSpace (ℝ × (ℕ → I)) :=
  prod_not_countableDimensional_of_right hilbertCube_not_countableDimensional

/-! ### Disjoint cubes times Baire space, and disjoint cubes plus the Cantor set -/

/-- The disjoint union of cubes times Baire space is completely metrizable. -/
theorem cubesBaire_completelyMetrizable :
    IsCompletelyMetrizableSpace (DisjointCubes × (ℕ → ℕ)) :=
  have := DisjointCubes.isCompletelyMetrizableSpace
  inferInstance

/-- The disjoint union of cubes times Baire space is countable-dimensional. -/
theorem cubesBaire_countableDimensional : CountableDimensionalSpace (DisjointCubes × (ℕ → ℕ)) :=
  have := DisjointCubes.countableDimensionalSpace
  have : CountableDimensionalSpace (ℕ → ℕ) := zeroDimensional_countableDimensional
  prod_countableDimensional

/-- The disjoint union of cubes times Baire space is not finite-dimensional. -/
theorem cubesBaire_not_finiteDimensional : ¬FiniteDimensionalSpace (DisjointCubes × (ℕ → ℕ)) :=
  prod_not_finiteDimensional_of_left disjointCubes_not_finiteDimensional

/-- The disjoint union of cubes times Baire space is nowhere locally compact. -/
theorem cubesBaire_nowhereLocallyCompact :
    NowhereLocallyCompactSpace (DisjointCubes × (ℕ → ℕ)) :=
  have := baire_nowhereLocallyCompact
  prod_nowhereLocallyCompact_of_right

/-- The disjoint union of cubes plus the Cantor set is completely metrizable. -/
theorem cubesCantor_completelyMetrizable :
    IsCompletelyMetrizableSpace (DisjointCubes ⊕ (ℕ → Bool)) :=
  have := DisjointCubes.isCompletelyMetrizableSpace
  inferInstance

/-- The disjoint union of cubes plus the Cantor set is not compact. -/
theorem cubesCantor_not_compact : ¬CompactSpace (DisjointCubes ⊕ (ℕ → Bool)) :=
  not_compact_sum_left DisjointCubes.not_compactSpace

/-- The disjoint union of cubes plus the Cantor set is countable-dimensional. -/
theorem cubesCantor_countableDimensional : CountableDimensionalSpace (DisjointCubes ⊕ (ℕ → Bool)) :=
  sum_countableDimensional_iff.2
    ⟨DisjointCubes.countableDimensionalSpace, zeroDimensional_countableDimensional⟩

/-- The disjoint union of cubes plus the Cantor set is weakly infinite-dimensional. -/
theorem cubesCantor_weaklyInfiniteDimensional :
    WeaklyInfiniteDimensionalSpace (DisjointCubes ⊕ (ℕ → Bool)) :=
  have := cubesCantor_completelyMetrizable
  have := cubesCantor_countableDimensional
  countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- The disjoint union of cubes plus the Cantor set is not finite-dimensional. -/
theorem cubesCantor_not_finiteDimensional : ¬FiniteDimensionalSpace (DisjointCubes ⊕ (ℕ → Bool)) :=
  fun h ↦ disjointCubes_not_finiteDimensional (sum_finiteDimensional_iff.1 h).1

/-- The disjoint union of cubes plus the Cantor set has no isolated point. -/
theorem cubesCantor_not_hasIsolatedPoint : ¬HasIsolatedPoint (DisjointCubes ⊕ (ℕ → Bool)) :=
  fun h ↦ (sum_hasIsolatedPoint_iff.1 h).elim DisjointCubes.not_hasIsolatedPoint
    cantor_not_hasIsolatedPoint

/-- The disjoint union of cubes plus the Cantor set is locally compact. -/
theorem cubesCantor_locallyCompact : LocallyCompactSpace (DisjointCubes ⊕ (ℕ → Bool)) :=
  have := DisjointCubes.locallyCompactSpace
  locallyCompact_sum

/-- The disjoint union of cubes plus the Cantor set is not locally connected. -/
theorem cubesCantor_not_locallyConnected : ¬LocallyConnectedSpace (DisjointCubes ⊕ (ℕ → Bool)) :=
  not_locallyConnected_sum_right cantor_not_locallyConnected

end TopologyByExample.OpenProblems.Solutions.Sweep29FWitnesses
