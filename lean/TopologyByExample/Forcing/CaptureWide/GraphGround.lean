/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWide.RequestDomain
public import TopologyByExample.Forcing.CaptureFibres.Initial
public import TopologyByExample.Forcing.CaptureFrame.Parameters
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.CreatureQSet.Params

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

/-- The constructible model supplies all the original parameters and
the calendar for the common request domain. -/
theorem graph_ground :
    ∃ M : CTM.{u}, ∃ X S d, Setup M.carrier X ∧ FreshSections M.carrier X ∧
      Base M.carrier X S ∧ Nonempty (Data M.carrier S X (seeds M.carrier X S)) ∧
      Nonempty (CreatureQSet.Params M.carrier) ∧
      GroundCalendar M.carrier (domain M.carrier) true d := by
  obtain ⟨M, -, hp, -, hd⟩ := exists_ctm_constructible.{u}
  obtain ⟨X, h, hf⟩ := exists_setup_fresh hd
  obtain ⟨S, hb, hD⟩ := h.parameters
  obtain ⟨d, hc⟩ := domain.calendar h.ch
    (hp _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)
  exact ⟨M, X, S, d, h, hf, hb, hD, CreatureQSet.exists_params h.ch, hc⟩

end CaptureWide

end TopologyByExample.Forcing
