/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Locate.GuideProjects
public import TopologyByExample.Forcing.Capture.Steps.Branch.Borel
public import TopologyByExample.Forcing.Capture.Frame.Rank.Successor

/-!
# Borel tests at the guides of tree forcings

A stem of a fan uses the rank argument. A marked tree reads the
event on a common countable level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLocate.GuideProjects

open TransitiveModel CaptureTraces CaptureFrame

variable {M : CTM.{u}} {X m s Ω π S D : ZFSet.{u}}

/-- At one stem, take Borel limits of the rank calculation. -/
theorem fan (F : CaptureFan.System M.carrier) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega) (hc : TraceCCC M.carrier X) (hl : CaptureRank.Limits F X m)
    (hs : s ∈ finSeqs ZFSet.omega) :
    GuideProjects F.poset X m (fun p ↦ F.Stem p s) :=
  fun _ he ↦ (CaptureRank.successor hx hm hc hl he hs).of_iff
    fun _ _ ↦ CaptureRank.value_iff

/-- The pure test at a marked region is Borel by the family of level filters. -/
theorem tree (T : CaptureBranch.Tall M.carrier Ω π) (hb : Base M.carrier X S)
    (hs : Sections M.carrier X) (hm : m ∈ ZFSet.omega)
    (h : CaptureGuides.Family M.carrier S (tests M.carrier X S) Ω π Capture.Trace.inhabited D) :
    GuideProjects T.poset X m (CaptureBranch.Marks Ω D) :=
  fun _ he ↦ T.borel_value hb hs hm he h

end TopologyByExample.Forcing.CaptureLocate.GuideProjects
