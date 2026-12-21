/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicTelescope.Stages
public import TopologyByExample.Theorems.CompactVanishing
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.VectorRecognition
import TopologyByExample.Theorems.ProjectionTag
import TopologyByExample.Theorems.SparseTwin029

/-!
# Local and dimension properties of the telescope

The closed Euclidean model gives finite covering dimension. A finite
stage neighbourhood supplies the semilocal contraction and contains the
image of any given loop for sufficiently large height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DyadicTelescope

/-- The first two levels have different heights. -/
theorem nontrivial : Nontrivial Space := by
  let x := CWManifolds.euclSphereSouthPole 5
  refine ⟨level 0 x, level 1 x, fun h ↦ ?_⟩
  simpa using congrArg height h

/-- A closed subspace of a locally compact Hausdorff space is locally compact. -/
theorem locallyCompact : LocallyCompactSpace Space :=
  closed.isClosedEmbedding_subtypeVal.locallyCompactSpace

/-- Covering dimension is bounded by that of the ambient vector space. -/
theorem finiteDimensional : FiniteDimensionalSpace Space := by
  have : RealVectorTopologySpace (ℝ × E × E) :=
    ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩
  have : FiniteDimensionalSpace (ℝ × E × E) := VectorRecognition.finite_of_localCompact
  exact PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding closed.isClosedEmbedding_subtypeVal

/-- Local path connectedness passes through the quotient of the cylinders. -/
theorem locallyPathConnected : LocallyPathConnectedSpace Space := by
  have : CWComplexSpace S := CWManifolds.euclSphere_cwComplexSpace 5 (by decide)
  have := CWComplexes.cw_locallyPathConnected (X := S)
  have : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  exact quotient.locallyPathConnectedSpace

/-- Every pair of points is in a simply connected finite stage. -/
theorem pathConnected : PathConnectedSpace Space := by
  have := nontrivial
  refine ⟨inferInstance, fun x y ↦ ?_⟩
  obtain ⟨n, hn⟩ := bounded {x, y} (isCompact_singleton.insert x)
  have := stage_simple n
  exact (PathConnectedSpace.joined (⟨x, hn (by simp)⟩ : stage n) ⟨y, hn (by simp)⟩).map
    continuous_subtypeVal

/-- Compactness of a loop puts it inside a finite stage. -/
theorem simplyConnected : SimplyConnectedSpace Space := by
  have := pathConnected
  apply CompactVanishing.simply
  intro K hk
  obtain ⟨n, hn⟩ := bounded K hk
  exact ⟨stage n, hn, stage_simple n⟩

/-- Contract in a stage neighbourhood and then include that stage. -/
theorem semi : LocalHomotopy.SemiContractible Space := by
  intro x
  obtain ⟨n, hn⟩ := exists_nat_gt (height x)
  have h := stage_mem hn
  have : CWComplexSpace S := CWManifolds.euclSphere_cwComplexSpace 5 (by decide)
  have hs : LocalHomotopy.SemiContractible S :=
    LocalHomotopy.semi_of_lc CWComplexes.Lefschetz.cw_compact_locallyContractible
  obtain ⟨U, hu, hU⟩ := IndependentProjection.semiContractible_of_equiv (equiv n) hs
    ⟨x, mem_of_mem_nhds h⟩
  obtain ⟨V, hv, sub⟩ := (mem_nhds_subtype _ _ _).mp hu
  let f : C(↥(V ∩ stage n), U) :=
    ⟨fun y ↦ ⟨⟨y.val, y.property.2⟩, sub y.property.1⟩,
      (continuous_subtypeVal.subtype_mk _).subtype_mk _⟩
  let g : C(stage n, Space) := ⟨Subtype.val, continuous_subtypeVal⟩
  exact ⟨_, Filter.inter_mem hv h, (hU.comp_left f).comp_right g⟩

end TopologyByExample.DyadicTelescope
