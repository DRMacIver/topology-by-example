/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Letters.RationalLimit
public import TopologyByExample.Forcing.Capture.Signs.Letters.ExamReading
public import TopologyByExample.Forcing.Capture.Signs.Certificates.SampleArithmetic

/-!
# Coefficient approximations for a generic array of probes

The arithmetic tests for weight and rational approximation apply to each
column of the joint reading. This gives a common rational approximation
to the generic column and all its readings on a condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone.ExamReading

open TransitiveModel CaptureTraces CaptureFrame CaptureSmall CaptureSmall.Language
open CaptureSmall.Program CaptureSmall.Walsh CaptureEvents Filter
open Capture.Trace (Frame Stored)

variable {M : CTM.{u}} {X m S E e t : ZFSet.{u}} {C : PositiveCone M.carrier X m}
  (hr : C.ExamReading S E e) (h : Base M.carrier X S)
  (F : Frame M.carrier S X (tests M.carrier X S)) (hs : Stored M.carrier S (tests M.carrier X S))
  (he : e ∈ tests M.carrier X S) (ht : t ∈ S) (x : C.poset.Generics)
  {r n d k : ℕ} {B : ℝ}

include hr h F hs he ht

/-- Bounds by natural numbers on a generic column hold on a condition. -/
theorem weight (hw : Weight (matrix (exam (eval S E x.val) t) r n) d k) :
    ∀ᶠ z in C.filter x.property, Weight (matrix (exam e (ZFSet.pair t z)) r n) d k := by
  let := numerical F hs
  exact (hr.arith h hs he ht x (P := fun A ↦ Weight (matrix A r n) d k)
    (((Scalar.realAt (language F) 0).matrix (Fn.const r) (Fn.const n)).weight
      (Fn.const d) (Scalar.of_nat (Fn.const k)))).mpr hw

/-- Every generic column of bounded weight is a limit in finite rational tests. -/
theorem rationalLimit (hw : Weight (matrix (exam (eval S E x.val) t) r n) d B) :
    RationalLimit (C.filter x.property) (fun z ↦ matrix (exam e (ZFSet.pair t z)) r n)
      (matrix (exam (eval S E x.val) t) r n) := by
  let := numerical F hs
  intro ε hε
  obtain ⟨q, hq, hq'⟩ := between.mp hε
  obtain ⟨p, hp⟩ := hw.exists_trim hq
  have hh := (hr.arith h hs he ht x (P := fun A ↦ Trims (matrix A r n) (coefficients p)
    (fraction q)) (((Scalar.realAt (language F) 0).matrix (Fn.const r) (Fn.const n)).trims
      (Fn.const p).coefficients (Scalar.of_fraction (Fn.const q)))).mpr hp
  exact ⟨p, ⟨hp.le, fun s ↦ (hp.error s).trans hq'.le⟩,
    hh.mono fun _ h ↦ ⟨h.le, fun s ↦ (h.error s).trans hq'.le⟩⟩

end TopologyByExample.Forcing.PositiveCone.ExamReading
