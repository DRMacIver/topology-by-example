/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Locate.Support
public import TopologyByExample.Forcing.Capture.Iteration.Projection.Operator

/-!
# Moving witnesses along a reading of a projected event

For a condition consistent with the reading pattern, forced truth passes
to its exact prefix. A stronger prefix forcing another instance of the
reading can then be lifted to a stronger condition forcing that instance.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLocate

open TransitiveModel CaptureEvents CapturePatterns CaptureIteration CaptureIteration.Plan
open CaptureProjection

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i δ f T E F v w p r x : ZFSet.{u}} {I : C.Iter f i} {K : C.Iter f δ}

/-- A suffix agreeing with a witness extends to one realizing the projected event. -/
theorem project_at (I : C.Iter f i)
    (he : Code K.poset T E) (ht : x ∈ T) (hv : v ∈ (C.sys.tail I.mem).P)
    (hp : p ∈ K.poset.P) (ha : Agree (guide p C.indices) v)
    (hf : CaptureEvents.Forces K.poset E p x) :
    ∃ w ∈ (C.sys.tail I.mem).P, (C.sys.tail I.mem).Le w v ∧
      At (projected K i T E) (ZFSet.pair (restrict p i) w) x := by
  have hP := K.mem_iff.mp hp
  have hr := I.mem_iff.mpr (hP.cut I.mem)
  have hs := System.mono (sdiff_mem C.sys.coords I.mem)
    (interval_sub (fun _ h ↦ h : i ⊆ i) K.sub) (hP.suffix K.mem I.mem)
  obtain ⟨w, hw, hws, hwv⟩ := (System.compat_iff hs hv).mpr
    (fun _ _ _ hk ↦ ha _ _ _ (pair_mem_restrict.mp hk).1)
  have h₀ : ∅ ∈ (C.sys.tail K.mem).P := (C.sys.tail K.mem).one_mem_P
  exact ⟨_, hw, hwv, (I.at_rho K (ZFSet.pair_mem_prod.mpr ⟨hr, hw⟩) ht).mpr
    ⟨_, hp, _, h₀, (plain_reads _ he _ h₀ (.refl h₀) _ hp _ ht).mpr hf,
      .refl hr, ZFSet.empty_subset _, (System.le_iff.mp hws).2.2⟩⟩

/-- A matching condition forces truth of the reading at its exact prefix. -/
theorem Reads.cut (hr : Reads I.poset (C.sys.tail I.mem) T (projected K i T E) F v)
    (ht : T ∈ M.carrier) (he : Code K.poset T E) (hx : x ∈ T)
    (hv : v ∈ (C.sys.tail I.mem).P) (hp : p ∈ K.poset.P)
    (ha : Agree (guide p C.indices) v) (hf : CaptureEvents.Forces K.poset E p x) :
    CaptureEvents.Forces I.poset F (restrict p i) x := by
  obtain ⟨w, hw, hwv, h⟩ := project_at I he hx hv hp ha hf
  have hc := I.rho_code K ht (plain_mem K.poset (C.sys.tail K.mem) ht _ he.mem)
  exact (hr _ hw hwv _ (I.mem_iff.mpr ((K.mem_iff.mp hp).cut I.mem)) _ hx).mp (hc.forces h)

/-- A condition forcing the reading lifts to a witness with any consistent tail guide. -/
theorem Reads.realize (hr : Reads I.poset (C.sys.tail I.mem) T (projected K i T E) F v)
    (hi : i ⊆ δ) (hs : C.Sound f δ) (hm : Mixing K) (ht : T ∈ M.carrier)
    (he : Code K.poset T E) (hx : x ∈ T) (hv : v ∈ (C.sys.tail I.mem).P)
    (hw : w ∈ CapturePatterns.patterns M.carrier C.κ C.B wide) (ha : Agree (restrict v δ) w)
    (hR : r ∈ I.poset.P) (hf : CaptureEvents.Forces I.poset F r x) :
    ∃ p ∈ K.poset.P, restrict p i = r ∧
      Agree (restrict (guide p C.indices) (δ \ i)) w ∧ CaptureEvents.Forces K.poset E p x := by
  have hcut : restrict w (δ \ i) ∈ (C.sys.interval I.mem K.mem).P := by
    refine System.mem_poset.mpr ⟨C.sys.cut (sdiff_mem K.mem I.mem) hw, ?_⟩
    rw [dom_restrict]
    exact fun _ h ↦ (ZFSet.mem_inter.mp h).2
  have htail := System.mono (sdiff_mem C.sys.coords I.mem)
    (interval_sub (fun _ h ↦ h : i ⊆ i) K.sub) hcut
  obtain ⟨q, hq, hqv, hqw⟩ := (System.compat_iff hv htail).mpr (by
    intro k a b hk hk'
    obtain ⟨hb, hd⟩ := pair_mem_restrict.mp hk'
    exact ha k a b (pair_mem_restrict.mpr ⟨hk, (ZFSet.mem_sdiff.mp hd).1⟩) hb)
  obtain ⟨H, hH, hqH⟩ := exists_generic M _ hq
  have hpat := pattern_of_generic (C := C) (hi := I.mem) hH
  have support := (hr.support hv hpat.fn
    (fun _ h ↦ System.sub_total hH hqH ((System.le_iff.mp hqv).2.2 h)) hR hx).mpr hf
  obtain ⟨p, hp, hpr, hmatch, hE⟩ := hm.realize I hi hs ht hx (plain_code _ ht he)
    hpat hR support
  have h₀ : ∅ ∈ (C.sys.tail K.mem).P := (C.sys.tail K.mem).one_mem_P
  refine ⟨p, hp, hpr, ?_,
    ((plain_reads _ he).support h₀ hpat.fn (ZFSet.empty_subset _) hp hx).mp hE⟩
  intro k a b hk hk'
  exact hpat.fn.2 k a b (hmatch hk) (System.sub_total hH hqH ((System.le_iff.mp hqw).2.2
    (pair_mem_restrict.mpr ⟨hk', (pair_mem_restrict.mp hk).2⟩)))

/-- A stronger prefix forcing the reading yields an extension forcing the event. -/
theorem Reads.extend (hr : Reads I.poset (C.sys.tail I.mem) T (projected K i T E) F v)
    (hi : i ⊆ δ) (hs : C.Sound f δ) (hm : Mixing K) (ht : T ∈ M.carrier)
    (he : Code K.poset T E) (hx : x ∈ T) (hv : v ∈ (C.sys.tail I.mem).P)
    (hp : p ∈ K.poset.P) (ha : Agree (guide p C.indices) v)
    (hl : I.poset.Le r (restrict p i)) (hf : CaptureEvents.Forces I.poset F r x) :
    ∃ q, K.poset.Le q p ∧ restrict q i = r ∧ CaptureEvents.Forces K.poset E q x := by
  have hP := K.mem_iff.mp hp
  obtain ⟨q, hq, heq, hag, hf⟩ := hr.realize hi hs hm ht he hx hv hP.pattern
    (fun _ _ _ hk ↦ ha.symm _ _ _ (pair_mem_restrict.mp hk).1) hl.mem_left hf
  have hl' : I.poset.Le r (restrict q i) := heq.symm ▸ .refl hl.mem_left
  obtain ⟨s, hsp, hsq, hsr, -⟩ := K.meet_over I hi hP (K.mem_iff.mp hq) hl hl'
    fun _ _ _ hk ↦ hag.symm _ _ _ (pair_mem_restrict.mp hk).1
  exact ⟨s, hsp, hsr, hf.mono hsq⟩

end TopologyByExample.Forcing.CaptureLocate
