/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
public import TopologyByExample.Spaces.ClopenTransversalSeed
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.DispersionPoint

/-!
# TBE-OP-5471: Polish space with a dispersion point and not finite-dimensional

We prove
`FrontierMined.PolishSpacesRowMUA2x120HasDispersionPointAndNotFiniteDimensional`
following `TopologyByExample.Spaces.HighDimDispersionPolishSpace`: collapsing `T × RSWSpace` to a
point inside `ClopenTransversalSeed.Space × RSWSpace` (where `T` is a compact clopen transversal)
yields a Polish space with a dispersion point containing a closed copy of `RSWSpace`, hence not
finite-dimensional.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5471

open Set Metric Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.RSWPol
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
    [TotallyDisconnectedSpace Z] (z : Z) (hz : ¬FiniteDimensionalSpace Z)
    {T : Set Y} (hT : IsClosed T) {b : Y} (hb : b ∉ T)
    (hit : ∀ U : Set Y, IsClopen U → U.Nonempty → (U ∩ T).Nonempty) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsCompletelyMetrizableSpace X ∧ ¬FiniteDimensionalSpace X ∧
        HasDispersionPoint X ∧ SeparableSpace X := by
  let _ : MetricSpace Y := completelyMetrizableMetric Y
  let _ : CompleteSpace Y := complete_completelyMetrizableMetric Y
  let _ : MetricSpace Z := completelyMetrizableMetric Z
  let _ : CompleteSpace Z := complete_completelyMetrizableMetric Z
  let S : Set (Y × Z) := Prod.fst ⁻¹' T
  obtain ⟨t, -, ht⟩ := hit univ isClopen_univ ⟨b, trivial⟩
  have hS : S.Nonempty := ⟨(t, z), ht⟩
  have hdisp : HasDispersionPoint (ClosedSetMetricCollapse.Space S) := by
    apply hasDispersionPoint_of_transversal S (hT.preimage continuous_fst) hS
    rintro U hU ⟨⟨y, w⟩, hy⟩
    have hslice : Continuous (fun x : Y ↦ (x, w)) := continuous_id.prodMk continuous_const
    obtain ⟨a, haU, haT⟩ := hit _ (hU.preimage hslice) ⟨y, hy⟩
    exact ⟨(a, w), haU, haT⟩
  have _ : PolishSpace (ClosedSetMetricCollapse.Space S) := polishSpace S hS
  refine ⟨ClosedSetMetricCollapse.Space S, inferInstance, inferInstance, fun _ ↦ ?_,
    hdisp, inferInstance⟩
  exact hz (finiteDimensional_of_isClosedEmbedding (closed_slice hT ⟨t, ht⟩ hb hS))

/-- TBE-OP-5471: collapsing `T × RSWSpace` in `ClopenTransversalSeed.Space × RSWSpace` gives an
infinite-dimensional Polish space with a dispersion point. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA2x120HasDispersionPointAndNotFiniteDimensional := by
  have _ := rswSpace_completelyMetrizable
  have _ := rswSpace_totallyDisconnected
  obtain ⟨z, _⟩ := rswSpace_hasIsolatedPoint.exists_isOpen_singleton
  exact exists_collapsed z rswSpace_not_finiteDimensional
    ClopenTransversalSeed.isCompact_transversal.isClosed
    ClopenTransversalSeed.boundary_notMem_transversal fun _ ↦
      ClopenTransversalSeed.clopen_meets_transversal

end TopologyByExample.OpenProblems.Solutions.TbeOp5471
