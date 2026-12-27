/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Frame
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Generation
public import TopologyByExample.Forcing.Capture.Frame.Events.Extension

/-!
# Configuration tests in larger models

The old charts are exactly the new charts. All their old Borel inverse
images are still Borel. Under the projection hypothesis in the smaller
model its tests generate every new test, because they already contain
the common elementary images.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X S m : ZFSet.{u}}

namespace Base

variable (h : Base V X S)
include h

/-- Every old test remains a test under an extension of models. -/
theorem tests_mono (hvw : V ⊆ W) : tests V X S ⊆ tests W X S := by
  intro A ha
  have hw := h.lift hvw
  obtain ⟨ha, hs, ht⟩ := h.mem_tests.mp ha
  refine hw.mem_tests.mpr ⟨hvw ha, hs, fun m hm f hf ↦ ?_⟩
  unfold Test
  rw [CaptureEvents.tuples_ext hvw h.mem_X hm]
  rw [← h.absolute hw hm] at hf
  exact CaptureEvents.borel_ext hvw h.mem_X hm (ht _ hm _ hf)

/-- The test family is a basis for the σ-algebra it generates. -/
theorem basis : CaptureEvents.Basis V S (tests V X S) :=
  ⟨h.mem_S, tests_mem h.mem_X h.mem_S, h.closed.sub⟩

/-- Old tests generate the entire new σ-algebra. -/
theorem generated_extension (hvw : V ⊆ W) (hsec : Sections V X) :
    tests W X S = generated W S (tests V X S) := by
  have hw := h.lift hvw
  have hb := h.basis.mono hvw
  have hg : seeds W X S ⊆ generated W S (tests V X S) := by
    rw [← h.seeds_eq hw]
    exact fun _ ha ↦ hb.starts (h.seeds_sub hsec ha)
  exact ZFSet.ext fun _ ↦
    ⟨fun ha ↦ hw.tests_le (generated_mem _ hw.mem_S _ hb.mem)
      (generated_closed hw.mem_S _) hg ha,
    fun ha ↦ ((mem_generated hw.mem_S).mp ha).2.2 _ (tests_mem hw.mem_X hw.mem_S)
      hw.closed (h.tests_mono hvw)⟩

end Base

end TopologyByExample.Forcing.CaptureFrame
