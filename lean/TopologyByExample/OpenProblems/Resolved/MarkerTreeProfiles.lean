/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PolishProfiles
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.MarkerRSW
public import TopologyByExample.Spaces.MarkerSum
public import TopologyByExample.Spaces.MarkerCut
public import TopologyByExample.Spaces.MarkerNat
public import TopologyByExample.ForbiddenTriples.SeparationUniform
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.TinyBundle061

/-!
# Eight existence problems witnessed by the rigid marked dispersion trees

The rigid marked dispersion tree over a base `Z` is separable and completely metrizable.
Its point at infinity is a dispersion point, and it has the fixed-point property. Over the
Rubin–Schori–Walsh–Pol space, the sum of its finite-coordinate sections, its two-coordinate
section and the discrete space `ℕ`, it is respectively not weakly infinite-dimensional,
countable-dimensional but not finite-dimensional, finite-dimensional but not of dimension at most
one, and of dimension at most one. This settles the Polish profile problems TBE-OP-6558,
TBE-OP-6560, TBE-OP-6561 and TBE-OP-6562.

The tree over `ℕ` contains a closed copy of `ℕ`, so it is not compact; being metrizable it is
therefore not pseudocompact, and being metrizable and nondegenerate it is not strongly connected.
This settles TBE-OP-7807, TBE-OP-7904, TBE-OP-8354 and TBE-OP-8403.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace TopologyByExample.OpenProblems.PolishProfiles
  TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Resolved.MarkerTreeProfiles

open PolishSpaces

/-- The clauses shared by the four Polish profiles that follow from a dispersion point in a
Hausdorff space whose homeomorphisms all fix that point. -/
theorem common {X : Type} [TopologicalSpace X] [T2Space X] (hd : HasDispersionPoint X)
    (hh : ¬HomogeneousSpace X) :
    PreconnectedSpace X ∧ BiconnectedSpace X ∧ PunctiformSpace X ∧
      HasCountableDispersionSet X ∧ ¬BihomogeneousSpace X ∧
      ¬AdmitsTopologicalGroupStructure X := by
  have hb : BiconnectedSpace X := hd.biconnectedSpace
  refine ⟨hd.toPreconnectedSpace, hb, biconnected_t2_punctiform,
    hasDispersionPoint_hasCountableDispersionSet, fun h ↦ hh (@bihomogeneous_homogeneous X _ h),
    fun h ↦ hh (@bihomogeneous_homogeneous X _
      (@admitsTopologicalGroupStructure_bihomogeneous X _ h))⟩

/-- TBE-OP-6558: the rigid marked dispersion tree over the Rubin–Schori–Walsh–Pol space. -/
theorem op6558 : PolishProfile1001110000011010001000001000000 := by
  open MarkerRSW MarkerRigidRSW in
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := common hasDispersionPoint not_homogeneousSpace
  exact ⟨MarkerRigidRSW, inferInstance, isCompletelyMetrizableSpace, separableSpace, h1, h2,
    hasDispersionPoint, h3, h4, fixedPointProperty, not_homogeneousSpace, h5,
    not_countableDenseHomogeneousSpace, h6, rigidSpace, not_weaklyInfiniteDimensionalSpace⟩

/-- TBE-OP-6560: the rigid marked dispersion tree over the sum of the finite-coordinate sections of
the Rubin–Schori–Walsh–Pol space. -/
theorem op6560 : PolishProfile1001110000011010001000001000011 := by
  open MarkerSum MarkerRigidSum in
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := common hasDispersionPoint not_homogeneousSpace
  exact ⟨MarkerRigidSum, inferInstance, isCompletelyMetrizableSpace, separableSpace, h1, h2,
    hasDispersionPoint, h3, h4, fixedPointProperty, not_homogeneousSpace, h5,
    not_countableDenseHomogeneousSpace, h6, rigidSpace, not_finiteDimensionalSpace,
    countableDimensionalSpace⟩

