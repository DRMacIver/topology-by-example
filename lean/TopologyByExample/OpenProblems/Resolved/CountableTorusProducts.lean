/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.SpherePowerProducts
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.PolishSpacesAtlasBase
import TopologyByExample.Theorems.PolishSpacesSphereRP2
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.SparseTwin032
import TopologyByExample.Theorems.StronglyLocallyHomogeneousCdh

/-!
# Strongly infinite-dimensional products with the countable torus

Both the line and the two-sphere give countable dense homogeneous products
with the countable torus. The sphere factor obstructs every topological group law.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open TopologicalSpace
open TopologyByExample.PolishSpaces TopologyByExample.CWComplexes

namespace TopologyByExample.OpenProblems.Resolved.CountableTorusProducts

open Solutions.StronglyLocallyHomogeneousCdh

private theorem circlePaths : PathConnectedSpace Circle := by
  refine ⟨inferInstance, fun a b ↦ ?_⟩
  obtain ⟨x, rfl⟩ := Circle.exp_surjective a
  obtain ⟨y, rfl⟩ := Circle.exp_surjective b
  exact (PathConnectedSpace.joined x y).map Circle.exp.continuous

private theorem strong (Y : Type) [TopologicalSpace Y] [Nonempty Y] :
    ¬ WeaklyInfiniteDimensionalSpace ((ℕ → Circle) × Y) := by
  have := circlePaths
  apply prod_not_weaklyInfiniteDimensional_of_left
  apply piNat_not_weaklyInfiniteDimensional_of_not_totallyPathDisconnected
  intro h
  exact Circle.one_ne_neg_one (h.eq_of_joined _ _ (PathConnectedSpace.joined _ _))

/-- TBE-OP-11614. The cylinder over the countable torus. -/
public theorem op11614 : FrontierMined.PolishObstructionRowMUA11614 := by
  have := circlePaths
  have hs : StronglyLocallyHomogeneousSpace ((ℕ → Circle) × ℝ) := CirclePowerCylinder.slh
  have hd : CountableDenseHomogeneousSpace ((ℕ → Circle) × ℝ) :=
    countableDenseHomogeneous_of_stronglyLocallyHomogeneous
  refine ⟨(ℕ → Circle) × ℝ, inferInstance, inferInstance, inferInstance,
    ⟨PathConnectedSpace.joined⟩, ?_, inferInstance,
    connected_secondCountable_baire_countableDenseHomogeneous_homogeneous, hd, strong ℝ⟩
  intro h
  have : CompactSpace ℝ := (compactSpace_prod_iff.mp h).2
  exact noncompact_univ ℝ isCompact_univ

/-- TBE-OP-11623. Crossing the countable torus with the two-sphere obstructs a group law. -/
public theorem op11623 : FrontierMined.PolishObstructionRowMUA11623 := by
  have := circlePaths
  have hp : PathConnectedSpace SpherePowerProducts.S := Sphere.pathConnectedSpace
  have hs : StronglyLocallyHomogeneousSpace ((ℕ → Circle) × SpherePowerProducts.S) :=
    SpherePowerProducts.slh
  have hd : CountableDenseHomogeneousSpace ((ℕ → Circle) × SpherePowerProducts.S) :=
    countableDenseHomogeneous_of_stronglyLocallyHomogeneous
  refine ⟨(ℕ → Circle) × SpherePowerProducts.S, inferInstance, inferInstance, inferInstance,
    ⟨PathConnectedSpace.joined⟩,
    fun h ↦ sphere_not_contractible (PolishSpaces.prod_contractible_iff.mp h).2,
    inferInstance, connected_secondCountable_baire_countableDenseHomogeneous_homogeneous,
    hd, ?_, strong SpherePowerProducts.S⟩
  intro hg
  exact sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp
    (admitsTopologicalGroupStructure_admitsHSpaceStructure
      (X := (ℕ → Circle) × SpherePowerProducts.S))).2

end TopologyByExample.OpenProblems.Resolved.CountableTorusProducts
