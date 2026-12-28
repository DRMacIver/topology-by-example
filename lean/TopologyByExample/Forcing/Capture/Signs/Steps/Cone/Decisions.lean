/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.Signs
public import TopologyByExample.Forcing.Capture.Signs.Projections.AlphabetLimits
public import TopologyByExample.Forcing.Capture.Steps.Cone.GuideValues

/-!
# Decisions of configuration tests on a cone

Every configuration test restricts to a Borel test on tuples. Taking
guide limits in each chart gives a measurable limit on the whole
configuration space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone.Guide

open TransitiveModel Filter Capture.Trace CaptureTraces CaptureFrame CaptureSmall

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X m S U : ZFSet.{u}}
  {C : PositiveCone V X m}

/-- A guide with Borel limits has measurable limits on all configurations. -/
theorem measurable (g : C.Guide U) (h : Base V X S) (hs : Sections V X) :
    Measurable S (tests V X S) U := by
  intro R hr
  let Q u := Large U (row (code S R) u)
  have hd : Definable1 V Q := by
    have hU := g.mem
    have hK := h.test_mem (A := code S R) hr.test
    unfold Q Large row
    zfdef
  have he (u) (hu : u ∈ S) : Q u ↔ Large U (R u) := by
    have hh {p z} (hp : p ∈ U) (hz : z ∈ p) : row (code S R) u z ↔ R u z :=
      row_code h.domain hu (h.tuples_sub C.arity (C.tuple (g.filter.subset hp) hz))
    exact ⟨fun ⟨_, hp, hv⟩ ↦ ⟨_, hp, fun _ hz ↦ (hh hp hz).mp (hv _ hz)⟩,
      fun ⟨_, hp, hv⟩ ↦ ⟨_, hp, fun _ hz ↦ (hh hp hz).mpr (hv _ hz)⟩⟩
  have ht : Check V X S Q := by
    refine h.check hd fun a ha p hp ↦ ?_
    refine (g.limits a ha _ (h.binary_chart hr ha C.arity hp)).of_iff fun t ht ↦ ?_
    exact (he _ (h.value (trans omega_mem ha) hp ht)).symm
  exact (ht.of_iff he).unary (h.algebra hs)

/-- A guide decides arithmetic over the cone alphabet. -/
theorem decisions (g : C.Guide U) (h : Base V X S) (hs : Sections V X) :
    (language (h.frame hs)).Decides g.points where
  points := ⟨C.base, g.filter.one_mem, fun _ hz ↦ h.tuples_sub C.arity (C.base_subset hz)⟩
  decide Q hq := by
    have hr : Test V X m Q := (h.read_tuples C.arity hq.test).of_iff fun z hz ↦
      ZFSet.mem_sep.trans (and_iff_right (h.tuples_sub C.arity hz))
    exact or_iff_not_imp_left.mpr (g.large_not hr).mpr
  limits := g.measurable h hs

end TopologyByExample.Forcing.PositiveCone.Guide
