/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Seeds
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Frame
public import TopologyByExample.Forcing.Capture.Frame.Formula.Stage
public import TopologyByExample.Forcing.Capture.Frame.Start.Setup

/-!
# Initial parameters for a capture iteration

A numbering of the reals in the initial setup supplies an injection
needed for recoding. The resulting parameters work for an ordinary
iteration and for the wide iteration with tree requests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStart

open TransitiveModel


open CaptureTraces CaptureFrame CaptureFormula

/-- Choose all data for the joint fan task over any initial setup. -/
theorem Setup.parameters {V : Set ZFSet.{u}} [TransitiveModel V]
    {X : ZFSet.{u}} (h : Setup V X) :
    ∃ S, Base V X S ∧ Nonempty (Data V S X (seeds V X S)) := by
  obtain ⟨S, hb⟩ := exists_base h.mem h.reals
  obtain ⟨f, hf, -, hs⟩ := h.indexed
  have hi := hasInjectionIn_of_hasSurjectionIn h.mem aleph1In_mem ⟨f, hf, hs⟩
  obtain ⟨r, hr⟩ := Capture.exists_recoding h.mem h.reals hi h.uncountable
  exact ⟨S, hb, CaptureFormula.data hb.mem_S hb.seeds_mem hr⟩

end TopologyByExample.Forcing.CaptureStart
