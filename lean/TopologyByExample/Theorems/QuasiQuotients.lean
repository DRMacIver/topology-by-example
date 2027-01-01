/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiImages
public import TopologyByExample.Theorems.QuasiStrategyPi
public import TopologyByExample.Theorems.QuasiPolish

/-!
# Quasi-Polish images and countable powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Evaluation projects a convergent strategy to one coordinate. -/
theorem ConvergentlyStronglyChoquetSpace.power_iff :
    ConvergentlyStronglyChoquetSpace (ℕ → X) ↔ ConvergentlyStronglyChoquetSpace X :=
  ⟨fun h ↦ h.openImage (f := eval 0) ⟨fun x ↦ ⟨fun _ ↦ x, rfl⟩,
    continuous_apply _, isOpenMap_eval _⟩, power⟩

/-- Every continuous open image of a quasi-Polish space in a Kolmogorov
space is quasi-Polish, assuming surjectivity. -/
theorem QuasiPolishSpace.openImage [T0Space Y] (h : QuasiPolishSpace X) {f : X → Y}
    (hf : IsOpenQuotientMap f) : QuasiPolishSpace Y := by
  have := h.secondCountable
  have := hf.secondCountableTopology
  exact quasiPolish_of_convergent (h.complete.convergentlyStronglyChoquet.openImage hf)

/-- Removing indistinguishable copies supplies exactly the missing separation
condition in the game characterisation. -/
theorem QuasiPolishSpace.quotient_iff :
    QuasiPolishSpace (SeparationQuotient X) ↔
      SecondCountableTopology X ∧ ConvergentlyStronglyChoquetSpace X := by
  rw [game_iff, ConvergentlyStronglyChoquetSpace.quotient_iff]
  exact ⟨fun ⟨_, _, h⟩ ↦ ⟨SeparationQuotient.isInducing_mk.secondCountableTopology, h⟩,
    fun ⟨_, h⟩ ↦ ⟨SeparationQuotient.isOpenQuotientMap_mk.secondCountableTopology,
      inferInstance, h⟩⟩

end TopologyByExample
