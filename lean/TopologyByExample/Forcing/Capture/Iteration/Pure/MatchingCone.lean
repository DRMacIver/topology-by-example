/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Atomic
public import TopologyByExample.Forcing.Capture.Iteration.Basic.DensePull
public import TopologyByExample.Forcing.Capture.Iteration.Pure.OneStep

/-!
# Pure decisions at an atomic guide

Suppose one can designate a condition matching the given guide and
restore that guide below any extension without changing the prefix.
In the quotient the designated condition is an atom. The corresponding
generic realizes every pure answer and witnesses one side of every
question, including those involving the remaining pattern.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CaptureEvents CapturePatterns

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j f s T E t p q : ZFSet.{u}} {G K : Set ZFSet.{u}}
  {I : C.Iter f i} {J : C.Iter f j}

/-- All stronger conditions can be made to match without changing the prefix. -/
structure MatchingCone (J : C.Iter f j) (i s p : ZFSet.{u}) : Prop where
  /-- The designated condition is legal. -/
  mem : p ∈ J.poset.P
  /-- There are no constraints on the prefix. -/
  cut : restrict p i = ∅
  /-- The designated condition uses only the prescribed letters. -/
  letters : Matches i j s p C.indices
  /-- The prescribed letters can still be realized after any strengthening. -/
  restore : ∀ q, J.poset.Le q p → ∃ r, J.poset.Le r q ∧ restrict r i = restrict q i ∧
    Matches i j s r C.indices

/-- Every pattern is represented by a matching cone. -/
def AtomicGuides (_I : C.Iter f i) (J : C.Iter f j) : Prop :=
  ∀ s, C.Pattern i s → ∃ p, MatchingCone J i s p

namespace MatchingCone

variable (h : MatchingCone J i s p) (hi : i ⊆ j) (hs : C.Pattern i s)
  (hg : IsGeneric I.poset G) (hk : IsGeneric (J.quotient I hg) K)

include h in
/-- The designated condition is available over every prefix generic. -/
theorem remaining : p ∈ (J.quotient I hg).P :=
  (J.mem_quotient I hg).mpr ⟨J.mem_iff.mp h.mem, by rw [h.cut]; exact hg.one_mem⟩

include h in
/-- Restoration remains possible in the quotient. -/
theorem refine_match (hq : (J.quotient I hg).Le q p) :
    ∃ r, (J.quotient I hg).Le r q ∧ Matches i j s r C.indices := by
  obtain ⟨r, hr, he, hr'⟩ := h.restore _ ((J.quotient_le I hg).mp hq).2.2
  have hrg : restrict r i ∈ G := he.symm ▸ ((J.mem_quotient I hg).mp hq.mem_left).2
  exact ⟨r, (J.quotient_le I hg).mpr ⟨(J.mem_quotient I hg).mpr
    ⟨J.mem_iff.mp hr.mem_left, hrg⟩, hq.mem_left, hr⟩, hr'⟩

include h hi hs in
/-- The cone represents an atom in the quotient. -/
theorem atomic : (J.quotient I hg).AtomicBelow p := by
  intro a b ha hb
  obtain ⟨u, hu, hu'⟩ := h.refine_match hg ha
  obtain ⟨v, hv, hv'⟩ := h.refine_match hg hb
  obtain ⟨huv, hug⟩ := (J.mem_quotient I hg).mp hu.mem_left
  obtain ⟨hvv, hvg⟩ := (J.mem_quotient I hg).mp hv.mem_left
  obtain ⟨r, hru, hrv, hrg, -⟩ := J.meet_generic I hi hg huv hvv hug hvg (hu'.agree hv' hs.fn)
  have hr := (J.mem_quotient I hg).mpr ⟨J.mem_iff.mp hru.mem_left, hrg⟩
  exact ⟨r, hr, ((J.quotient_le I hg).mpr ⟨hr, hu.mem_left, hru⟩).trans hu,
    ((J.quotient_le I hg).mpr ⟨hr, hv.mem_left, hrv⟩).trans hv⟩

include h hi hs hk in
/-- Every other matching condition belongs to the generic through the atom. -/
theorem accepts (hp : p ∈ K) (hq : q ∈ J.poset.P) (hqg : restrict q i ∈ G)
    (hqs : Matches i j s q C.indices) : q ∈ K := by
  obtain ⟨r, hrq, hrp, hrg, -⟩ := J.meet_generic I hi hg (J.mem_iff.mp hq)
    (J.mem_iff.mp h.mem) hqg (by rw [h.cut]; exact hg.one_mem) (hqs.agree h.letters hs.fn)
  have hr := (J.mem_quotient I hg).mpr ⟨J.mem_iff.mp hrq.mem_left, hrg⟩
  exact (hk.mem_iff_compat_of_atom hp (h.atomic hi hs hg)).mpr
    ⟨r, hr, (J.quotient_le I hg).mpr
      ⟨hr, (J.mem_quotient I hg).mpr ⟨J.mem_iff.mp hq, hqg⟩, hrq⟩,
      (J.quotient_le I hg).mpr ⟨hr, hk.subset hp, hrp⟩⟩

include h hi hk in
/-- Every event in the quotient generic has a matching witness. -/
theorem hit (hp : p ∈ K) (he : Code J.poset T E) (ht : Happens E K t) :
    ∃ r ∈ J.poset.P, restrict r i ∈ G ∧ Matches i j s r C.indices ∧
      CaptureEvents.Forces J.poset E r t := by
  obtain ⟨q, hq, hqp, hq'⟩ := he.meet (J.from_quotient I hi hg hk).toIsFilter hp ht
  obtain ⟨r, hr, hr', hrs⟩ := h.restore _ hqp
  exact ⟨_, hr.mem_left, hr'.symm ▸ ((J.mem_quotient I hg).mp (hk.subset hq)).2,
    hrs, he.forces (he.down hr hq')⟩

include h hi hs hk in
/-- The quotient generic at the prescribed guide adds nothing to the prefix model. -/
theorem extension (hp : p ∈ K) :
    (M.extend _ (J.from_quotient I hi hg hk)).carrier = (M.extend _ hg).carrier := by
  rw [J.from_quotient_extension I hi hg hk]
  exact hk.extension_of_atom hp (h.atomic hi hs hg)

end MatchingCone

/-- Atomic guides supply pure decisions on the interval. -/
theorem AtomicGuides.answers (h : AtomicGuides I J) (hi : i ⊆ j) (hc : C.Sound f j) :
    Answers I J := by
  intro s hs G hg T E t ht ht' he
  obtain ⟨p, hp⟩ := h _ hs
  obtain ⟨K, hk, hpk⟩ := exists_generic (M.extend _ hg) _ (hp.remaining hg)
  obtain ⟨A, D⟩ := J.decision he.mem (trans ht ht')
  obtain ⟨y, hy, hys, hd⟩ := (hs.tail I.mem J.mem hi).spans D hc
  have lift (F : ZFSet.{u}) (hf : Code J.augmented T F) (h : Happens (J.slice y T F) K t) :
      J.Witness i G s F t := by
    obtain ⟨q, hq, hqg, hqs, hforce⟩ := hp.hit hi hg hk hpk (J.slice_code hy ht hf) h
    exact ⟨_, hq, hqg, hqs, y, hy, hys, J.forces_of_slice hf hforce⟩
  exact (D.slices (J.from_quotient I hi hg hk) hy hd ht ht' he).imp (lift _ he)
    (lift _ (opposite_code _ ht he.mem))

end TopologyByExample.Forcing.CaptureIteration.Plan
