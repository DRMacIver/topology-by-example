/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Interface.CalendarRules
public import TopologyByExample.Forcing.Capture.Signs.Steps.Wide.FanColumns
public import TopologyByExample.Forcing.Capture.Signs.Steps.Wide.SplitCuts

/-!
# The column calendar and the small splitting number

Run the recursion and take the two generics. The same sign rows
split every infinite set by the result at proper cuts, while the
calendar takes care of all the remaining invariants.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureWide.CalendarRules

open TransitiveModel CapturePatterns CaptureTraces CaptureIteration CaptureFormula UniverseProfile

variable {M : CTM.{u}} {B Z X d S A L U : ZFSet.{u}} {α : Requirement.{u}}

/-- Nodewise column requests and splitting at every proper cut suffice. -/
theorem history_columns (D : Data M.carrier S X A) (P : CreatureQSet.Params M.carrier)
    (hL : CaptureSmall.Letters M.carrier L)
    (r : CalendarRules M α B Z X d (NodeStage CaptureSmall.auxiliary
      (D.token (CaptureSmall.token M.carrier L P.x))).task)
    (hb : B ∈ M.carrier) (hz : Z ∈ M.carrier) (hx : X ∈ M.carrier)
    (hf : Full M.carrier X) (hl : Localizes M.carrier M.carrier X)
    (h : GroundCalendar M.carrier (domain M.carrier) true d) (hCH : CHIn M.carrier)
    (hu : U ∈ M.carrier) (hU : SplitCuts M α B Z X U) :
    ∃ N : CTM.{u}, CaptureResult M N (withQSet true true true false true false false true) := by
  refine r.model hb hx hf hl h hCH hz rfl fun s hh hr hc ht ↦ ?_
  have hs := hU.final r.toLocalRules hb hx hf hl h hCH s hh
  exact FanRuns.holds_columns D P hL hr (hs.splitting (hr.sub hu)) hc ht

end TopologyByExample.Forcing.CaptureWide.CalendarRules
