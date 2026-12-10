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
agents and by Lean.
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

private theorem exists_collapsed {Y Z : Type} [TopologicalSpace Y] [PolishSpace Y]
    [TotallyDisconnectedSpace Y] [TopologicalSpace Z] [PolishSpace Z]
    [TotallyDisconnectedSpace Z] (z : Z) (hz : ¬ DimAtMostOneSpace Z)
    {T : Set Y} (hT : IsClosed T) {b : Y} (hb : b ∉ T)
    (hit : ∀ U : Set Y, IsClopen U → U.Nonempty → (U ∩ T).Nonempty) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      PolishSpace X ∧ HasDispersionPoint X ∧ ¬ DimAtMostOneSpace X := by
  let : MetricSpace Y := completelyMetrizableMetric Y
  let : CompleteSpace Y := complete_completelyMetrizableMetric Y
  let : MetricSpace Z := completelyMetrizableMetric Z
  let : CompleteSpace Z := complete_completelyMetrizableMetric Z
  let S : Set (Y × Z) := Prod.fst ⁻¹' T
  obtain ⟨t, -, ht⟩ := hit univ isClopen_univ ⟨b, trivial⟩
  have hS : S.Nonempty := ⟨(t, z), ht⟩
  have hdisp : HasDispersionPoint (ClosedSetMetricCollapse.Space S) := by
    apply hasDispersionPoint_of_transversal S (hT.preimage continuous_fst) hS
    rintro U hU ⟨⟨y, w⟩, hy⟩
    have hslice : Continuous (fun x : Y ↦ (x, w)) := continuous_id.prodMk continuous_const
    obtain ⟨a, haU, haT⟩ := hit _ (hU.preimage hslice) ⟨y, hy⟩
    exact ⟨(a, w), haU, haT⟩
  have hpol : PolishSpace (ClosedSetMetricCollapse.Space S) := polishSpace S hS
  refine ⟨ClosedSetMetricCollapse.Space S, inferInstance, hpol, hdisp, fun h ↦ ?_⟩
  exact hz (PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding
    (closed_slice hT ⟨t, ht⟩ hb hS))

/-- Existence of a Polish space with a dispersion point and covering dimension greater than one. -/
public theorem exists_space :
    ∃ (X : Type) (_ : TopologicalSpace X),
      PolishSpace X ∧ HasDispersionPoint X ∧ ¬ DimAtMostOneSpace X := by
  let := rswSpace_completelyMetrizable
  let := rswSpace_totallyDisconnected
  obtain ⟨z, _⟩ := rswSpace_hasIsolatedPoint.exists_isOpen_singleton
  exact exists_collapsed z rswSpace_not_dimAtMostOne
    ClopenTransversalSeed.isCompact_transversal.isClosed
    ClopenTransversalSeed.boundary_notMem_transversal fun _ ↦
      ClopenTransversalSeed.clopen_meets_transversal

/-- The Polish space obtained by collapsing `T × RSWSpace` to a point in
`ClopenTransversalSeed.Space × RSWSpace`, where `T` is a compact clopen transversal. -/
public noncomputable abbrev Space : Type := exists_space.choose

/-- Topology on `Space`. -/
public noncomputable instance : TopologicalSpace Space := exists_space.choose_spec.choose

/-- `Space` is Polish. -/
public theorem polishSpace_space : PolishSpace Space := exists_space.choose_spec.choose_spec.1

/-- `Space` is separable. -/
public theorem separableSpace : SeparableSpace Space :=
  let := polishSpace_space; inferInstance

/-- `Space` is completely metrizable. -/
public theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Space :=
  let := polishSpace_space; inferInstance

/-- `Space` has a dispersion point. -/
public theorem hasDispersionPoint : HasDispersionPoint Space :=
  exists_space.choose_spec.choose_spec.2.1

/-- `Space` has covering dimension greater than one. -/
public theorem not_dimAtMostOneSpace : ¬ DimAtMostOneSpace Space :=
  exists_space.choose_spec.choose_spec.2.2

end TopologyByExample.Spaces.HighDimDispersionPolishSpace
