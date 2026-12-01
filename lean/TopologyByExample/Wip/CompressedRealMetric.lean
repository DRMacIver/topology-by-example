/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Interval.Set.IsoIoo
public import Mathlib.Topology.Order.DenselyOrdered
public import Mathlib.Topology.Order.MonotoneContinuity
public import Mathlib.Topology.MetricSpace.Isometry
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Tactic.NormNum

/-!
# The bounded incomplete metric on the real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.CompressedRealMetric

/-- The real line identified with the bounded open interval by fractional compression. -/
def intervalHomeomorph : ℝ ≃ₜ Ioo (-1 : ℝ) 1 := (orderIsoIooNegOneOne ℝ).toHomeomorph

/-- The compression map into the real line. -/
def compress (x : ℝ) : ℝ := (intervalHomeomorph x).val

/-- The precise formula of the compression map. -/
theorem compress_eq (x : ℝ) : compress x = x / (1 + |x|) := by
  unfold compress intervalHomeomorph orderIsoIooNegOneOne
  rfl

/-- Compression is a topological embedding. -/
theorem isEmbedding_compress : IsEmbedding compress :=
  IsEmbedding.subtypeVal.comp intervalHomeomorph.isEmbedding

/-- Compression is injective. -/
theorem compress_injective : Function.Injective compress := isEmbedding_compress.injective

/-- The image of compression is exactly the open unit interval. -/
theorem range_compress : range compress = Ioo (-1 : ℝ) 1 := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩
    exact (intervalHomeomorph y).property
  · intro hx
    obtain ⟨y, hy⟩ := intervalHomeomorph.surjective ⟨x, hx⟩
    exact ⟨y, congrArg Subtype.val hy⟩

/-- Pull back the ordinary distance along compression, retaining the usual real topology. -/
@[instance_reducible]
def metric : MetricSpace ℝ :=
  (MetricSpace.induced compress compress_injective inferInstance).replaceTopology
    isEmbedding_compress.isInducing.eq_induced

/-- The metric has the exact distance formula from the bounded-real construction. -/
theorem metric_dist (x y : ℝ) :
    metric.dist x y = |x / (1 + |x|) - y / (1 + |y|)| := by
  change dist (compress x) (compress y) = _
  rw [Real.dist_eq, compress_eq, compress_eq]

/-- This new metric induces the usual topology on the real line. -/
theorem metric_topology : metric.toUniformSpace.toTopologicalSpace =
    (inferInstance : TopologicalSpace ℝ) := rfl

/-- The identity is a homeomorphism from the compressed metric to the usual real line. -/
def identityHomeomorph :
    @Homeomorph ℝ ℝ metric.toUniformSpace.toTopologicalSpace inferInstance := Homeomorph.refl ℝ

/-- Compression is an isometry for the new metric. -/
theorem isometry_compress :
    @Isometry ℝ ℝ metric.toPseudoMetricSpace.toPseudoEMetricSpace
      inferInstance compress := by
  apply (@isometry_iff_dist_eq ℝ ℝ metric.toPseudoMetricSpace inferInstance compress).mpr
  intro x y
  rfl

/-- The compressed real metric is incomplete. -/
theorem not_completeSpace : ¬ @CompleteSpace ℝ metric.toUniformSpace := by
  intro h
  have hc : IsClosed (range compress) :=
    (@Isometry.isClosedEmbedding ℝ ℝ (letI := metric; inferInstance) h
      inferInstance compress isometry_compress).isClosed_range
  rw [range_compress, isClosed_Ioo_iff] at hc
  norm_num at hc

/-- Exact formula, topology identification, and incompleteness of the compressed metric. -/
theorem metric_spec :
    (∀ x y : ℝ, metric.dist x y = |x / (1 + |x|) - y / (1 + |y|)|) ∧
    metric.toUniformSpace.toTopologicalSpace = (inferInstance : TopologicalSpace ℝ) ∧
    ¬ @CompleteSpace ℝ metric.toUniformSpace :=
  ⟨metric_dist, metric_topology, not_completeSpace⟩

end TopologyByExample.CompressedRealMetric
