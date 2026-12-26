/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.FanTest
public import TopologyByExample.Forcing.Capture.Steps.Wide.GuideRowsLift
public import TopologyByExample.Forcing.Capture.Signs.Small.SignedStation
public import TopologyByExample.Forcing.Internal.Choose

/-!
# Choosing the signed filters of a fan

Keep a single assignment of the certificates in the prefix model.
The guide rows determine the carrier of the partial order, so a
certificate needs to recover just the filters at finite sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel


open CapturePatterns CaptureIteration CaptureStart CaptureTraces CaptureFrame

open CaptureSmall TreePoset
open CaptureSmall.Program (Device)
open CaptureFormula (Limits limits limits_iff)
open Capture.Trace (NodeFilter)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {m X S B π w q H i W A R : ZFSet.{u}} {N : Device.{u}}

/-- One table indexed by the stems of the forcing. -/
def FanCertificates (V : Set ZFSet.{u}) [TransitiveModel V] (N : Device.{u})
    (m S B π w q H i W A R : ZFSet.{u}) :=
  Carrier V (aleph1In V) W A ∧ ∃ U ∈ V, IsFamily V U ∧ FanRows V m U W ∧
    ∀ t ∈ finSeqs ZFSet.omega, Limits S B (fanAt U t) ∧
      fanAt U t = apply (apply R t) ∅ ∧
      Rule.Signed N S B (aleph1In V) {∅} π w q (apply H (ZFSet.pair i t)) (apply R t)

theorem uniform_fanCertificates (N : Device.{u}) : Uniform.{u} fun V _ ρ ↦
    FanCertificates V N (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7)
      (ρ 8) (ρ 9) (ρ 10) := by
  unfold FanCertificates
  uform_auto [uniform_carrier, family_uniform, uniform_fanRows, words_term, limits, fan_term,
    Rule.signed N 0 1 2 3 4 5 6 7 8]

theorem fanCertificates_exists (hm : Numbering V m) (hw : W ∈ V)
    (h : Base V X S) (hs : Sections V X)
    (hp : π ∈ V) (hv : w ∈ V) (hq : q ∈ V) (hh : H ∈ V) (hi : i ∈ V)
    (F : CaptureFan.System V)
    (r : GuideRows (aleph1In V) W fun d p ↦ p ∈ F.poset.P ∧ F.Stem p (apply m d))
    (f : ∀ t ∈ finSeqs ZFSet.omega, NodeFilter M V S (tests V X S) (F.fan t))
    (a : ∀ t ∈ finSeqs ZFSet.omega, ∃ R ∈ V, F.fan t = apply R ∅ ∧
      Rule.Signed N S (tests V X S) (aleph1In V) {∅} π w q (apply H (ZFSet.pair i t)) R) :
    ∃ R ∈ V, FanCertificates V N m S (tests V X S) π w q H i W F.poset.P R := by
  obtain ⟨U, hu, hu', eu⟩ := F.assignment
  have hf := IsFamily.graph hu' fun t ht ↦ eu t ht ▸ F.ultra t ht
  have e (t) (ht : t ∈ finSeqs ZFSet.omega) : fanAt U t = F.fan t :=
    (fanAt_graph hu').trans (eu t ht)
  have hd : Definable2 V fun t R ↦ fanAt U t = apply R ∅ ∧
      Rule.Signed N S (tests V X S) (aleph1In V) {∅} π w q (apply H (ZFSet.pair i t)) R := by
    zfparams [hu, h.mem_S, tests_mem h.mem_X h.mem_S, hp, hv, hq, hh, hi] using
      [fan_term, Rule.signed N 0 1 2 3 4 5 6 7 8]
  obtain ⟨R, hr, -, -, -, he⟩ := exists_selector_in_model (finSeqs_mem_of_mem omega_mem)
    hd (fun t ht ↦ by rw [e t ht]; exact a t ht)
  have hc := CaptureFan.System.cover hm omega_subset_aleph1In r
  refine ⟨R, hr, (hc.carrier F.poset.P_mem).mpr rfl, U, hu, hf, (familyRows_iff hu hf hw).mpr
    (r.fan_lift (FixedCounts.refl _) e), fun t ht ↦ ⟨?_, he t ht⟩⟩
  rw [e t ht]
  exact (limits_iff (h.algebra hs) (F.ultra _ ht)).mpr (f _ ht).limits

end TopologyByExample.Forcing.CaptureWide
