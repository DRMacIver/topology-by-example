/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.CountableLists
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.JointStamp

/-!
# Completing a positive scheme by a signed guide

Run the chain for the given schedule together with all the usual
decision and discrepancy tasks. The comparison tables computed from
the resulting guide give a certificate on a club of stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureFrame CaptureSmall CaptureSmall.Program
open CaptureSmall.Germ CaptureSmall.JointCheck
open Capture.Trace (Large Scheme Chain)
open CaptureFormula (OnTests Scales limits_of_sub lists_iff)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X S n U A K w q J : ZFSet.{u}} {Γ : ZFSet.{u} → ZFSet.{u} → Prop} {N : Device.{u}}
variable (C : PositiveCone V X n)

/-- The additional certificate can be required for any given schedule. -/
theorem signed_for (hmv : M ⊆ V) (h : Base V X S) (hs : Sections V X)
    (hf : FreshSections V X) (hcc : TraceCCC V X) (hc : CHIn V) (hl : Localizes M V X)
    (hk : Scales M A K) (hw : w ∈ V) (hi : IsInjection (aleph1In V) X w)
    (hn : N.Correct q) (hq : q ∈ V) (hJ : J ∈ V) (hΓ : Scheme S (tests V X S) C.accepts Γ) :
    ∃ U ∈ V, OnTests V S (tests V X S) C.base C.poset.P A K U ∧
      Signed V N S (tests V X S) C.base (aleph1In V) w q J U ∧ ∀ x ∈ S, Large U (Γ x) := by
  have ht := h.stored hc
  obtain ⟨r, hr, hr'⟩ := ht.size
  have hR : Ranked V (tests V X S) r := ⟨ht.tests, hr, hr'⟩
  have hR' := hR.jointArrays ht
  have hd := action_def N ht C.base_mem hR'.mem hR hR'.graph hw hq hJ
  obtain ⟨I, hI⟩ := C.presents
  have hp := C.positivity h hs hf
  have hh := (C.countableCover h hs).addsLists hmv (h.frame hs) ht hp (h.localizes hmv hl)
  obtain ⟨U, hu, hv, f, hf'⟩ := Chain.run hmv (h.frame hs) ht hp hI hh hΓ hd
  have g := C.guide_of_testGuide h hs hu
  obtain ⟨p, _, hw', hs', hst⟩ := g.station h hs ht h.domain.empty hR hw hi
  refine ⟨U, hu.mem, ⟨hu.toTestFilter, fun _ h ↦ g.filter.subset h,
    (limits_of_sub (h.algebra hs) (fun _ hA _ hz ↦ (h.algebra hs).sub (hu.test hA) hz)).mpr
      hu.limits, (lists_iff hmv hk).mpr hv⟩, ?_, hu.initial⟩
  rw [← hw']
  refine signed_of_answers p hR hs' hst (at_rows (A := {Capture.Trace.code S Γ}) (f := f)
    p h hs hf hcc hc hR hn hq g hs' hst ?_)
  rw [hw', hs']
  exact hf'

end TopologyByExample.Forcing.PositiveCone
