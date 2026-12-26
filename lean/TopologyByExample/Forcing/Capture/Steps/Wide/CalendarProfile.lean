/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.CalendarRules
public import TopologyByExample.Forcing.Capture.Steps.Wide.FanProfile

/-!
# From local verification to the large-splitting Q-set profile

The ground data and local rules are sufficient. The recursion, choice
of generics, verification of the iteration, exhaustion of requests and
all cardinal calculations follow from them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide.CalendarRules

open TransitiveModel CapturePatterns CaptureTraces CaptureIteration CaptureFormula UniverseProfile

variable {M : CTM.{u}} {B Z X d S A : ZFSet.{u}} {α : Requirement.{u}}

/-- A single common calendar with the constant-filter and tree rules
realizes the profile with an uncountable Q-set, large splitting number
and no Souslin tree. -/
theorem history (D : Data M.carrier S X A) (P : CreatureQSet.Params M.carrier)
    (r : CalendarRules M α B Z X d (ConstantStage graph (D.token (D.graphs P))).task)
    (hb : B ∈ M.carrier) (hz : Z ∈ M.carrier) (hx : X ∈ M.carrier)
    (hf : Full M.carrier X) (hl : Localizes M.carrier M.carrier X)
    (h : GroundCalendar M.carrier (domain M.carrier) true d) (hCH : CHIn M.carrier) :
    ∃ N : CTM.{u}, (withQSet false true true false true false false true).Holds N.carrier ∧
      Nonempty (CTM.History M N) := by
  obtain ⟨N, hn, hr, hc, ht⟩ := r.model hb hx hf hl h hCH hz
  exact ⟨N, FanRuns.holds_constant D P hr hc ht, hn⟩

end TopologyByExample.Forcing.CaptureWide.CalendarRules
