/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionAssembly
public import TopologyByExample.Theorems.ProjectionGenerators
import all TopologyByExample.Theorems.ProjectionComb
public import TopologyByExample.Theorems.Consolidated.Sweep30Part05
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Spaces.CWManifoldLandmarks

/-!
# Countable dimension without finite dimension

The shrinking bouquet contains a closed cube of every finite dimension and
contracts by scaling. It is a locally connected compact metric space, hence
locally path connected. Its product with the two-sphere retains countable
dimension, unbounded covering dimension and local path connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds PolishSpaces OpenProblems.Solutions.Sweep30F2Witnesses

/-- The shrinking bouquet of cubes is contractible: scaling by `t ∈ [0, 1]` contracts it to the
origin. -/
theorem cubes_contractible : ContractibleSpace BouquetOfCubes := by
  apply (contractible_iff_id_nullhomotopic _).mpr
  refine ⟨BouquetOfCubes.origin, ContinuousMap.Homotopic.symm ⟨{
    toFun := fun p ↦ BouquetOfCubes.scalePt p.1 p.2
    continuous_toFun := Continuous.subtype_mk (continuous_pi fun k ↦ Continuous.subtype_mk
      ((continuous_subtypeVal.comp continuous_fst).mul
        (continuous_subtypeVal.comp ((continuous_apply k).comp
          (continuous_subtypeVal.comp continuous_snd)))) _) _
    map_zero_left := fun p ↦ ?_
    map_one_left := fun p ↦ ?_
  }⟩⟩
  · apply Subtype.ext
    funext k
    apply Subtype.ext
    simp [BouquetOfCubes.scalePt, BouquetOfCubes.origin]
  · apply Subtype.ext
    funext k
    apply Subtype.ext
    simp [BouquetOfCubes.scalePt]

/-- The shrinking bouquet of cubes times a two-sphere changes only finite dimension. -/
theorem inputs_cubes : Inputs (Generators.changes [2]) := by
  have := BouquetOfCubes.compactSpace
  have := BouquetOfCubes.isCompletelyMetrizableSpace
  have := BouquetOfCubes.countableDimensionalSpace
  have := BouquetOfCubes.locallyConnectedSpace
  have := cubes_contractible
  have : LocallyPathConnectedSpace BouquetOfCubes :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have := sphere_cwComplexSpace
  have := sphere_simplyConnected
  have := cw_locallyPathConnected (X := Sphere)
  have := CWComplexes.countableDimensional (X := Sphere)
  have hl : LocallyInjectivelyPathConnectedSpace (BouquetOfCubes × Sphere) :=
    locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  have hf : ¬ FiniteDimensionalSpace (BouquetOfCubes × Sphere) :=
    prod_not_finiteDimensional_of_left BouquetOfCubes.not_finiteDimensionalSpace
  have hc : CountableDimensionalSpace (BouquetOfCubes × Sphere) := prod_countableDimensional
  suffices productChanges BouquetOfCubes = Generators.changes [2] by
    rw [← this]
    exact sphereProduct BouquetOfCubes
  funext i
  apply propext
  simp [productChanges, hf, hc, hl, Generators.changes, Fin.ext_iff]

end TopologyByExample.IndependentProjection
