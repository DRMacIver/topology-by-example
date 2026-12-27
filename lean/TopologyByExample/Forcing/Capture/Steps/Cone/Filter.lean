/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Cone.Countable
public import TopologyByExample.Forcing.Capture.Steps.Cone.Order

/-!
# The generic filter on Borel tests

Evaluation commutes with countable ground-model Boolean operations.
In a ccc cone every internal Boolean value is read by one Borel set.
The filter evaluates a test only on its domain, so the predicate defining
a Borel test need not itself be first-order away from that domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureStart CaptureVertices Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X n p I : ZFSet.{u}}
  {G : Set ZFSet.{u}} {R : ZFSet.{u} → Prop} {S : ZFSet.{u} → ZFSet.{u} → Prop}
  (C : PositiveCone V X n)

theorem restrict_le (hp : p ∈ C.poset.P) (hr : Test V X n R) :
    C.poset.Le (ZFSet.sep R p) p ↔ Positive V X n (ZFSet.sep R p) :=
  C.refine_iff hp (hr.restrict C.ground C.arity_mem (C.borel_of_mem hp)) ZFSet.sep_subset

/-- A Borel test is decided densely. -/
theorem split (hp : p ∈ C.poset.P) (hr : Test V X n R) :
    ∃ q ∈ C.poset.P, C.poset.Le q p ∧ ((∀ z ∈ q, R z) ∨ ∀ z ∈ q, ¬ R z) := by
  by_cases h : Positive V X n (ZFSet.sep R p)
  · have hle := (C.restrict_le hp hr).mpr h
    exact ⟨_, hle.mem_left, hle, .inl fun _ hz ↦ (ZFSet.mem_sep.mp hz).2⟩
  have hle := (C.restrict_le hp (hr.not C.ground C.arity_mem)).mpr ((C.pos hp).remove h)
  exact ⟨_, hle.mem_left, hle, .inr fun _ hz ↦ (ZFSet.mem_sep.mp hz).2⟩

variable (hg : IsGeneric C.poset G)

theorem eventually_congr {Q : ZFSet.{u} → Prop} (h : ∀ z ∈ tuples V X n, R z ↔ Q z) :
    (∀ᶠ z in C.filter hg, R z) ↔ ∀ᶠ z in C.filter hg, Q z :=
  Filter.eventually_congr ((C.eventually_tuple hg).mono h)

theorem eventually_not (hr : Test V X n R) :
    (∀ᶠ z in C.filter hg, ¬ R z) ↔ ¬ ∀ᶠ z in C.filter hg, R z := by
  let A := ZFSet.sep R (tuples V X n)
  have ha : A ∈ V := hr.mem C.ground C.arity_mem
  have he (z) (hz : z ∈ tuples V X n) : z ∈ A ↔ R z :=
    ZFSet.mem_sep.trans (and_iff_right hz)
  rw [← C.eventually_congr hg (fun z hz ↦ not_congr (he z hz)), ← C.eventually_congr hg he]
  exact C.sets.eventually_not_iff hg (by zfdef) fun p hp ↦
    C.split hp (Test.of_borel C.ground C.arity_mem hr)

theorem eventually_ex (hi : I ∈ V) (hc : IsCountableIn V I)
    (hd : Definable2 V S) (hs : ∀ i ∈ I, Test V X n (S i)) :
    (∀ᶠ z in C.filter hg, ∃ i ∈ I, S i z) ↔ ∃ i ∈ I, ∀ᶠ z in C.filter hg, S i z := by
  refine C.sets.eventually_ex_iff hg hi hd fun p hp ha ↦ ?_
  obtain ⟨i, hi, h⟩ := (C.pos hp).cover C.ground C.arity_mem (trans C.poset.P_mem hp)
    hi hc hd ha
  have hle := (C.restrict_le hp (hs i hi)).mpr h
  exact ⟨_, hle.mem_left, hle, i, hi, fun _ hz ↦ (ZFSet.mem_sep.mp hz).2⟩

theorem eventually_all (hi : I ∈ V) (hc : IsCountableIn V I)
    (hd : Definable2 V S) (hs : ∀ i ∈ I, Test V X n (S i)) :
    (∀ᶠ z in C.filter hg, ∀ i ∈ I, S i z) ↔ ∀ i ∈ I, ∀ᶠ z in C.filter hg, S i z := by
  let T i z := ¬ S i z
  have ht (i) (h : i ∈ I) : Test V X n (T i) := (hs i h).not C.ground C.arity_mem
  have hd' : Definable2 V T := hd.not
  have he := C.eventually_not hg (Test.ex C.ground C.arity_mem hi hc hd' ht)
  rw [C.eventually_ex hg hi hc hd' ht] at he
  simp only [T, not_exists, not_and, not_not] at he
  rw [he]
  exact forall_congr' fun i ↦ forall_congr' fun h ↦
    (not_congr (C.eventually_not hg (hs i h))).trans not_not

/-- A Borel representative of any internal value, obtained by taking
the union of a countable antichain. -/
theorem represent (hc : TraceCCC V X) (a : C.poset.completion) :
    ∃ A ∈ borel V X n, ∀ G (hg : IsGeneric C.poset G),
      hg.point a ↔ ∀ᶠ z in C.filter hg, z ∈ A := by
  obtain ⟨D, hd, ha, hcnt, rfl⟩ := ForcingPoset.exists_countable_event (C.ccc hc) a
  have hb : D ⊆ borel V X n := fun _ h ↦ C.borel_of_mem (ha.1 h)
  refine ⟨_, (borel_closed C.ground C.arity_mem).join D hd hb hcnt, fun G hg ↦ ?_⟩
  simp only [IsGeneric.point_event, ZFSet.mem_sUnion]
  rw [C.eventually_ex hg hd hcnt (by zfdef)
    (fun i hi ↦ Test.of_borel C.ground C.arity_mem (hb hi))]
  exact ⟨fun ⟨p, hp, h⟩ ↦ ⟨_, h, C.sets.eventually_mem hg hp⟩, fun ⟨p, h, hp⟩ ↦
    ⟨_, (C.sets.eventually_mem_iff hg (ha.1 h)).mp hp, h⟩⟩

variable {M : CTM.{u}}

/-- A condition admits a generic satisfying a Borel test exactly when its
restriction to that test is positive. -/
theorem possible (C : PositiveCone M.carrier X n) (hp : p ∈ C.poset.P)
    (hr : Test M.carrier X n R) :
    (∃ G, ∃ hg : IsGeneric C.poset G, p ∈ G ∧ ∀ᶠ z in C.filter hg, R z) ↔
      Positive M.carrier X n (ZFSet.sep R p) := by
  constructor
  · rintro ⟨G, hg, h, he⟩
    obtain ⟨q, hq, hs⟩ := (C.sets.eventually_iff hg).mp ((C.sets.eventually_mem hg h).and he)
    exact positive_mono (C.pos (hg.subset hq)) fun _ hz ↦ ZFSet.mem_sep.mpr (hs _ hz)
  intro h
  have hle := (C.restrict_le hp hr).mpr h
  obtain ⟨G, hg, hq⟩ := exists_generic M C.poset hle.mem_left
  exact ⟨G, hg, hg.upward hq hp hle, _, hq, fun _ hz ↦ (ZFSet.mem_sep.mp hz).2⟩

end TopologyByExample.Forcing.PositiveCone
