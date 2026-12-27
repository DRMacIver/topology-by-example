/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Factor
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Interval
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Meet
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Splice

/-!
# Amalgamation over a fixed prefix

Two conditions with agreeing guides in the suffix can be extended
simultaneously whenever the prefixes can. The prefix of the common
extension is exactly the prescribed common stronger prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k f g p q r e e' e'' n ξ η : ZFSet.{u}}

open CapturePatterns

/-- Passing from two conditions to shorter guides at a cut. -/
theorem Valid.suffix (hp : C.Valid i p) (hi : i ∈ V) (hj : j ∈ V) :
    restrict (guide p C.indices) (i \ j) ∈ (C.sys.interval hj hi).P :=
  System.restriction _ (hp.guide_mem hi)

/-- Agreement on the tail suffices once a common prefix has been attached. -/
theorem agree_splice (hr : C.Valid j r)
    (h : Agree (restrict (guide p C.indices) (i \ j)) (restrict (guide q C.indices) (i \ j))) :
    Agree (guide (splice i j p r) C.indices) (guide (splice i j q r) C.indices) := by
  rw [splice, splice, guide_union, guide_union, guide_restrict, guide_restrict]
  intro k a b ha hb
  have hn (a b : ZFSet.{u}) {s : ZFSet.{u}} (ha : ZFSet.pair k a ∈ guide r C.indices)
      (hb : ZFSet.pair k b ∈ restrict s (i \ j)) : False :=
    (ZFSet.mem_sdiff.mp (pair_mem_restrict.mp hb).2).2
      (hr.bound (hr.dom_eq ▸ mem_dom.mpr ⟨a, ha⟩))
  rcases ZFSet.mem_union.mp ha with ha | ha <;> rcases ZFSet.mem_union.mp hb with hb | hb
  exacts [(C.sys.function hr.pattern).2 k a b ha hb, (hn a b ha hb).elim, (hn b a hb ha).elim,
    h k a b ha hb]

namespace Iter

variable (I : C.Iter f i) (J : C.Iter f j)
include I J

/-- Amalgamate over the given common stronger prefix, taking the union of the tail guides. -/
theorem meet_over (h : j ⊆ i) (hp : C.Valid i p) (hq : C.Valid i q)
    (hp' : J.poset.Le r (restrict p j)) (hq' : J.poset.Le r (restrict q j))
    (ha : Agree (restrict (guide p C.indices) (i \ j)) (restrict (guide q C.indices) (i \ j))) :
    ∃ s, I.poset.Le s p ∧ I.poset.Le s q ∧ restrict s j = r ∧
      restrict (guide s C.indices) (i \ j) =
        restrict (guide p C.indices) (i \ j) ∪ restrict (guide q C.indices) (i \ j) := by
  have hr := J.mem_iff.mp hp'.mem_left
  have h₁ := hp.splice hr I.mem J.mem h
  have h₂ := hq.splice hr I.mem J.mem h
  have he : restrict (splice i j p r) j = restrict (splice i j q r) j :=
    (splice_cut hr).trans (splice_cut hr).symm
  obtain ⟨s, hsp, hsq, hs, hsr⟩ := I.meet_cut h₁ h₂ (agree_splice hr ha) he
  refine ⟨s, I.poset.le_trans hsp (I.splice_le J h hp hp'),
    I.poset.le_trans hsq (I.splice_le J h hq hq'), hsr.trans (splice_cut hr), ?_⟩
  have he' (u v : ZFSet.{u}) : restrict (u ∪ v) (i \ j) =
      restrict u (i \ j) ∪ restrict v (i \ j) := by
    ext z
    simp only [mem_restrict, ZFSet.mem_union, or_and_right]
  rw [hs, he', ← guide_restrict, ← guide_restrict, splice_tail hr, splice_tail hr,
    guide_restrict, guide_restrict]

/-- A common prefix in a filter suffices for simultaneous extension over that filter. -/
theorem meet_generic (h : j ⊆ i) {G : Set ZFSet.{u}} (hG : IsGeneric J.poset G)
    (hp : C.Valid i p) (hq : C.Valid i q) (hp' : restrict p j ∈ G) (hq' : restrict q j ∈ G)
    (ha : Agree (restrict (guide p C.indices) (i \ j)) (restrict (guide q C.indices) (i \ j))) :
    ∃ s, I.poset.Le s p ∧ I.poset.Le s q ∧ restrict s j ∈ G ∧
      restrict (guide s C.indices) (i \ j) =
        restrict (guide p C.indices) (i \ j) ∪ restrict (guide q C.indices) (i \ j) := by
  obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp' hq'
  obtain ⟨s, hsp, hsq, he, hsg⟩ := I.meet_over J h hp hq hrp hrq ha
  exact ⟨s, hsp, hsq, he.symm ▸ hr, hsg⟩

end Iter

end Plan

end TopologyByExample.Forcing.CaptureIteration
