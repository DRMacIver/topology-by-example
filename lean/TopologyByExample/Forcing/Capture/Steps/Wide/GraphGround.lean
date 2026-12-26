/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.RequestDomain
public import TopologyByExample.Forcing.Capture.Frame.Fibres.Initial
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Parameters
public import TopologyByExample.Forcing.CreatureQSet.Params

/-!
# Choosing the ground parameters for the common calendar

Use a single vertex set for the fresh sections, the trace properties
and the family witnessing the failure of Borel's conjecture. Choose
the recoding and graph parameters before the preparation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureStart CaptureTraces CaptureFrame CaptureFormula

namespace CaptureWide

/-- Diamond supplies an initial setup with fresh sections. The small
power at the first uncountable ordinal gives a common calendar. -/
theorem graph_ground {M : CTM.{u}} (hd : DiamondIn M.carrier)
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier)) :
    ∃ X S d, Setup M.carrier X ∧ FreshSections M.carrier X ∧
      Base M.carrier X S ∧ Nonempty (Data M.carrier S X (seeds M.carrier X S)) ∧
      Nonempty (CreatureQSet.Params M.carrier) ∧
      GroundCalendar M.carrier (domain M.carrier) true d := by
  obtain ⟨X, h, hf⟩ := exists_setup_fresh hd
  obtain ⟨S, hb, hD⟩ := h.parameters
  obtain ⟨d, hc⟩ := domain.calendar h.ch hp
  exact ⟨X, S, d, h, hf, hb, hD, CreatureQSet.exists_params h.ch, hc⟩

end CaptureWide

end TopologyByExample.Forcing
