/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Letters.ConfigValues
public import TopologyByExample.Forcing.Capture.Frame.Events.ConfigurationEvents
public import TopologyByExample.Forcing.Capture.Signs.Small.JointPositions

/-!
# Reading a jointly Borel family of variables by one array

At a fixed input the countable range lemma allows simultaneous reading of
all candidate outputs. Use the unique candidate where it exists, filling in
the remaining entries arbitrarily.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureTraces CaptureFrame CaptureEvents CaptureSmall CaptureSmall.Germ Filter
open Capture.Trace (Algebra Ternary)

variable {M : CTM.{u}} {T S X n B : ZFSet.{u}}

/-- The array of unique outputs, with a default outside the functional part. -/
theorem CaptureSmall.Germ.joint_array_unique (a : Algebra S B)
    {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hp : Ternary S B P) :
    ∃ f ∈ arraysOn S B S, ∀ t ∈ S, ∀ z ∈ S, ∀ y ∈ S,
      (∀ w ∈ S, P t z w ↔ y = w) → atLetter f t z = y := by
  let U t z y := P t z y ∧ ∀ w ∈ S, P t z w → w = y
  let R t z y := U t z y ∨ (¬ ∃ w ∈ S, U t z w) ∧ y = ∅
  have hu : Ternary S B U := by unfold U; trace_def a [hp]
  have hr : Ternary S B R := by unfold R; trace_def a [hu]
  have he t (_ : t ∈ S) z (_ : z ∈ S) : ∃! y, y ∈ S ∧ R t z y := by
    by_cases hh : ∃ w ∈ S, U t z w
    · obtain ⟨y, hy, hv⟩ := hh
      exact ⟨y, ⟨hy, .inl hv⟩, fun w hw ↦
        hv.2 w hw.1 (hw.2.resolve_right fun h ↦ h.1 ⟨y, hy, hv⟩).1⟩
    exact ⟨∅, ⟨a.empty, .inr ⟨hh, rfl⟩⟩, fun w hw ↦
      (hw.2.resolve_left fun h ↦ hh ⟨w, hw.1, h⟩).2⟩
  obtain ⟨f, hf, hh⟩ := joint_array a hr he
  refine ⟨f, hf, fun t ht z hz y hy hv ↦ ?_⟩
  exact (he _ ht _ hz).unique ⟨atLetter_mem hf ht hz, hh t ht z hz⟩
    ⟨hy, .inl ⟨(hv y hy).mpr rfl, fun w hw hu ↦ ((hv w hw).mp hu).symm⟩⟩

namespace PositiveCone

variable (C : PositiveCone M.carrier X n)

/-- One internal array reads every variable in a Borel family of names. -/
theorem variable_array (h : Base M.carrier X S) (hs : Sections M.carrier X)
    (hf : FreshSections M.carrier X) (hc : TraceCCC M.carrier X)
    (hT : T ∈ M.carrier) (hsub : T ⊆ S) {v : ZFSet.{u} → C.poset.ElementName T}
    (hv : VariableFamily S v) (hb : BorelGraph X S v) :
    ∃ f ∈ arraysOn S (tests M.carrier X S) S, ∀ t ∈ S, ∀ x : C.poset.Generics,
      ∀ᶠ z in C.filter x.property, atLetter f t z = (v t).eval x := by
  obtain ⟨E, he⟩ := hv.events h.mem_S h.domain
  obtain ⟨g, hg, hr⟩ := C.read_config h hs hc (he.named hb h hs)
  obtain ⟨f, hf, hh⟩ := joint_array_unique (h.algebra hs) (C.candidate_test h hs hf hg)
  refine ⟨f, hf, fun t ht x ↦ ?_⟩
  have ha := C.eventually_candidate h hs hc hg ht hT hsub (v t)
    (fun y hy x ↦ (he.pair h.domain x ht hy).symm.trans (hr _ (h.domain.pair ht hy) x)) x
  filter_upwards [C.eventually_tuple x.property, ha] with z hz ha'
  exact hh t ht z (h.tuples_sub C.arity hz) _ (hsub ((v t).mem x)) ha'

end PositiveCone

end TopologyByExample.Forcing
