/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Steps.Fan.Labelling
public import TopologyByExample.Forcing.Capture.Signs.Steps.Wide.ColumnGuides
public import TopologyByExample.Forcing.Capture.Signs.Steps.Wide.FanCertificates

/-!
# Recovering an ultrafilter tree and its signed tables

The family computes the actual forcing order from the numbering of
the stems. Each of its certificates yields a station, with the same
ranking and club whenever it is used.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel


open CapturePatterns CaptureIteration CaptureStart CaptureTraces CaptureFrame

open CaptureSmall TreePoset
open CaptureGuides (flat levels_flat)
open Capture.Trace (Measurable)
open CaptureFan (Labelling)

variable {M V : CTM.{u}} {A i W R : ZFSet.{u}} (c : ColumnSetup M)

/-- Choose a certificate for each stem simultaneously. -/
theorem ColumnSetup.fanRows (h : Prefix M V c.X c.S) (hi : i ∈ M.carrier) (hw : W ∈ V.carrier)
    (F : CaptureFan.System V.carrier)
    (r : GuideRows (aleph1In V.carrier) W fun d p ↦ p ∈ F.poset.P ∧ F.Stem p (apply c.m d))
    (f : ∀ t ∈ finSeqs ZFSet.omega, Capture.Trace.NodeFilter M.carrier V.carrier
      c.S (tests V.carrier c.X c.S) (F.fan t))
    (a : ∀ t ∈ finSeqs ZFSet.omega, ∃ R ∈ V.carrier, F.fan t = apply R ∅ ∧
      Rule.Signed c.spec.device c.S (tests V.carrier c.X c.S) (aleph1In V.carrier)
        {∅} flat c.spec.w c.spec.q (c.atGuide i t) R) :
    ∃ R ∈ V.carrier, FanCertificates V.carrier c.spec.device c.m c.S (tests V.carrier c.X c.S)
      flat c.spec.w c.spec.q c.spec.H i W F.poset.P R :=
  fanCertificates_exists (c.numbering.mono h.sub) hw h.base h.sections levels_flat.mem
    (h.sub c.spec.vertices) (h.sub c.spec.num) (h.sub c.spec.rows) (h.sub hi) F r f a

/-- Signed data retained at each stem. -/
structure FanColumn (F : CaptureFan.System V.carrier) (i W R : ZFSet.{u}) : Prop where
  /-- The certificates are stored in the model. -/
  mem : R ∈ V.carrier
  /-- The actual guide conditions. -/
  rows : GuideRows (aleph1In V.carrier) W fun d p ↦ p ∈ F.poset.P ∧ F.Stem p (apply c.m d)
  /-- The filters have measurable limits. -/
  limits : ∀ t ∈ finSeqs ZFSet.omega, Measurable c.S (tests V.carrier c.X c.S) (F.fan t)
  /-- The filter at a stem is recorded in its certificate. -/
  record : ∀ t ∈ finSeqs ZFSet.omega, F.fan t = apply (apply R t) ∅
  /-- The sign requirement at each stem. -/
  signed : ∀ t ∈ finSeqs ZFSet.omega, Rule.Signed c.spec.device c.S (tests V.carrier c.X c.S)
    (aleph1In V.carrier) {∅} flat c.spec.w c.spec.q (c.atGuide i t) (apply R t)

/-- Read the certificates and identify the forcing order. -/
theorem ColumnSetup.fanColumn (h : Prefix M V c.X c.S) (hw : W ∈ V.carrier)
    (ha : A ∈ V.carrier) (hr : R ∈ V.carrier)
    (a : FanCertificates V.carrier c.spec.device c.m c.S (tests V.carrier c.X c.S)
      flat c.spec.w c.spec.q c.spec.H i W A R) :
    ∃ F : CaptureFan.System V.carrier, A = F.poset.P ∧ FanColumn c F i W R := by
  obtain ⟨hc, U, hu, hf, r, he⟩ := a
  have hr' := (familyRows_iff hu hf hw).mp r
  have hcov := CaptureFan.System.cover (c.numbering.mono h.sub) omega_subset_aleph1In hr'
  refine ⟨_, (hcov.carrier ha).mp hc, hr, hr', fun t ht ↦ ?_,
    fun t ht ↦ (he t ht).2.1, fun t ht ↦ (he t ht).2.2⟩
  exact (CaptureFormula.limits_iff (h.base.algebra h.sections) (hf _ ht)).mp (he t ht).1

namespace FanColumn

variable {c} {F : CaptureFan.System V.carrier} (p : FanColumn c F i W R)
  (h : Prefix M V c.X c.S) {s : ZFSet.{u}}

include p h in
theorem cover : GuideCover F.poset (aleph1In M.carrier) W := by
  rw [← h.one]
  exact CaptureFan.System.cover (c.numbering.mono h.sub) omega_subset_aleph1In p.rows

include p in
theorem family (hs : s ∈ finSeqs ZFSet.omega) :
    CaptureGuides.Family V.carrier c.S (tests V.carrier c.X c.S) {∅} flat
      Capture.Trace.inhabited (restrict (apply R s) {∅}) := by
  apply (p.signed s hs).fan_family (apply_mem p.mem (trans (finSeqs_mem_of_mem omega_mem) hs))
  · exact p.record s hs ▸ F.ultra s hs
  exact p.record s hs ▸ p.limits s hs

/-- Fix the signed tables, independently of the name and its input alphabet. -/
def tables (hs : s ∈ finSeqs ZFSet.omega) :
    Rule.Stations V.carrier c.spec.device c.S c.X (tests V.carrier c.X c.S)
      {∅} flat c.spec.w c.spec.q (c.atGuide i s) (apply R s) :=
  Classical.choice ((p.signed s hs).stations
    (apply_mem p.mem (trans (finSeqs_mem_of_mem omega_mem) hs))
    c.spec.accurate (h.sub c.spec.vertices) (h.one.symm ▸ c.spec.distinct)
    (h.base.frame h.sections) (h.base.stored h.ch) levels_flat (p.family hs))

end FanColumn

end TopologyByExample.Forcing.CaptureWide
