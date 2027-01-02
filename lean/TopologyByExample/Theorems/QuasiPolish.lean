/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiGame
public import TopologyByExample.Theorems.QuasiForward

/-!
# The game characterisation of quasi-Polish spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Forget the completeness of the distance. -/
theorem CompletelyQuasiMetrizableSpace.quasiMetrizable (h : CompletelyQuasiMetrizableSpace X) :
    QuasiMetrizableSpace X :=
  ⟨h.choose⟩

namespace QuasiPolishSpace

/-- Assemble the two defining conditions. -/
theorem intro [SecondCountableTopology X] (h : CompletelyQuasiMetrizableSpace X) :
    QuasiPolishSpace X := ⟨inferInstance, h⟩

/-- The countability requirement in quasi-Polishness. -/
theorem secondCountable (h : QuasiPolishSpace X) : SecondCountableTopology X := h.1

/-- The completeness requirement in quasi-Polishness. -/
theorem complete (h : QuasiPolishSpace X) : CompletelyQuasiMetrizableSpace X := h.2

/-- Quasi-Polishness in terms of a compatible distance. -/
theorem metric_iff : QuasiPolishSpace X ↔
    SecondCountableTopology X ∧ CompletelyQuasiMetrizableSpace X := Iff.rfl

/-- Quasi-Polishness in terms of convergent play. -/
theorem game_iff : QuasiPolishSpace X ↔
    SecondCountableTopology X ∧ T0Space X ∧ ConvergentlyStronglyChoquetSpace X := by
  refine ⟨fun h ↦ ⟨h.1, h.2.quasiMetrizable.t0, h.2.convergentlyStronglyChoquet⟩, ?_⟩
  rintro ⟨_, _, h⟩
  exact quasiPolish_of_convergent h

/-- Every Polish space is quasi-Polish. -/
theorem of_polish (h : SeparableSpace X ∧ IsCompletelyMetrizableSpace X) :
    QuasiPolishSpace X := by
  obtain ⟨_, _⟩ := h
  exact ⟨inferInstance, CompletelyQuasiMetrizableSpace.of_completelyMetrizable⟩

end QuasiPolishSpace

end TopologyByExample
