/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AlexFinite
public import TopologyByExample.OpenProblems.Solutions.AlexMap
public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Covers
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesKeller

/-!
# Six Alexandroff manifold questions of Todorov and Valov

For both property C and weak infinite-dimensionality, every closed partition
of a compact Hausdorff space admits an ω-map into the class for every open
cover ω. Thus only spaces with at most one point can be Alexandroff manifolds
for these classes. This rules out compact Hausdorff examples in the C and WID
cases of Question 2.6.

The opposite faces of the Hilbert cube witness strong infinite-dimensionality.
We translate the formulation using closed partitions into the equivalent one
using disjoint open sets. The binary-cover test then rules out property C.
This gives a homogeneous counterexample to Question 2.4 and also rules out
nondegenerate subspaces as in Question 2.8.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.AlexManifolds

/-- Pass from open separators to the closed partitions used for Polish spaces. -/
theorem weaklyInfiniteDimensionalSpace {X : Type} [TopologicalSpace X]
    (hw : IsWeaklyInfiniteDimensional X) : WeaklyInfiniteDimensionalSpace X := by
  constructor
  intro A B hab
  obtain ⟨U, V, huv, he⟩ := hw A B hab
  refine ⟨fun n ↦ (U n ∪ V n)ᶜ, fun n ↦ ?_, he⟩
  obtain ⟨hu, hv, hd, ha, hb⟩ := huv n
  exact ⟨(hu.union hv).isClosed_compl, U n, V n, hu, hv, hd, ha, hb, (compl_compl _).symm⟩

/-- The Hilbert cube is a homogeneous metric continuum outside both classes. -/
theorem hilbertCube :
    IsMetricContinuum (ℕ → unitInterval) ∧ IsHomogeneousSpace (ℕ → unitInterval) ∧
    ¬ IsWeaklyInfiniteDimensional (ℕ → unitInterval) ∧
    ¬ QagtPartQ1.IsCSpace (ℕ → unitInterval) := by
  have h : ¬ IsWeaklyInfiniteDimensional (ℕ → unitInterval) := fun hw ↦
    PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube (weaklyInfiniteDimensionalSpace hw)
  exact ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    PolishSpaces.hilbertCube_homogeneous.out, h, fun hc ↦ h (CoverTests.weak_of_propertyC hc)⟩

open QagtPartQ1

/-- Compact Euclidean subspaces have property C, so they suffice as targets. -/
theorem subsingleton_c {X : Type} [TopologicalSpace X]
    (h : IsAlexandroffManifoldFor (fun Y t ↦ @IsCSpace Y t) X) : Subsingleton X :=
  AlexMap.subsingleton_of_alexandroff h fun _ _ Y _ ↦ AlexFinite.propertyC Y

/-- The same targets are also weakly infinite-dimensional. -/
theorem subsingleton_wid {X : Type} [TopologicalSpace X]
    (h : IsAlexandroffManifoldFor (fun Y t ↦ @IsWeaklyInfiniteDimensional Y t) X) :
    Subsingleton X :=
  AlexMap.subsingleton_of_alexandroff h fun _ _ Y _ ↦
    CoverTests.weak_of_propertyC (AlexFinite.propertyC Y)

/-- TBE-OP-2938, Question 2.4 for weak infinite-dimensionality. -/
theorem not_2938 : ¬ TodorovValovHomogeneousMetricContinuumIsAlexandroffWidManifold := by
  intro h
  obtain ⟨hm, hh, hw, _⟩ := hilbertCube
  exact not_subsingleton _ (subsingleton_wid (h _ hm hh hw))

/-- TBE-OP-3380, Question 2.4 for property C. -/
theorem not_3380 : ¬ TodorovValovHomogeneousMetricContinuumIsAlexandroffCManifold := by
  intro h
  obtain ⟨hm, hh, _, hc⟩ := hilbertCube
  exact not_subsingleton _ (subsingleton_c (h _ hm hh hc))

/-- TBE-OP-3657, Question 2.8 for property C, with nondegeneracy required. -/
theorem not_3657 : ¬ TodorovValovNonCMetricCompactumContainsAlexandroffCManifold := by
  intro h
  obtain ⟨M, _, hm, ha⟩ := h _ inferInstance inferInstance hilbertCube.2.2.2
  exact not_subsingleton ↥M (subsingleton_c ha)

/-- TBE-OP-3658, Question 2.8 for weak infinite-dimensionality, with nondegeneracy required. -/
theorem not_3658 : ¬ TodorovValovSidMetricCompactumContainsAlexandroffWidManifold := by
  intro h
  obtain ⟨M, _, hm, ha⟩ := h _ inferInstance inferInstance hilbertCube.2.2.1
  exact not_subsingleton ↥M (subsingleton_wid ha)

/-- TBE-OP-4498, Question 2.6 for property C. -/
theorem not_4498 : ¬ TodorovValovAlexandroffCManifoldNotMazurkiewicz := by
  rintro ⟨X, t, hc, hm, ha, hn⟩
  have := subsingleton_c ha
  exact hn (AlexMap.mazurkiewicz_of_subsingleton _)

/-- TBE-OP-4499, Question 2.6 for weak infinite-dimensionality. -/
theorem not_4499 : ¬ TodorovValovAlexandroffWidManifoldNotMazurkiewicz := by
  rintro ⟨X, t, hc, hm, ha, hn⟩
  have := subsingleton_wid ha
  exact hn (AlexMap.mazurkiewicz_of_subsingleton _)

end TopologyByExample.OpenProblems.Solutions.AlexManifolds
