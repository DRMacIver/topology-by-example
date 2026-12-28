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
    ∃ N : CTM.{u}, (withQSet true true true false true false false true).Holds N.carrier ∧
      Nonempty (CTM.History M N) := by
  let Q := prep (aleph2In_mem (M := M.carrier)) true
  obtain ⟨G, hg, -⟩ := exists_generic M Q Q.one_mem_P
  obtain ⟨f, s⟩ := r.toLocalRules.sequence hb hx hf hl hz hg
  obtain ⟨H, hh, -⟩ := exists_generic (M.extend _ hg) s.iter.poset s.iter.poset.one_mem_P
  obtain ⟨hr, hc, ht⟩ := r.outcomes hb hx hf hl h hCH s hh
  have hs := hU.final r.toLocalRules hb hx hf hl h hCH s hh
  exact ⟨_, FanRuns.holds_columns D P hL hr (hs.splitting (hr.sub hu)) hc ht,
    ⟨.cons (.ofGeneric M Q hg) (.cons (.ofGeneric _ s.iter.poset hh) (.nil _))⟩⟩

end TopologyByExample.Forcing.CaptureWide.CalendarRules
