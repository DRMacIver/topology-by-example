/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiPolish
public import TopologyByExample.Theorems.QuasiStrategy
public import TopologyByExample.Theorems.CompletelyBaire
public import TopologyByExample.Theorems.LeafBundle023
import all TopologyByExample.Theorems.PointGames
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Comparison with classical completeness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace ConvergentlyStronglyChoquetSpace

/-- Forget convergence and retain a point in the intersection. -/
theorem stronglyChoquet (h : ConvergentlyStronglyChoquetSpace X) :
    StronglyChoquetSpace X := by
  obtain ⟨V, hv, hw⟩ := h
  refine ⟨V, hv, fun p hp hr ↦ ?_⟩
  obtain ⟨x, hx, _⟩ := hw p hp hr
  exact ⟨x, hx⟩

/-- Closed subspaces inherit a winning strategy and hence are Baire. -/
theorem completelyBaire (h : ConvergentlyStronglyChoquetSpace X) :
    CompletelyBaire X := by
  intro F hF
  have := (h.isClosed hF).stronglyChoquet
  exact StronglyChoquetSpace.baire

/-- In metrizable spaces a winning strategy can be made convergent. -/
theorem metrizable_iff [MetrizableSpace X] :
    ConvergentlyStronglyChoquetSpace X ↔ StronglyChoquetSpace X := by
  refine ⟨stronglyChoquet, fun h ↦ ?_⟩
  have : IsCompletelyMetrizableSpace X := StronglyChoquetSpace.completeMetric
  exact CompletelyQuasiMetrizableSpace.of_completelyMetrizable.convergentlyStronglyChoquet

end ConvergentlyStronglyChoquetSpace

/-- On metrizable spaces Smyth completeness recovers complete metrizability. -/
theorem CompletelyQuasiMetrizableSpace.metrizable_iff [MetrizableSpace X] :
    CompletelyQuasiMetrizableSpace X ↔ IsCompletelyMetrizableSpace X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ of_completelyMetrizable⟩
  have := h.convergentlyStronglyChoquet.stronglyChoquet
  exact StronglyChoquetSpace.completeMetric

/-- Urysohn metrization applies on the regular part of the class. -/
theorem QuasiPolishSpace.polish [RegularSpace X] (h : QuasiPolishSpace X) :
    SeparableSpace X ∧ IsCompletelyMetrizableSpace X := by
  have := h.secondCountable
  have := h.complete.quasiMetrizable.t0
  exact ⟨inferInstance, CompletelyQuasiMetrizableSpace.metrizable_iff.mp h.complete⟩

/-- The regular quasi-Polish spaces are precisely the Polish spaces. -/
theorem QuasiPolishSpace.polish_iff :
    (SeparableSpace X ∧ IsCompletelyMetrizableSpace X) ↔ QuasiPolishSpace X ∧ RegularSpace X := by
  refine ⟨fun h ↦ ⟨of_polish h, ?_⟩, fun ⟨h, _⟩ ↦ h.polish⟩
  have := h.2
  infer_instance

end TopologyByExample
