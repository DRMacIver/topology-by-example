/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# Uniform estimates in compatible metrics

A compact product can carry its product uniformity and a separately chosen
compatible metric. Stating the estimate for metric spaces keeps the distance
bounds valid for either presentation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.ConeSquare

/-- Heine–Cantor with the bound expressed in the chosen metrics. -/
theorem uniform_error {X Y : Type*} [MetricSpace X] [MetricSpace Y] [CompactSpace X]
    {f : X → Y} (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ ⦃x y : X⦄, dist x y < δ → dist (f x) (f y) < ε :=
  Metric.uniformContinuous_iff.mp (CompactSpace.uniformContinuous_of_continuous hf) ε hε

end TopologyByExample.ConeSquare
