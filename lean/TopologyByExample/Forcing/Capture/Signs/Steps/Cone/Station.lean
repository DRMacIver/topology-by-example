/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Projections.JointStation
public import TopologyByExample.Forcing.Capture.Signs.Names.Standard
public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.Decisions
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Stations on positive cones

The existing test numbering also numbers arrays on the configuration
alphabet. For a guide on a positive cone, use the first measurable
transversal in this numbering for each germ relation. This determines
the labels needed to transport signed fields through the guide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Capture.Trace CaptureTraces CaptureFrame CaptureSmall
open CaptureSmall.Germ

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X m S B U k r w : ZFSet.{u}}

/-- Restrict a test numbering to the configuration arrays. -/
theorem CaptureSmall.Ranked.jointArrays (hr : Ranked V B r) (hs : Stored V S B) :
    Ranked V (arraysOn S B S) (restrict r (arraysOn S B S)) := by
  have hA := arraysOn_mem hs hs.domain
  have hsub : arraysOn S B S ⊆ B := ZFSet.sep_subset
  exact ⟨hA, restrict_mem hr.graph hA, isFunc_restrict_of_subset hr.inj.1 hsub,
    fun _ hx _ hy _ hz hp hq ↦
    hr.inj.2 _ (hsub hx) _ (hsub hy) _ hz (pair_mem_restrict.mp hp).1
      (pair_mem_restrict.mp hq).1⟩

namespace PositiveCone.Guide

variable {C : PositiveCone V X m}

/-- The ordinary letter filter presented by the guide. -/
def letters (g : C.Guide U) (h : Base V X S) : LetterFilter U S :=
  ⟨g.points, inferInstance, fun _ ↦ Iff.rfl,
    C.base, g.filter.one_mem, fun _ hz ↦ h.tuples_sub C.arity (C.base_subset hz)⟩

/-- A guide determines a station with the given tag, test ranks and vertex labels. -/
theorem station (g : C.Guide U) (h : Base V X S) (hs : Sections V X)
    (hst : Stored V S (tests V X S)) (hk : k ∈ S) (hr : Ranked V (tests V X S) r)
    (hw : w ∈ V) (hi : IsInjection (aleph1In V) X w) :
    ∃ p : JointStation V S X (tests V X S) U k, p.letters.filter = g.points ∧ p.w = w ∧
      p.s = restrict r (arraysOn S (tests V X S) S) ∧
      CaptureSmall.Levels.Standard S (tests V X S) r (arraysOn S (tests V X S) S) p.E p.c := by
  obtain ⟨E, Q, hT⟩ := (g.letters h).tables hst (h.algebra hs) hst.domain g.mem
    (g.measurable h hs)
  have hc := hT.classes (g.letters h) hst hst.domain
  obtain ⟨c, hc', -, hstd⟩ := CaptureSmall.Levels.standard (h.frame hs) hst hc hr
  have hb := hstd.catalogue hc (hr.jointArrays hst) hw hi hc'
  exact ⟨⟨h.frame hs, hst, g.letters h, g.decisions h hs, hk, E, Q, _, w, c, hT, hb⟩,
    rfl, rfl, rfl, hstd⟩

end PositiveCone.Guide

end TopologyByExample.Forcing
