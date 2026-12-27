/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoxNormality.Closed
public import TopologyByExample.Theorems.Morita.Hurewicz
public import Mathlib.Topology.MetricSpace.Polish

/-!
# A necessary condition on the completely metrizable factor

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BoxNormality

open Set Topology TopologicalSpace

variable {T Y : Type*} [TopologicalSpace T] [TopologicalSpace Y] [T2Space T] [SequentialSpace T]

/-- With a nondiscrete sequential Hausdorff space as box factor,
a completely metrizable partner must be σ-locally compact. -/
theorem sigma_locally_compact [IsCompletelyMetrizableSpace Y]
    (hd : ¬ DiscreteTopology T) (h : NormalSpace (Y × Power T)) :
    Morita.IsSigmaLocallyCompact Y := by
  let _ := upgradeIsCompletelyMetrizable Y
  apply Morita.isSigmaLocallyCompact_of_forall_not_isClosedEmbedding
  intro f hf
  exact hd (discrete (hf.prodMap IsClosedEmbedding.id).normalSpace)

/-- A Polish space with normal product with such a box power
must be σ-compact. -/
theorem sigma_compact [PolishSpace Y] (hd : ¬ DiscreteTopology T)
    (h : NormalSpace (Y × Power T)) : SigmaCompactSpace Y := by
  obtain ⟨F, hf, he⟩ := sigma_locally_compact hd h
  refine ⟨he ▸ isSigmaCompact_iUnion F fun n ↦ isSigmaCompact_iff_sigmaCompactSpace.mpr ?_⟩
  have := (hf n).2
  infer_instance

end TopologyByExample.BoxNormality
