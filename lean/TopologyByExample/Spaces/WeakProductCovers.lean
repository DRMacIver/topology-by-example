/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductMetric
public import TopologyByExample.Theorems.WeakProductGameCriteria
public import TopologyByExample.Theorems.WeakProductParacompact
public import TopologyByExample.Theorems.WeakProductCompactLevels
public import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Covering and game properties for mixed weak powers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

variable {I G : Type} [One G] {L : Set I} [TopologicalSpace G] [MetrizableSpace G]

theorem tychonoff : CompletelyRegularSpace (Mixed G L) ∧ T2Space (Mixed G L) := by
  have := factor_metrizable (G := G)
  exact ⟨inferInstance, inferInstance⟩

theorem paracompact : ParacompactSpace (Mixed G L) := by
  have := factor_metrizable (G := G)
  apply Covers.paracompact_iff.mpr
  intro Q hq
  have := face_metrizable (G := G) hq
  let := metrizableSpaceMetric (Face (fun _ : I ↦ Factor G) Q)
  infer_instance

theorem proximal : ProximalSpace (Mixed G L) := by
  have := factor_metrizable (G := G)
  exact Games.proximal_iff.mpr fun i ↦ ProximalSpace.of_pseudometrizable

theorem wGroup : EmbedsInWGroup (Mixed G L) := by
  have := factor_metrizable (G := G)
  exact Games.wGroup_iff.mpr fun i ↦ PointGames.pseudometrizable_group

theorem sigmaCompact [SigmaCompactSpace G] : SigmaCompactSpace (Mixed G L) := by
  have := factor_metrizable (G := G)
  exact sigmaCompact_iff.mpr fun i ↦ factor_sigmaCompact

end Switch

end TopologyByExample.WeakProduct
