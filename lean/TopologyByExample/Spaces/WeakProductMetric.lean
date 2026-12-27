/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductSwitch
public import Mathlib.Topology.MetricSpace.Gluing
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Compactness.SigmaCompact

/-!
# The metrizable factors and finite subproducts

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

variable {I G : Type} [TopologicalSpace G] [MetrizableSpace G]

theorem factor_metrizable : MetrizableSpace (Factor G) := by
  let := metrizableSpaceMetric G
  let := Metric.metricSpaceSum (X := G) (Y := Unit)
  infer_instance

omit [MetrizableSpace G] in
theorem factor_separable [SeparableSpace G] : SeparableSpace (Factor G) := inferInstance

omit [MetrizableSpace G] in
theorem factor_sigmaCompact [SigmaCompactSpace G] : SigmaCompactSpace (Factor G) := inferInstance

variable [One G] {L : Set I}

theorem mixed_metrizable [Countable I] : MetrizableSpace (Mixed G L) := by
  have := factor_metrizable (G := G)
  let := pseudoMetrizableSpaceUniformity (Factor G)
  have := pseudoMetrizableSpaceUniformity_countably_generated (Factor G)
  exact IsEmbedding.subtypeVal.metrizableSpace

theorem mixed_separable [Countable I] [SeparableSpace G] : SeparableSpace (Mixed G L) := by
  have := factor_metrizable (G := G)
  have := factor_separable (G := G)
  let := pseudoMetrizableSpaceUniformity (Factor G)
  have := pseudoMetrizableSpaceUniformity_countably_generated (Factor G)
  have := UniformSpace.secondCountable_of_separable (Factor G)
  infer_instance

omit [One G] in
theorem face_metrizable {Q : Set I} (hq : Q.Finite) :
    MetrizableSpace (Face (fun _ : I ↦ Factor G) Q) := by
  have := hq.to_subtype
  have := factor_metrizable (G := G)
  infer_instance

end Switch

end TopologyByExample.WeakProduct
