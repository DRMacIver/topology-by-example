/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Conclusion
public import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Consequences of the H-space obstruction for the two-sphere

The two-sphere is compact and simply connected. Its product with the circle is a homogeneous
compact connected CW complex with infinite abelian fundamental group and nontrivial first
integral homology. Each factor of an H-space product inherits an H-space structure by holding
the other coordinate at its component of the homotopy unit. Thus the obstruction for the
two-sphere also rules out an H-space or topological group structure on this product.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

open CWComplexes CWManifolds FrontierMined

/-- If the right factor has no H-space structure, the product has none. -/
theorem prod_not_admitsHSpaceStructure_of_right {X : Type*} {Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] (hY : ¬AdmitsHSpaceStructure Y) :
    ¬AdmitsHSpaceStructure (X × Y) :=
  fun h ↦ hY (prod_admitsHSpaceStructure_iff.mp h).2

local notation "S²" => EuclSphere 2
local notation "W" => Circle × S²

local instance : SimplyConnectedSpace S² := sphere_simplyConnected

private theorem circleSphere_cwComplexSpace : CWComplexSpace W := by
  have : CWComplexSpace Circle := circle_cwComplexSpace
  have : CWComplexSpace S² := sphere_cwComplexSpace
  exact prod_cwComplex_of_locallyCompact_left

private theorem circleSphere_abelianFundamentalGroup : AbelianFundamentalGroupSpace W :=
  prod_abelianFundamentalGroup_iff.mpr
    ⟨circle_abelianFundamentalGroup, simplyConnected_abelianFundamentalGroup⟩

private theorem circleSphere_not_finiteFundamentalGroup : ¬FiniteFundamentalGroupSpace W :=
  fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

private theorem circleSphere_not_trivialFirstHomology : ¬TrivialFirstHomologySpace W := by
  intro h
  have : AbelianFundamentalGroupSpace W := circleSphere_abelianFundamentalGroup
  have : SimplyConnectedSpace W :=
    pathConnected_abelianFundamentalGroup_trivialFirstHomology_simplyConnected
  exact circleSphere_not_finiteFundamentalGroup simplyConnected_finiteFundamentalGroup

private theorem circleSphere_homogeneous : HomogeneousSpace W := by
  have : HomogeneousSpace Circle := topologicalGroup_homogeneous Circle
  have : HomogeneousSpace S² := PolishSpaces.sphere_homogeneous
  exact PolishSpaces.prod_homogeneous

/-- TBE-OP-4979 follows from the H-space obstruction by taking the two-sphere. -/
theorem solve4979 :
    CompactConnectedCwComplexesRowMUA2x018SimplyConnectedAndNotHSpace :=
  ⟨S², inferInstance, inferInstance, inferInstance, sphere_cwComplexSpace,
    sphere_obstruction, sphere_simplyConnected⟩

/-- TBE-OP-4982 follows from the H-space obstruction by taking the product with the circle. -/
theorem solve4982 :
    CompactConnectedCwComplexesRowMUA3x021AbelianFundamentalGroupAndNotFiniteH1F3BC7 :=
  ⟨W, inferInstance, circleSphere_abelianFundamentalGroup, inferInstance, inferInstance,
    circleSphere_cwComplexSpace, circleSphere_not_finiteFundamentalGroup,
    prod_not_admitsHSpaceStructure_of_right sphere_obstruction⟩

/-- TBE-OP-4985 follows from the H-space obstruction by taking the product with the circle. -/
theorem solve4985 :
    CompactConnectedCwComplexesRowMUA3x024AbelianFundamentalGroupAndNotHSpaceH4F6701 :=
  ⟨W, inferInstance, circleSphere_abelianFundamentalGroup, inferInstance, inferInstance,
    circleSphere_cwComplexSpace, prod_not_admitsHSpaceStructure_of_right sphere_obstruction,
    circleSphere_not_trivialFirstHomology⟩

/-- TBE-OP-4996 follows from the H-space obstruction by taking the product with the circle. -/
theorem solve4996 :
    CompactConnectedCwComplexesRowMUA3x035NotFiniteFundamentalGroupAndHomogenH8D8AF4 :=
  ⟨W, inferInstance,
    fun _ ↦ prod_not_admitsHSpaceStructure_of_right (X := Circle) sphere_obstruction
      admitsTopologicalGroupStructure_admitsHSpaceStructure,
    inferInstance, inferInstance, circleSphere_cwComplexSpace,
    circleSphere_not_finiteFundamentalGroup, circleSphere_homogeneous⟩

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
