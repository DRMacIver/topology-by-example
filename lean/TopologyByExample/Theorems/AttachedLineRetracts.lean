/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CutPointExamples

/-!
# Closed retracts and the zero section

A continuous map with a continuous left inverse transfers the closed
retract property to its domain. In particular this applies when a line
is attached at every point of a space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A retract of a space with closed retracts has closed retracts. -/
theorem ClosedRetracts.of_leftInverse [ClosedRetracts Y] {i : X → Y} {r : Y → X}
    (hi : Continuous i) (hr : Continuous r) (hri : LeftInverse r i) : ClosedRetracts X := by
  refine ⟨fun A f hf hm hfix ↦ ?_⟩
  have h : IsClosed (i '' A) := by
    refine ClosedRetracts.out _ (i ∘ f ∘ r) (hi.comp (hf.comp hr))
      (fun y ↦ mem_image_of_mem _ (hm (r y))) ?_
    rintro _ ⟨x, hx, rfl⟩
    exact congrArg i ((congrArg f (hri x)).trans (hfix hx))
  simpa only [preimage_image_eq _ hri.injective] using h.preimage hi

/-- Closedness of all retracts descends to the zero section of the attached lines. -/
theorem AttachedLines.reflects_closedRetracts [ClosedRetracts (AttachedLines X)] :
    ClosedRetracts X :=
  ClosedRetracts.of_leftInverse continuous_zeroSection continuous_base fun _ ↦ rfl

end TopologyByExample
