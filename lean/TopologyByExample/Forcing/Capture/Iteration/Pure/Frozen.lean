/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Active
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Antichains

/-!
# A suffix pattern fixing an entire decision

The active part is countable, so one member of the filter covers its
tails. A further refinement guarantees that no other tail of the
antichain can be compatible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k f p q r w z y a b t s E A X Y : ZFSet.{u}}

open CaptureEvents CapturePatterns CaptureStart

/-- One member of the suffix filter decides the compatibility of
every member of a product antichain. -/
theorem Pattern.spans (hs : C.Pattern i s) {I : C.Iter f i}
    (D : I.Decision E t A) (hc : C.Sound f i) :
    ∃ y ∈ (C.sys.tail I.mem).P, y ⊆ s ∧ Spans (ran A) y := by
  cases wide
  · obtain ⟨y, hy, hys, hd⟩ := hs.decisions D hc
    exact ⟨_, hy, hys, D.spans hd⟩
  have hH := hs.generic rfl I.mem
  obtain ⟨B, hb, hs', hbc, ha⟩ := D.active hs hc
  have hr : ran B ⊆ (C.sys.tail I.mem).P := fun _ h ↦
    (ZFSet.pair_mem_prod.mp (D.max.1.1 (hs' (mem_ran.mp h).choose_spec))).2
  have hcnt : IsCountableIn V (support (ran B)) :=
    hasInjectionIn_dom_sUnion omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      (ran_mem hb) (ran_countable hb hbc)
      (fun _ h ↦ C.sys.countable (System.mem_poset.mp (hr h)).1)
  have hsub : support (ran B) ⊆ C.κ \ i := by
    intro k hk
    obtain ⟨_, hw, hk⟩ := mem_support.mp hk
    exact (System.mem_poset.mp (hr hw)).2 hk
  obtain ⟨q, hq, hq'⟩ := System.covers hH (support_mem (ran_mem hb))
    (fun _ h ↦ (ZFSet.mem_sdiff.mp (hsub h)).1) hsub hcnt
  have hB := ran_mem hb
  have hA := ran_mem D.mem
  have hd : Definable1 V fun t ↦ ∀ w ∈ ran A, w ⊆ t → w ∈ ran B := by zfdef
  obtain ⟨r, hr, hr'⟩ := eventually_below hH hd fun _ ht w hw h ↦ by
    obtain ⟨p, hp⟩ := mem_ran.mp hw
    exact mem_ran.mpr ⟨p, ha p w hp (fun _ hx ↦ ht.2 (h hx))⟩
  obtain ⟨y, hy, hyq, hyr⟩ := hH.directed hq hr
  refine ⟨_, hy.1, hy.2, fun w hw h ↦ ?_⟩
  have hw' := (ZFSet.pair_mem_prod.mp (D.max.1.1 (mem_ran.mp hw).choose_spec)).2
  obtain ⟨u, hu, huy, huw⟩ := (System.compat_iff (hH.subset hy) hw').mpr h
  have hB' := hr' u hu (huy.trans hyr) w hw (System.le_iff.mp huw).2.2
  have hqy : q ⊆ y := (System.le_iff.mp hyq).2.2
  have hwq : (C.sys.tail I.mem).Le q w :=
    System.le_of_compat (hH.subset hq) hw' ⟨u, hu, huy.trans hyq, huw⟩
      (fun _ hk ↦ hq' (mem_support.mpr ⟨w, hB', hk⟩))
  exact fun _ h ↦ hqy ((System.le_iff.mp hwq).2.2 h)

end Plan

end TopologyByExample.Forcing.CaptureIteration
