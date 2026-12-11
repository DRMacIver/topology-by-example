/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.ClopenTransversalSeed
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Spaces.ClopenTransversalSeed
import TopologyByExample.Spaces.RSWPol
import TopologyByExample.Theorems.ClosedSetMetricCollapse

/-!
# TBE-OP-4922: a Polish space with a dispersion point and covering dimension above one

We disprove `FrontierMined.ImplicationPolishDispersionPointDimAtMostOne`. Let `Y` be a totally
disconnected Polish space with a compact set `T`, not all of `Y`, meeting every nonempty clopen
set, and let `Z` be the Rubin–Schori–Walsh–Pol space (totally disconnected, Polish, of covering
dimension greater than one). Identifying `T × Z` to a point `a` in `Y × Z`, with the collapsed
metric, gives a Polish space in which every nonempty clopen set contains `a` (so it is
connected) and whose complement of `a` is a subspace of `Y × Z` (so it is totally
disconnected): `a` is a dispersion point. For `b ∉ T` the slice `{b} × Z` survives as a closed
copy of `Z`, so the covering dimension is not at most one.

The construction was proposed by OpenAI's Codex; no published source recording this answer was
found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean. Codex (OpenAI's AI model), working under the direction of David R. MacIver,
revised the exported space to expose the metric collapse and its closed Rubin–Schori–Walsh–Pol
subspace.
-/
open Set Metric Topology TopologicalSpace

namespace TopologyByExample.Spaces.HighDimDispersionPolishSpace

open ClosedSetMetricCollapse

private theorem closed_slice {Y Z : Type} [MetricSpace Y] [MetricSpace Z] [CompleteSpace Z]
    {T : Set Y} (hT : IsClosed T) (ht : T.Nonempty) {b : Y} (hb : b ∉ T)
    (hS : (Prod.fst ⁻¹' T : Set (Y × Z)).Nonempty) :
    IsClosedEmbedding (fun z : Z ↦ mk (Prod.fst ⁻¹' T) (b, z)) := by
  let S : Set (Y × Z) := Prod.fst ⁻¹' T
  have hr := (hT.notMem_iff_infDist_pos ht).mp hb
  have hl (z : Z) : infDist b T ≤ infDist (b, z) S := by
    apply (le_infDist hS).mpr
    intro y hy
    exact (infDist_le_dist_of_mem (show y.1 ∈ T from hy)).trans (le_max_left _ _)
  apply IsUniformEmbedding.isClosedEmbedding
  apply Metric.isUniformEmbedding_iff'.mpr
  constructor
  · intro ε hε
    refine ⟨ε, hε, fun {z w} h ↦ ?_⟩
    rw [dist_mk]
    apply min_lt_of_left_lt
    simpa [Prod.dist_eq] using h
  · intro ε hε
    refine ⟨min ε (infDist b T), lt_min hε hr, fun {z w} h ↦ ?_⟩
    have hd := dist_lt_of_mk_dist_lt S (x := (b, z)) (y := (b, w))
      (h.trans_le (min_le_min_left ε (hl z)))
    simpa [Prod.dist_eq] using hd

local instance : IsCompletelyMetrizableSpace RSWSpace := rswSpace_completelyMetrizable
local instance : TotallyDisconnectedSpace RSWSpace := rswSpace_totallyDisconnected

/-- The complete metric used on the clopen-transversal seed. -/
@[expose, instance_reducible] public noncomputable def seedMetric :
    MetricSpace ClopenTransversalSeed.Space := completelyMetrizableMetric _

/-- The complete metric used on the Rubin–Schori–Walsh–Pol factor. -/
@[expose, instance_reducible] public noncomputable def rswMetric : MetricSpace RSWSpace :=
  @completelyMetrizableMetric RSWSpace _ rswSpace_completelyMetrizable

attribute [local instance high] seedMetric rswMetric

noncomputable local instance (priority := high) : UniformSpace ClopenTransversalSeed.Space :=
  seedMetric.toUniformSpace

noncomputable local instance (priority := high) : UniformSpace RSWSpace :=
  rswMetric.toUniformSpace

local instance : CompleteSpace ClopenTransversalSeed.Space :=
  complete_completelyMetrizableMetric _

local instance : CompleteSpace RSWSpace := complete_completelyMetrizableMetric _

/-- The product of the clopen transversal with the Rubin–Schori–Walsh–Pol factor. -/
@[expose] public noncomputable def collapsedSet : Set (ClopenTransversalSeed.Space × RSWSpace) :=
  Prod.fst ⁻¹' ClopenTransversalSeed.transversal

private theorem collapsedSet_nonempty : collapsedSet.Nonempty := by
  obtain ⟨t, -, ht⟩ := ClopenTransversalSeed.clopen_meets_transversal isClopen_univ
    ⟨ClopenTransversalSeed.pointOutsideTransversal, mem_univ _⟩
  obtain ⟨z, _⟩ := rswSpace_hasIsolatedPoint.exists_isOpen_singleton
  exact ⟨(t, z), ht⟩

/-- The Polish space obtained by collapsing `T × RSWSpace` to a point in
`ClopenTransversalSeed.Space × RSWSpace`, where `T` is a compact clopen transversal. -/
@[expose] public noncomputable def Space : Type :=
  @ClosedSetMetricCollapse.Space _ (@Prod.metricSpaceMax _ _ seedMetric rswMetric) collapsedSet

/-- The topology induced by the collapsed metric. -/
@[expose, instance_reducible] public noncomputable def spaceTopology : TopologicalSpace Space :=
  (inferInstance : MetricSpace (ClosedSetMetricCollapse.Space collapsedSet)).toPseudoMetricSpace
    |>.toUniformSpace.toTopologicalSpace

/-- Topology on `Space`. -/
public noncomputable instance : TopologicalSpace Space := spaceTopology

/-- The copy of the Rubin–Schori–Walsh–Pol space over a boundary port outside the transversal. -/
@[expose] public noncomputable def rswEmbedding (z : RSWSpace) : Space :=
  @ClosedSetMetricCollapse.mk _ (@Prod.metricSpaceMax _ _ seedMetric rswMetric) collapsedSet
    (ClopenTransversalSeed.pointOutsideTransversal, z)

private theorem transversal_nonempty : ClopenTransversalSeed.transversal.Nonempty := by
  obtain ⟨⟨t, _⟩, ht⟩ := collapsedSet_nonempty
  exact ⟨t, ht⟩

/-- The surviving copy of the Rubin–Schori–Walsh–Pol space is closed. -/
public theorem isClosedEmbedding_rswEmbedding : IsClosedEmbedding rswEmbedding :=
  closed_slice ClopenTransversalSeed.isCompact_transversal.isClosed transversal_nonempty
    ClopenTransversalSeed.pointOutsideTransversal_notMem collapsedSet_nonempty

/-- `Space` is Polish. -/
public theorem polishSpace_space : PolishSpace Space := polishSpace _ collapsedSet_nonempty

/-- `Space` is separable. -/
public theorem separableSpace : SeparableSpace Space :=
  let := polishSpace_space; inferInstance

/-- `Space` is completely metrizable. -/
public theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Space :=
  let := polishSpace_space; inferInstance

/-- `Space` has a dispersion point. -/
public theorem hasDispersionPoint : HasDispersionPoint Space := by
  change HasDispersionPoint (ClosedSetMetricCollapse.Space collapsedSet)
  apply hasDispersionPoint_of_transversal collapsedSet
    (ClopenTransversalSeed.isCompact_transversal.isClosed.preimage continuous_fst)
    collapsedSet_nonempty
  rintro U hU ⟨⟨y, w⟩, hy⟩
  have hslice : Continuous (fun x : ClopenTransversalSeed.Space ↦ (x, w)) :=
    continuous_id.prodMk continuous_const
  obtain ⟨a, haU, haT⟩ :=
    ClopenTransversalSeed.clopen_meets_transversal (hU.preimage hslice) ⟨y, hy⟩
  exact ⟨(a, w), haU, haT⟩

/-- `Space` has covering dimension greater than one. -/
public theorem not_dimAtMostOneSpace : ¬ DimAtMostOneSpace Space :=
  fun h ↦
    letI := h
    rswSpace_not_dimAtMostOne
      (PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding isClosedEmbedding_rswEmbedding)

/-- Existence of a Polish space with a dispersion point and covering dimension greater than one. -/
public theorem exists_space :
    ∃ (X : Type) (_ : TopologicalSpace X),
      PolishSpace X ∧ HasDispersionPoint X ∧ ¬ DimAtMostOneSpace X :=
  ⟨Space, inferInstance, polishSpace_space, hasDispersionPoint, not_dimAtMostOneSpace⟩

end TopologyByExample.Spaces.HighDimDispersionPolishSpace
