/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Parameters
public import TopologyByExample.Forcing.Capture.Frame.Fibres.Fresh
public import TopologyByExample.Forcing.Capture.Signs.Small.Origin
public import TopologyByExample.Forcing.Capture.Steps.Wide.RequestDomain

/-!
# Preparing the sign assignments and column parameters

Keep the witness to the construction of the vertices until the
initial sign assignments have been chosen. This gives one ground
model with the required sections, signs, letters and calendar.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureStart CaptureVertices CaptureTraces CaptureFrame CaptureSmall

/-- Prepare the signs with the very same vertices used for the
localization and chain condition arguments. -/
theorem CaptureStart.exists_setup_signed {V : Set ZFSet.{u}} [TransitiveModel V]
    (hd : DiamondIn V) :
    ∃ X S r Z, Setup V X ∧ FreshSections V X ∧ Base V X S ∧
      Nonempty (CaptureFormula.Data V S X (seeds V X S)) ∧
      Origin.Rows V S (tests V X S) r Z := by
  obtain ⟨c⟩ := exists_construction hd
  have h : Setup V c.X := ⟨diamondIn_implies_chIn hd, c.mem_X, c.reals, c.uncountable,
    indexed c, traceCCC c, sections c, localizes c⟩
  obtain ⟨S, b, D⟩ := h.parameters
  obtain ⟨r, Z, hr⟩ := Origin.prepare (c := c) b (b.frame h.sections) h.ch
  exact ⟨_, S, r, Z, h, freshSections c, b, D, hr⟩

/-- Choose the parameters before the coherent preparation. -/
theorem CaptureWide.column_ground {M : CTM.{u}} (hd : DiamondIn M.carrier)
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier)) :
    ∃ X S r Z L d, Setup M.carrier X ∧ FreshSections M.carrier X ∧
      Base M.carrier X S ∧ Nonempty (CaptureFormula.Data M.carrier S X (seeds M.carrier X S)) ∧
      Origin.Rows M.carrier S (tests M.carrier X S) r Z ∧ Letters M.carrier L ∧
      Nonempty (CreatureQSet.Params M.carrier) ∧
      GroundCalendar M.carrier (domain M.carrier) true d := by
  obtain ⟨X, S, r, Z, h, hf, b, D, hr⟩ := exists_setup_signed hd
  obtain ⟨L, hL⟩ := exists_letters M.carrier
  obtain ⟨d, hc⟩ := domain.calendar h.ch hp
  exact ⟨X, S, r, Z, L, d, h, hf, b, D, hr, hL, CreatureQSet.exists_params h.ch, hc⟩

end TopologyByExample.Forcing
