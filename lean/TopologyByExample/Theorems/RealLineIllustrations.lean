/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundedMetricExamples
public import TopologyByExample.Theorems.CompressedMetricExamples
public import TopologyByExample.Theorems.HarmonicSequenceIllustrations
public import TopologyByExample.Theorems.RealSubspaceEmbeddings
public import TopologyByExample.Theorems.RealIntervalOperations

/-!
# Exact statements for the real-line illustrations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.BookIllustrations

/-- Infinite accumulation without condensation in the reciprocal-interval union. -/
theorem reciprocal_accumulation :
    AccPt (0 : ℝ) (𝓟 ReciprocalSubsets.intervalUnion) ∧
    (∀ U ∈ 𝓝 (0 : ℝ), (U ∩ ReciprocalSubsets.intervalUnion).Infinite) ∧
    ∃ U ∈ 𝓝 (0 : ℝ), (U ∩ ReciprocalSubsets.intervalUnion).Countable :=
  ⟨BookReciprocals.accPt_intervalUnion, fun _ h ↦ BookReciprocals.infinite_intervalUnion_in_nhds h,
    BookReciprocals.countable_intervalUnion_in_some_nhds⟩

/-- The reciprocal sequence is Cauchy without a cluster point in its own subspace. -/
theorem reciprocal_sequence :
    CauchySeq BookReciprocals.sequence ∧
    (∀ x, ¬MapClusterPt x atTop BookReciprocals.sequence) ∧
    ¬CompleteSpace ReciprocalSubsets.reciprocalSet :=
  ⟨BookReciprocals.cauchySeq_sequence, BookReciprocals.not_mapClusterPt_sequence,
    BookReciprocals.not_completeSpace_reciprocal⟩

/-- A continuous bijection between a discrete set and the convergent sequence. -/
theorem harmonic_bijection :
    Function.Bijective BookConvergentSequence.enumeration ∧
    Continuous BookConvergentSequence.enumeration ∧ IsEmpty (ℕ ≃ₜ FortSpaces.harmonicSet) :=
  ⟨BookConvergentSequence.enumeration_bijective, BookConvergentSequence.continuous_enumeration,
    BookConvergentSequence.not_homeomorphic⟩

/-- The specific even-reciprocal witness to failure of extremal disconnectedness. -/
theorem even_reciprocals :
    IsOpen (range BookConvergentSequence.evenPoint) ∧
    closure (range BookConvergentSequence.evenPoint) =
      insert BookConvergentSequence.zeroPoint (range BookConvergentSequence.evenPoint) ∧
    ¬IsOpen (closure (range BookConvergentSequence.evenPoint)) :=
  ⟨BookConvergentSequence.isOpen_range_evenPoint, BookConvergentSequence.closure_evenPoint,
    BookConvergentSequence.not_isOpen_closure_evenPoint⟩

/-- The alternating enumeration has zero as a cluster point but not as a limit. -/
theorem alternating_sequence :
    range BookReciprocals.alternating = AlternatingReciprocals.subset ∧
    AccPt (0 : ℝ) (𝓟 (range BookReciprocals.alternating)) ∧
    (∀ U ∈ 𝓝 (0 : ℝ), (U ∩ range BookReciprocals.alternating).Infinite) ∧
    MapClusterPt (0 : ℝ) atTop BookReciprocals.alternating ∧
    ¬Tendsto BookReciprocals.alternating atTop (𝓝 (0 : ℝ)) :=
  ⟨BookReciprocals.range_alternating, BookReciprocals.accPt_alternating_range,
    fun _ h ↦ BookReciprocals.infinite_alternating_in_nhds h,
    BookReciprocals.alternating_cluster_zero,
    BookReciprocals.alternating_not_tendsto_zero⟩

/-- The shrinking intervals and the failure of interior to preserve countable intersections. -/
theorem shrinking_intervals :
    (∀ n, Nonempty (BookIntervals.shrinking n ≃ₜ ℝ)) ∧
    (⋂ n, BookIntervals.shrinking n) = {1} ∧
    interior (⋂ n, BookIntervals.shrinking n) = ∅ ∧
    (⋂ n, interior (BookIntervals.shrinking n)) = {1} :=
  ⟨fun n ↦ ⟨BookIntervals.shrinkingHomeomorph n⟩, BookIntervals.iInter_shrinking,
    BookIntervals.interior_iInter_shrinking, BookIntervals.iInter_interior_shrinking⟩

/-- A union of two regular open intervals need not be regular open. -/
theorem regular_open_union :
    interior (closure BookIntervals.leftOpen) = BookIntervals.leftOpen ∧
    interior (closure BookIntervals.rightOpen) = BookIntervals.rightOpen ∧
    PuncturedInterval.subset ≠ interior (closure PuncturedInterval.subset) :=
  ⟨BookIntervals.component_interiors_closures.1, BookIntervals.component_interiors_closures.2,
    BookIntervals.punctured_ne_interior_closure⟩

