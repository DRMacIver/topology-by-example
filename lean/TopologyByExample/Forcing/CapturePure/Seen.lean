/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CapturePure.ProjectedDecision

/-!
# Evaluating events along one pattern

A generic for the prefix need not be generic over the pattern. After a
single old pattern covering the decision has been fixed, the truth value
is given by an event on the prefix alone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C : Plan V}
variable {i j k ℓ f p q r a b u w s t T E F Z d A X y v z : ZFSet.{u}}

open CaptureEvents CapturePatterns

variable {G H : Set ZFSet.{u}}

/-- Forcing a complement excludes every direct witness. -/
theorem refutes_of_complement {P : ForcingPoset V} (hE : Code P T E)
    (h : CaptureEvents.Forces P (opposite P T E) p t) : Refutes P E p t := by
  intro q hq hl ha
  obtain ⟨r, hr, hl', hb⟩ := h _ hq hl
  exact (at_opposite.mp hb).2.2 r hr (.refl hr) (hE.down hl' ha)

namespace Iter

/-- A supported condition belongs to the prefix filter. -/
def Seen (I : C.Iter f i) (s E : ZFSet.{u}) (G : Set ZFSet.{u}) (t : ZFSet.{u}) :=
  ∃ p ∈ G, I.Supported s E p t

variable {I : C.Iter f i} {J : C.Iter f j}

/-- A single pattern covering the deciding antichain suffices for all positive answers. -/
theorem Decision.forces_iff (D : I.Decision E t A) (hs : IsFunction s)
    (hy : y ∈ (C.sys.tail I.mem).P) (hys : y ⊆ s) (hd : support (ran A) ⊆ dom y)
    (hE : Code I.augmented T E) :
    CaptureEvents.Forces I.augmented E (ZFSet.pair p y) t ↔ I.Supported s E p t := by
  refine ⟨fun h ↦ ⟨y, hy, hys, h⟩, fun h v hv hl ↦ ?_⟩
  obtain ⟨a, ha, r, hr, h₁, h₂⟩ := D.max.2 v hv
  obtain ⟨q, -, w, -, rfl⟩ := ZFSet.mem_prod.mp (D.max.1.1 ha)
  obtain ⟨x, hx, z, hz, rfl⟩ := ZFSet.mem_prod.mp hr
  obtain ⟨h₁', hy'⟩ := prodPoset_le_iff.mp (h₁.trans hl)
  obtain ⟨h₂', hw'⟩ := prodPoset_le_iff.mp h₂
  have hw := (System.le_iff.mp (D.covers hy hd ha ⟨z, hz, hy', hw'⟩)).2.2
  exact ⟨_, h₁.mem_left, h₁, hE.down h₂ (D.positive hs h ⟨x, hx, h₁', h₂'⟩ ha
    (fun _ he ↦ hys (hw he)))⟩

/-- Two supported events cannot give opposite answers at compatible conditions. -/
theorem Supported.excludes (h : I.Supported s E p t) (hs : IsFunction s)
    (hE : Code I.augmented T E) (hc : I.poset.Compat p q) :
    ¬ I.Supported s (opposite I.augmented T E) q t := by
  rintro ⟨w, hw, hws, h'⟩
  exact h.not_refuted hs hc hw hws (refutes_of_complement hE h')

/-- A prefix generic filter chooses exactly one side of a decision over a pattern. -/
theorem seen_opposite (I : C.Iter f i) (hG : IsGeneric I.poset G) (hs : C.Pattern i s)
    (hc : HasCCC V (C.sys.poset C.sys.coords)) (hT : T ∈ V) (ht : t ∈ T)
    (hE : Code I.augmented T E) :
    I.Seen s (opposite I.augmented T E) G t ↔ ¬ I.Seen s E G t := by
  constructor
  · rintro ⟨q, hq, h⟩ ⟨p, hp, h'⟩
    exact h'.excludes hs.fn hE (hG.toIsFilter.compat hp hq) h
  intro hn
  obtain ⟨A, D⟩ := I.decision hE.mem (trans hT ht)
  obtain ⟨y, hy, hys, hd⟩ := hs.decisions D hc
  obtain ⟨p, hp, w, ha, hw⟩ := D.hit hy hd hG
  have hpw := D.max.1.1 ha
  have hw' := (ZFSet.pair_mem_prod.mp hpw).2
  have hws : w ⊆ s := fun _ h ↦ hys (hw h)
  rcases D.verdict _ ha with h | h
  · exact (hn ⟨p, hp, w, hw', hws, hE.forces h⟩).elim
  exact ⟨p, hp, w, hw', hws, (opposite_code _ hT hE.mem).forces
    (at_opposite.mpr ⟨hpw, ht, h⟩)⟩

/-- At a jointly generic pair, seeing a supported event agrees with ordinary truth. -/
theorem seen_generic (I : C.Iter f i) (hH : IsGeneric (C.sys.tail I.mem) H)
    (h : IsGeneric I.augmented (joint G H)) (ht : t ∈ V) (hE : Code I.augmented T E) :
    I.Seen (System.total hH) E G t ↔ Happens E (joint G H) t := by
  constructor
  · rintro ⟨p, hp, w, hw, hws, hf⟩
    exact hf.truth hE.mem ht h (mem_joint.mpr ⟨hp, (System.mem_iff_sub_total hH hw).mpr hws⟩)
  rintro ⟨_, ⟨p, hp, w, hw, rfl⟩, ha⟩
  exact ⟨p, hp, w, hH.subset hw, System.sub_total hH hw, hE.forces ha⟩

/-- At the same cut witnesses coincide with supported truth. -/
theorem witness_self (I : C.Iter f i) (hG : IsGeneric I.poset G) :
    I.Witness i G s E t ↔ I.Seen s E G t := by
  constructor
  · rintro ⟨p, hp, hg, -, hf⟩
    rw [(I.mem_iff.mp hp).cut_eq (fun _ h ↦ h)] at hg
    exact ⟨p, hg, hf⟩
  rintro ⟨p, hp, hf⟩
  have hp' := hG.subset hp
  exact ⟨p, hp', by rw [(I.mem_iff.mp hp').cut_eq (fun _ h ↦ h)]; exact hp, matches_refl, hf⟩

/-- The matching witness cannot coexist with a witness for the complement. -/
theorem witness_excludes (I : C.Iter f i) (J : C.Iter f j) (h : i ⊆ j)
    (hG : IsGeneric I.poset G) (hs : IsFunction s) (hE : Code J.augmented T E)
    (hw : J.Witness i G s E t) : ¬ J.Witness i G s (opposite J.augmented T E) t := by
  obtain ⟨p, hp, hg, hm, hf⟩ := hw
  rintro ⟨q, hq, hg', hm', hf'⟩
  obtain ⟨r, h₁, h₂, -⟩ := J.meet_generic I h hG (J.mem_iff.mp hp) (J.mem_iff.mp hq)
    hg hg' (hm.agree hm' hs)
  exact hf.excludes hs hE ⟨r, h₁.mem_left, h₁, h₂⟩ hf'

end Iter

end Plan

end TopologyByExample.Forcing.CaptureIteration
