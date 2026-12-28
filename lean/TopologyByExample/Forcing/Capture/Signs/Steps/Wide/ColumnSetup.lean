/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Steps.Wide.ColumnGround
public import TopologyByExample.Forcing.Capture.Signs.Steps.Wide.ColumnTask
public import TopologyByExample.Forcing.Capture.Interface.ServiceRules
public import TopologyByExample.Forcing.Capture.Signs.Steps.Wide.CalendarColumns
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.MarkerSchedule

/-!
# Ground data for the signed calendar

Choose the signs and the markers before the preparation. The numbering
of vertices used in a marker is the same numbering that supplies the
fresh labels of the corresponding signed guide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns CaptureIteration CaptureStart CaptureTraces CaptureFrame

/-- All parameters of the iteration, including its sign assignment. -/
structure ColumnSetup (M : CTM.{u}) where
  /-- The set of vertices. -/
  X : ZFSet.{u}
  /-- Finite configurations on the vertices. -/
  S : ZFSet.{u}
  /-- The initial chain condition and localization properties. -/
  initial : Setup M.carrier X
  /-- Fresh vertices witnessing sections. -/
  fresh : FreshSections M.carrier X
  /-- The alphabet and its ground relation to the vertices. -/
  base : Base M.carrier X S
  /-- The parameters for prediction, coding and signed guides. -/
  spec : CaptureSmall.Rule.Spec M.carrier S X (seeds M.carrier X S)
  /-- A ranking of the old tests. -/
  rank : ZFSet.{u}
  /-- The fixed sequence of signs. -/
  signs : ZFSet.{u}
  /-- Every sign assignment satisfies the bounds for the earlier tests. -/
  origin : CaptureSmall.Origin.Rows M.carrier S (tests M.carrier X S) rank signs
  /-- Markers predict both the stage labels and the available variables. -/
  schedule : CaptureSmall.MarkerSchedule M.carrier S spec.w signs spec.H
  /-- Number the finite stems of the fan orders. -/
  m : ZFSet.{u}
  numbering : Numbering M.carrier m
  /-- The ground calendar of names. -/
  d : ZFSet.{u}
  calendar : GroundCalendar M.carrier (domain M.carrier) true d

namespace ColumnSetup

variable {M : CTM.{u}} (c : ColumnSetup M)

/-- Choose all the ground parameters at once. -/
theorem prepare (hd : DiamondIn M.carrier)
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier)) : Nonempty (ColumnSetup M) := by
  obtain ⟨X, S, r, Z, L, d, h, hf, b, ⟨D⟩, hr, hL, ⟨P⟩, hc⟩ := column_ground hd hp
  obtain ⟨w, hw, hi, -⟩ := h.indexed
  obtain ⟨H, hH⟩ := CaptureSmall.exists_markerSchedule hd D.domain hw hr.mem
  obtain ⟨N, q, hq, hn⟩ := CaptureSmall.Program.Device.prepare (b.frame h.sections) (b.stored h.ch)
  obtain ⟨m, hm⟩ := exists_numbering M.carrier
  exact ⟨X, S, h, hf, b, ⟨D, P, L, hL, N, q, hq, hn, w, hw, hi, H, hH.mem⟩,
    r, Z, hr, hH, m, hm, d, hc⟩

/-- The successor rule read by the recursion. -/
abbrev requirement := step (columnTask c.spec.device)

/-- Fixed parameters supplied to every row of the recursion. -/
abbrev input := parameters (domain M.carrier) c.d (columnData c.spec c.m)

/-- The remaining obligation is splitting on proper cuts. -/
theorem history (h : SplitCuts M c.requirement (rows M) c.input c.X c.signs) :
    ∃ N : CTM.{u}, (UniverseProfile.withQSet true true true false true false false true).Holds
      N.carrier ∧ Nonempty (CTM.History M N) := by
  have s := column_service c.spec c.base c.numbering
  have g := c.initial
  exact (s.rules g.ch c.calendar.mem).history_columns c.spec.base c.spec.params c.spec.letters
    (comparisonSpace_mem aleph2In_mem true) (parameters_mem c.calendar.labels c.calendar.mem
      s.parameter) g.mem (Full.initial g c.fresh) g.localizes c.calendar g.ch c.origin.mem h

end ColumnSetup

end TopologyByExample.Forcing.CaptureWide
