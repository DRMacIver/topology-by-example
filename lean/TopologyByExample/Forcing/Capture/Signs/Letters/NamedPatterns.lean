/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Locate.Support
public import TopologyByExample.Forcing.Capture.Iteration.Pure.PatternTruth
public import TopologyByExample.Forcing.Capture.Iteration.Succ.Read

/-!
# Reading generated tests at an assignment

The freezing argument works on any ground basis. A single ordinary
name therefore reads all the columns of a generated test, including
the graph of a family of configuration names.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureTraces CaptureEvents
open CaptureIteration CaptureIteration.Plan CapturePatterns CaptureStart

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i f s T K E y : ZFSet.{u}} {I : C.Iter f i}

namespace CaptureSucc

/-- Freezing a name over a generated algebra preserves the basis. -/
theorem Settles.named {C : Plan M.carrier} {I : C.Iter f i}
    (h : Settles I T E y) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hb : Basis M.carrier T K) (he : Named I.augmented T K E)
    (hy : y ∈ (C.sys.tail I.mem).P) : Named I.poset T K (freeze I y T E) := by
  have hf := freeze_code (I := I) hy hb.domain he.mem
  refine ⟨hf, fun G hG ↦ ?_⟩
  have hv : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  let Q : ForcingPoset (M.extend _ hG).carrier := (C.sys.tail I.mem).lift hv
  obtain ⟨H, hH, hy'⟩ := exists_generic (M.extend _ hG) Q hy
  have hfix := joint_fixed hc hG hH
  have eq : eval T (freeze I y T E) G = eval T E (joint G H) := by
    ext t
    rw [hf.eval_iff, he.eval_iff, h.happens hb.domain he.toCode hG hH hy']
  rw [eq, ← hfix.generated_eq (hb.mono hv)]
  exact he.test _ (joint_generic hG hH)

end CaptureSucc

namespace CaptureIteration.Plan

/-- Read all columns of a generated test at a fixed tail assignment. -/
theorem Sound.read_named (h : C.Sound f i) (hb : Basis M.carrier T K)
    (he : Named I.augmented T K E) (hs : C.Pattern i s) :
    ∃ F, Named I.poset T K F ∧ ∀ t ∈ T, ∀ p ∈ I.poset.P,
      I.Supported s E p t ↔ CaptureEvents.Forces I.poset F p t := by
  cases wide
  · obtain ⟨_, hv, hsub, hcnt, hh⟩ := CaptureSucc.countable_tail h hb he
    obtain ⟨y, hy, hys, hd⟩ := hs.covers _ hv hsub hcnt
    have ha := hh _ hy hd
    exact ⟨_, ha.named h hb he hy, fun _ ht _ _ ↦ ha.supported hy hs.fn hys ht⟩
  have hg := hs.generic rfl I.mem
  obtain ⟨hc, hthin⟩ := h.stable rfl I _ hg
  have hccc : HasCCC (M.extend _ hg).carrier (I.poset.lift hc.sub) :=
    fun _ ha h ↦ hthin _ ha h.1 h.2
  obtain ⟨y, ⟨hy, hys⟩, F, hf, hr⟩ := CaptureLocate.read_named hg hc hccc hb he
  exact ⟨F, hf, fun _ ht _ hp ↦ hr.support hy hs.fn hys hp ht⟩

namespace Iter

variable (I : C.Iter f i) (hc : C.Sound f i) (hs : C.Pattern i s)

include hc hs

/-- The reading agrees with the original at all prefix generics. -/
theorem follows_named (hb : Basis M.carrier T K) (he : Named I.augmented T K E) :
    ∃ F, Named I.poset T K F ∧ ∀ G, IsGeneric I.poset G → ∀ t ∈ T,
      Happens F G t ↔ Happens E (joint G (C.follows i s)) t := by
  obtain ⟨F, hf, hr⟩ := hc.read_named hb he hs
  refine ⟨F, hf, fun G hg t ht ↦ ?_⟩
  have ht' := trans hb.domain ht
  rw [← I.seen_joint hg hs hc ht' he.toCode]
  constructor
  · rintro ⟨p, hp, ha⟩
    exact ⟨p, hp, (hr t ht p (hg.subset hp)).mpr (hf.forces ha)⟩
  rintro ⟨p, hp, ha⟩
  exact ((hr t ht p (hg.subset hp)).mp ha).truth hf.mem ht' hg hp

end Iter

end CaptureIteration.Plan

end TopologyByExample.Forcing
