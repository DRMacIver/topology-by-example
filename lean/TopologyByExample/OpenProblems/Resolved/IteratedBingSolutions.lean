/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.CompactParacompactTransfers
import TopologyByExample.Theorems.SubmetrizableCccCard
import TopologyByExample.Theorems.UniformConeFixedPoint
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Theorems.OrdinalExamples
import TopologyByExample.Theorems.SparseTwin024
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.UltranormalAndRealcompact
import TopologyByExample.Spaces.IteratedBingSize

/-!
# The iterated Bing space and its cone

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open TopologyByExample.IteratedBing

namespace TopologyByExample.OpenProblems.Resolved.IteratedBingSolutions

/-- A perfectly normal space with the countable chain condition which is not fully T₄. -/
theorem tbe_op_7003 : FrontierMined.Curated100Frontier7003 := by
  refine ⟨Space, inferInstance, ccc, inferInstance, fun h ↦ ?_⟩
  have : StronglyCollectionwiseNormalSpace Space := strongCollectionwise_of_fullyT4
  have : CollectionwiseNormalSpace Space := collectionwise_of_strongCollectionwise
  have : CollectionwiseHausdorffSpace Space := collectionwiseHausdorff_of_collectionwise
  exact not_countableExtent_of_exists_closed_discrete_continuum_le closed_discrete_continuum
    (countableExtent_of_collectionwiseHausdorff ccc)

/-- Perfect normality and the countable chain condition allow weight above the continuum. -/
theorem tbe_op_8740 : FrontierMined.Curated100Frontier8740 :=
  ⟨Space, inferInstance, ccc, inferInstance, fun h ↦ not_cardinality_at_most h.mk_le_two_power⟩

/-- The example is finite-dimensional despite the uncountable closed discrete set. -/
theorem tbe_op_11330 : FrontierMined.RankedTriple0329 := by
  have : UltranormalSpace Space := ultranormal
  have : DimAtMostOneSpace Space := dimAtMostOne_of_ultranormal
  exact ⟨Space, inferInstance, ccc,
    not_countableExtent_of_exists_closed_discrete_continuum_le closed_discrete_continuum,
    ⟨1, DimAtMostOneSpace.out⟩⟩

/-- Weak infinite dimensionality and the weak Lindelöf property allow uncountable extent. -/
theorem tbe_op_11364 : FrontierMined.RankedTriple0501 := by
  have : UltranormalSpace Space := ultranormal
  exact ⟨Space, inferInstance,
    not_countableExtent_of_exists_closed_discrete_continuum_le closed_discrete_continuum,
    SatV3.weaklyInfiniteDimensional_of_ultranormal, WeaklyLindelofSpace.of_ccc ccc⟩

/-- The cone has the fixed-point property and is too large to be submetrizable. -/
theorem tbe_op_11115 : FrontierMined.Curated100Frontier11115 := by
  have : TotallySeparatedSpace Space := by
    refine totallySeparatedSpace_iff_exists_isClopen.mpr fun x y hxy ↦ ?_
    obtain ⟨U, hu, hx, hy⟩ := clopen_separator (isClosed_singleton (x := x))
      (isClosed_singleton (x := y)) (Set.disjoint_singleton.mpr hxy)
    exact ⟨U, hu, hx rfl, hy rfl⟩
  refine ⟨UniformCone Space, inferInstance, UniformCone.fixedPointProperty,
    UniformCone.perfectlyNormalSpace_iff.mpr inferInstance, fun h ↦ ?_⟩
  apply not_cardinality_at_most
  exact (Cardinal.mk_le_of_injective UniformCone.isClosedEmbedding_base.injective).trans
    (cardinal_le_two_pow_continuum_of_ccc_submetrizable
      (CompactHausdorff.uniformCone_ccc_iff.mpr ccc))

end TopologyByExample.OpenProblems.Resolved.IteratedBingSolutions
