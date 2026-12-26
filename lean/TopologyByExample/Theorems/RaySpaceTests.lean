/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.RaySpace
public import TopologyByExample.Theorems.RayResolutionSequences
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.FiniteT0

/-!
# Scatteredness, compact tests and dispersion in ray spaces

An Artinian or scattered space has no strictly ascending sequence in
its specialisation preorder. For Alexandrov T₀ spaces this characterises
scatteredness. Thus over these inputs compact Hausdorff subspaces detect
closed subsets of the ray space exactly when the input is scattered.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The complements of point closures turn strict specialisations into
strict inclusions in reverse order. -/
theorem ArtinianSpace.wellFoundedGT [ArtinianSpace X] :
    letI := specializationPreorder X
    WellFoundedGT X := by
  let := specializationPreorder X
  let U (x : X) : Opens X := ⟨(closure {x})ᶜ, isClosed_closure.isOpen_compl⟩
  have h : StrictAnti U := by
    intro x y hxy
    refine lt_of_le_not_ge ?_ ?_
    · exact compl_subset_compl.mpr (show y ⤳ x from hxy.1).closure_subset
    intro hy
    exact hxy.2 (specializes_iff_closure_subset.mpr (compl_subset_compl.mp hy))
  exact h.wellFoundedGT

/-- An isolated point of a subset is maximal there for specialisation. -/
theorem ScatteredSpace.wellFoundedGT [h : ScatteredSpace X] :
    letI := specializationPreorder X
    WellFoundedGT X := by
  let := specializationPreorder X
  apply WellFounded.wellFounded_iff_has_min.mpr
  intro S hs
  obtain ⟨x, hx, U, hu, hsub⟩ := scatteredSpace_iff_exists_isolated.mp h S hs
  refine ⟨x, hx, fun y hy hxy ↦ ?_⟩
  have he : y = x := hsub ⟨(show y ⤳ x from hxy.1).pure_le_nhds hu, hy⟩
  exact (show x < y from hxy).ne' he

/-- In an Alexandrov T₀ space, scatteredness amounts to the ascending
chain condition on the specialisation order. -/
theorem scattered_iff_wellFoundedGT_specialization [T0Space X] [AlexandrovDiscrete X] :
    ScatteredSpace X ↔ (letI := specializationOrder X; WellFoundedGT X) := by
  let := specializationOrder X
  have := FiniteT0.isUpperSet_specializationOrder X
  exact ⟨fun _ ↦ ScatteredSpace.wellFoundedGT, fun _ ↦ Topology.IsUpperSet.scatteredSpace⟩

namespace RaySpace

attribute [local instance] rayOrder

/-- The compact Hausdorff subspace test on the ray space is exactly the
ascending chain condition on strict specialisation. -/
theorem kThree_iff : CompactTests.KThree (RaySpace X) ↔
    (letI := specializationPreorder X; WellFoundedGT X) :=
  RayResolution.kThree_iff (P := X)

/-- Artinian inputs satisfy the compact Hausdorff subspace test after resolution. -/
theorem kThree_of_artinian [ArtinianSpace X] : CompactTests.KThree (RaySpace X) :=
  kThree_iff.mpr ArtinianSpace.wellFoundedGT

/-- Scattered inputs satisfy the compact Hausdorff subspace test after resolution. -/
theorem kThree_of_scattered [ScatteredSpace X] : CompactTests.KThree (RaySpace X) :=
  kThree_iff.mpr ScatteredSpace.wellFoundedGT

/-- For Alexandrov T₀ inputs this test is equivalent to scatteredness of the input. -/
theorem kThree_iff_scattered [T0Space X] [AlexandrovDiscrete X] :
    CompactTests.KThree (RaySpace X) ↔ ScatteredSpace X :=
  kThree_iff.trans scattered_iff_wellFoundedGT_specialization.symm

/-- Countable dispersion is equivalent to the compact Hausdorff subspace
test together with countability of the input. -/
theorem countableDispersion_iff :
    HasCountableDispersionSet (RaySpace X) ↔ Countable X ∧ CompactTests.KThree (RaySpace X) :=
  (RayResolution.countableDispersion_iff (P := X)).trans (and_congr_right' kThree_iff.symm)

end RaySpace

end TopologyByExample