/-- TBE-OP-6561: the rigid marked dispersion tree over the two-coordinate section of the
Rubin–Schori–Walsh–Pol space. -/
theorem op6561 : PolishProfile1001110000011010001000001000111 := by
  open MarkerCut MarkerRigidCut in
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := common hasDispersionPoint not_homogeneousSpace
  exact ⟨MarkerRigidCut, inferInstance, isCompletelyMetrizableSpace, separableSpace, h1, h2,
    hasDispersionPoint, h3, h4, fixedPointProperty, not_homogeneousSpace, h5,
    not_countableDenseHomogeneousSpace, h6, rigidSpace, not_dimAtMostOneSpace,
    finiteDimensionalSpace⟩

/-- TBE-OP-6562: the rigid marked dispersion tree over the natural numbers. -/
theorem op6562 : PolishProfile1001110000011010001000001001111 := by
  open MarkerNat MarkerRigidNat in
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := common hasDispersionPoint not_homogeneousSpace
  exact ⟨MarkerRigidNat, inferInstance, isCompletelyMetrizableSpace, separableSpace, h1, h2,
    hasDispersionPoint, h3, h4, fixedPointProperty, not_homogeneousSpace, h5,
    not_countableDenseHomogeneousSpace, h6, rigidSpace, dimAtMostOneSpace⟩

namespace MarkerRigidNat

open MarkerNat MarkerNat.MarkerRigidNat

/-- The rigid marked dispersion tree over `ℕ` is not compact because it contains
a closed copy of `ℕ`. -/
theorem not_compactSpace : ¬CompactSpace MarkerRigidNat := fun hc ↦
  have : CompactSpace (MarkerSpace.H ℕ) := hc
  have : CompactSpace ℕ := (MarkerSpace.isClosedEmbedding_baseH ℕ).compactSpace
  not_compactSpace_iff.mpr inferInstance this

/-- The rigid marked dispersion tree over `ℕ` is not pseudocompact: a pseudocompact paracompact
Hausdorff space is compact. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace MarkerRigidNat := fun hp ↦
  ForbiddenTriples.f9_1 MarkerRigidNat SatC.dieudonneComplete_of_paracompact_t2 hp
    not_compactSpace

/-- The rigid marked dispersion tree over `ℕ` is not strongly connected: a strongly connected normal
space is ultraconnected, which a nondegenerate `T₁` space is not. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace MarkerRigidNat := by
  intro hs
  have hu := ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace (X := MarkerRigidNat)
  have := nontrivial
  obtain ⟨x, y, hxy⟩ := exists_pair_ne MarkerRigidNat
  obtain ⟨z, hz⟩ := hu.closure_inter_closure_nonempty x y
  rw [closure_singleton, closure_singleton] at hz
  exact hxy (hz.1.symm.trans hz.2)

end MarkerRigidNat

/-- TBE-OP-7807: a space with a dispersion point that is rigid and not strongly connected. -/
theorem op7807 : Curated100Frontier7807 :=
  ⟨MarkerNat.MarkerRigidNat, inferInstance, MarkerNat.MarkerRigidNat.hasDispersionPoint,
    MarkerNat.MarkerRigidNat.rigidSpace, MarkerRigidNat.not_stronglyConnectedSpace⟩

/-- TBE-OP-7904: a space with a dispersion point that is rigid and not pseudocompact. -/
theorem op7904 : Curated100Frontier7904 :=
  ⟨MarkerNat.MarkerRigidNat, inferInstance, MarkerNat.MarkerRigidNat.hasDispersionPoint,
    MarkerNat.MarkerRigidNat.rigidSpace, MarkerRigidNat.not_pseudocompactSpace⟩

/-- TBE-OP-8354: a biconnected rigid space that is not pseudocompact. -/
theorem op8354 : Curated100Frontier8354 :=
  ⟨MarkerNat.MarkerRigidNat, inferInstance, MarkerNat.MarkerRigidNat.biconnectedSpace,
    MarkerNat.MarkerRigidNat.rigidSpace, MarkerRigidNat.not_pseudocompactSpace⟩

/-- TBE-OP-8403: a biconnected rigid space that is not strongly connected. -/
theorem op8403 : Curated100Frontier8403 :=
  ⟨MarkerNat.MarkerRigidNat, inferInstance, MarkerNat.MarkerRigidNat.biconnectedSpace,
    MarkerNat.MarkerRigidNat.rigidSpace, MarkerRigidNat.not_stronglyConnectedSpace⟩

end TopologyByExample.OpenProblems.Resolved.MarkerTreeProfiles