/-- Regular closed intervals and their intersection and interior-of-union comparisons. -/
theorem adjoining_closed_intervals :
    closure (interior (Icc (0 : ℝ) (1 / 2))) = Icc 0 (1 / 2) ∧
    closure (interior (Icc (1 / 2 : ℝ) 1)) = Icc (1 / 2) 1 ∧
    Icc (0 : ℝ) (1 / 2) ∩ Icc (1 / 2) 1 = {1 / 2} ∧
    closure (interior ({1 / 2} : Set ℝ)) ≠ {1 / 2} ∧
    interior (Icc (0 : ℝ) (1 / 2)) ∪ interior (Icc (1 / 2) 1) = PuncturedInterval.subset ∧
    interior (Icc (0 : ℝ) (1 / 2) ∪ Icc (1 / 2) 1) = Ioo 0 1 :=
  ⟨BookIntervals.component_closures_interiors.1, BookIntervals.component_closures_interiors.2,
    BookIntervals.closed_intersection, BookIntervals.singleton_not_regularClosed,
    BookIntervals.interiors_union, BookIntervals.interior_union⟩

/-- Mutual embeddings do not imply homeomorphism, even for two real intervals. -/
theorem mutual_interval_embeddings :
    IsEmbedding BookEmbeddings.openToClosed ∧ IsEmbedding BookEmbeddings.closedToOpen ∧
    range (fun x ↦ (BookEmbeddings.closedToOpen x).val) = Icc (1 / 4 : ℝ) (3 / 4) ∧
    IsEmpty (Ioo (0 : ℝ) 1 ≃ₜ Icc (0 : ℝ) 1) :=
  ⟨BookEmbeddings.isEmbedding_openToClosed, BookEmbeddings.isEmbedding_closedToOpen,
    BookEmbeddings.range_closedToOpen_val, BookEmbeddings.not_homeomorphic_intervals⟩

/-- An ordinary complete and a reciprocal incomplete metric with the same discrete topology. -/
theorem reciprocal_metric :
    (∀ n m, BookReciprocals.reciprocalMetric.dist n m =
      |(n : ℝ) - m| / (((n : ℝ) + 1) * ((m : ℝ) + 1))) ∧
    BookReciprocals.reciprocalMetric.toUniformSpace.toTopologicalSpace =
      (inferInstance : TopologicalSpace ℕ) ∧
    ¬@CompleteSpace ℕ BookReciprocals.reciprocalMetric.toUniformSpace ∧ CompleteSpace ℕ ∧
    @CauchySeq ℕ ℕ BookReciprocals.reciprocalMetric.toUniformSpace inferInstance (fun n ↦ n) :=
  ⟨BookReciprocals.reciprocalMetric_dist, BookReciprocals.reciprocalMetric_topology,
    BookReciprocals.reciprocalMetric_not_complete, BookReciprocals.ordinaryMetric_complete,
    BookReciprocals.reciprocalMetric_cauchy⟩

/-- The closure of a capped open ball differs from the corresponding closed ball. -/
theorem capped_balls :
    @Metric.ball ℝ (BoundedMetrics.cappedMetric ℝ).toPseudoMetricSpace 0 1 = Ioo (-1) 1 ∧
    closure (@Metric.ball ℝ (BoundedMetrics.cappedMetric ℝ).toPseudoMetricSpace 0 1) =
      Icc (-1) 1 ∧
    @Metric.closedBall ℝ (BoundedMetrics.cappedMetric ℝ).toPseudoMetricSpace 0 1 = univ :=
  ⟨BoundedMetrics.real_capped_unit_ball, BoundedMetrics.real_closure_capped_unit_ball,
    BoundedMetrics.real_capped_unit_closedBall⟩

/-- The exact topology and distances of every fractional iteration. -/
theorem iterated_metrics (X : Type*) [MetricSpace X] (n : ℕ) :
    (BoundedMetrics.iteratedMetric X n).toUniformSpace.toTopologicalSpace =
      (inferInstance : TopologicalSpace X) ∧
    (∀ x y : X, (BoundedMetrics.iteratedMetric X n).dist x y =
      dist x y / (1 + (n : ℝ) * dist x y)) ∧
    ∀ x y : X, (BoundedMetrics.iteratedMetric X (n + 1)).dist x y < 1 :=
  ⟨BoundedMetrics.iteratedMetric_topology X n, BoundedMetrics.iteratedMetric_dist X n,
    BoundedMetrics.iteratedMetric_dist_lt_one X n⟩

/-- The compressed real metric's explicit Cauchy sequence and distance comparison. -/
theorem compressed_sequence :
    (∀ x y : ℝ, CompressedRealMetric.metric.dist x y ≤ dist x y) ∧
    @CauchySeq ℝ ℕ CompressedRealMetric.metric.toUniformSpace inferInstance
      (fun n ↦ (n : ℝ)) ∧
    ∀ x : ℝ, ¬MapClusterPt x atTop (fun n : ℕ ↦ (n : ℝ)) :=
  ⟨CompressedRealMetric.metric_dist_le, CompressedRealMetric.metric_cauchy_nat,
    CompressedRealMetric.metric_nat_not_mapClusterPt⟩

end TopologyByExample.BookIllustrations
