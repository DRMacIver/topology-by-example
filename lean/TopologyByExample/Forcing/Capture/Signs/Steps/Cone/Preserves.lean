/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.JointCheck
public import TopologyByExample.Forcing.Capture.Signs.Small.Preserves
public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.Filters

/-!
# The rank bound for a finite sign request

A bound works if the prescribed signs at that rank give positive
intersections for every parameter and guide satisfying the hypotheses
of the request. The property is definable in the model and persists
when the rank is increased.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.JointCheck

open TransitiveModel Capture.Trace CaptureFrame CaptureFormula Program
open Check (scope Graded graded_def restrict_early)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S X B m r q u ξ δ : ZFSet.{u}} {C : PositiveCone V X m} {N : Device.{u}}

/-- The rank suffices for the positivity assertion coded by the given template. -/
def Preserves (C : PositiveCone V X m) (S B r : ZFSet.{u}) (N : Device.{u})
    (q u ξ : ZFSet.{u}) :=
  Suitable S B u → ∀ U ∈ V, Guiding S B C.base C.poset.P U →
    ∀ t ∈ S, Ready S N q u t U → ∀ Z ∈ B, Graded S B (early B r ξ) (scope u) Z →
      C.accepts (Works N q u t Z)

theorem Preserves.mono (hr : Ranked V B r) (h : Preserves C S B r N q u ξ) (hle : ξ ⊆ δ) :
    Preserves C S B r N q u δ :=
  fun ha _ hu hg _ ht hh _ hz hv ↦ h ha _ hu hg _ ht hh _ hz (hv.sub (hr.growth.mono hle))

/-- The property of a rank being sufficient is internal. -/
theorem preserves_def (C : PositiveCone V X m) (F : Frame V S X B) (hs : Stored V S B)
    (hr : Ranked V B r) (N : Device.{u}) (hq : q ∈ V) :
    Definable2 V (Preserves C S B r N q) := by
  have hS := hs.domain
  have hB := hs.tests
  have hE := restrict_early hr
  have hg := guiding_def hS hB C.base_mem C.poset.P_mem
  let works (x : ZFSet.{u}) := C.accepts (Works N q (unpack x).1
    (unpack (unpack x).2).1 (unpack (unpack x).2).2)
  obtain ⟨I, hi⟩ := C.presents
  have hw : Definable1 V works := hi.definable C.base_mem (works_def N hq)
  have hd : Definable2 V fun u ξ ↦ Suitable S B u → ∀ U ∈ V, Guiding S B C.base C.poset.P U →
      ∀ t ∈ S, Ready S N q u t U → ∀ Z ∈ B, Graded S B (early B r ξ) (scope u) Z →
        works (ZFSet.pair u (ZFSet.pair t Z)) := by
    unfold scope
    zfdef [suitable_def hs, hg, ready_def hS N hq, graded_def F hs, hE.mem, hE.defn, hw,
      internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn]
  unfold Preserves
  simpa only [works, unpack_pair] using hd

end TopologyByExample.Forcing.CaptureSmall.JointCheck
