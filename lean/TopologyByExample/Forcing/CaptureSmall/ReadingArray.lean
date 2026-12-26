/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmall.JointPositions
public import TopologyByExample.Forcing.CaptureEvents.Code

/-!
# Reading a label from countably many tests

Each test in a countable family carries a single label. Read its label at every
point where the tests containing the point agree. A default label deals with
both conflicts and gaps. The resulting map is a total array of tests even when
the alphabet itself fails to be a test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Capture.Trace CaptureEvents CaptureSmall CaptureSmall.Germ

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B D T E p q z t y : ZFSet.{u}}

/-- A countable union of binary tests with an internal definition. -/
theorem Capture.Trace.Stored.binary_union (h : Stored V S B) (a : Algebra S B)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : D ∈ V) (hc : IsCountableIn V D) (hr : Definable3 V R)
    (ht : ∀ p ∈ D, Binary S B (R p)) :
    Binary S B fun z y ↦ ∃ p ∈ D, R p z y := by
  let U p w := ∃ z ∈ S, ∃ y ∈ S, w = ZFSet.pair z y ∧ R p z y
  have hs := h.domain
  have hu : Definable2 V U := by unfold U; zfdef [hr]
  have hv (p) (hp : p ∈ D) : Test S B (U p) := by
    have h' := ht p hp
    have hU : Unary S B (U p) := by unfold U; trace_def a [h']
    exact hU.test
  refine Read.of_iff a.toDomain (binary_row a (h.union hd hc hu hv)) fun ρ hρ ↦ ?_
  rw [row, ZFSet.mem_sep, and_iff_right (a.pair (hρ 0) (hρ 1))]
  refine exists_congr fun p ↦ and_congr_right fun _ ↦ ⟨?_, fun h ↦
    ⟨_, hρ 0, _, hρ 1, rfl, h⟩⟩
  rintro ⟨z, -, y, -, he, hh⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact hh

namespace CaptureEvents

/-- A deciding condition contains the point and agrees with all the other
deciding conditions that contain it. -/
def ReadsAt (D T E p z : ZFSet.{u}) :=
  z ∈ p ∧ ¬ ∃ q ∈ D, z ∈ q ∧ ¬ ∃ y ∈ T, At E p y ∧ At E q y

private theorem readsAt_def (hd : D ∈ V) (ht : T ∈ V) (he : E ∈ V) :
    Definable2 V (ReadsAt D T E) := by unfold ReadsAt At; zfdef

private theorem readsAt_test (h : Stored V S B) (a : Algebra S B) (hd : D ∈ V)
    (hc : IsCountableIn V D) (hb : D ⊆ B) (ht : T ∈ V) (he : E ∈ V) (hp : p ∈ D) :
    Test S B (ReadsAt D T E p) := by
  have hp' := trans hd hp
  have hr : Definable2 V fun q z ↦ z ∈ q ∧ ¬ ∃ y ∈ T, At E p y ∧ At E q y := by
    unfold At
    zfdef
  refine a.conj (a.pred (hb hp) .var) (a.neg (h.union hd hc hr fun q hq ↦ ?_))
  by_cases h : ∃ y ∈ T, At E p y ∧ At E q y
  · exact (a.neg (a.eq .var .var)).of_iff fun _ _ ↦
      iff_of_false (fun e ↦ e rfl) (fun hh ↦ hh.2 h)
  exact (a.pred (hb hq) .var).of_iff fun _ _ ↦ (and_iff_left h).symm

private def Reading (D T E t z y : ZFSet.{u}) :=
  (∃ p ∈ D, ReadsAt D T E p z ∧ At E p y) ∨ ((¬ ∃ p ∈ D, ReadsAt D T E p z) ∧ y = t)

private theorem reading_test (h : Stored V S B) (a : Algebra S B) (hd : D ∈ V)
    (hc : IsCountableIn V D) (hb : D ⊆ B) (ht : T ∈ V) (he : E ∈ V)
    (hs : T ⊆ S) (ht' : t ∈ T)
    (hu : ∀ p ∈ D, ∃ y ∈ T, ∀ v, At E p v ↔ v = y) :
    Binary S B (Reading D T E t) := by
  have hr := readsAt_def hd ht he
  have ha (p) (hp : p ∈ D) := readsAt_test h a hd hc hb ht he hp
  have hex := (h.union hd hc hr ha).unary a
  have hv : Binary S B fun z y ↦ ∃ p ∈ D, ReadsAt D T E p z ∧ At E p y := by
    have hd' : Definable3 V fun p z y ↦ ReadsAt D T E p z ∧ At E p y := by
      unfold At
      zfdef [hr]
    refine h.binary_union a hd hc hd' fun p hp ↦ ?_
    obtain ⟨v, hv, heq⟩ := hu p hp
    have hp' := (ha p hp).unary a
    exact Read.and a hp' (Read.of_iff a.toDomain (Read.eq a (.var 1) (.const (hs hv)))
      fun _ _ ↦ (heq _).symm)
  exact Read.or a hv (Read.and a (Read.not a hex) (Read.eq a (.var 1) (.const (hs ht'))))

private theorem reading_mem (ht : t ∈ T) (hu : ∀ p ∈ D, ∃ y ∈ T, ∀ v, At E p v ↔ v = y)
    (hr : Reading D T E t z y) : y ∈ T := by
  rcases hr with ⟨p, hp, -, hy⟩ | ⟨-, rfl⟩
  · obtain ⟨v, hv, he⟩ := hu p hp
    exact (he y).mp hy ▸ hv
  exact ht

private theorem reading_value (hu : ∀ p ∈ D, ∃ y ∈ T, ∀ v, At E p v ↔ v = y)
    (hp : p ∈ D) (h : ReadsAt D T E p z) (hy : At E p y) {v}
    (hr : Reading D T E t z v) : v = y := by
  rcases hr with ⟨q, hq, hq', hv⟩ | ⟨hh, -⟩
  · have ha := not_not.mp fun hn ↦ h.2 ⟨q, hq, hq'.1, hn⟩
    obtain ⟨w, -, hw, hw'⟩ := ha
    obtain ⟨i, -, hi⟩ := hu p hp
    obtain ⟨j, -, hj⟩ := hu q hq
    exact ((hj v).mp hv).trans (((hj w).mp hw').symm.trans
      (((hi w).mp hw).trans ((hi y).mp hy).symm))
  exact (hh ⟨p, hp, h⟩).elim

/-- Extend an internal countable family of labelled tests to a total array,
agreeing with every unambiguous reading. -/
theorem reading_array (h : Stored V S B) (a : Algebra S B) (hd : D ∈ V)
    (hc : IsCountableIn V D) (hb : D ⊆ B) (ht : T ∈ V) (he : E ∈ V)
    (hs : T ⊆ S) (ht' : t ∈ T) (hu : ∀ p ∈ D, ∃ y ∈ T, ∀ v, At E p v ↔ v = y) :
    ∃ f ∈ arraysOn S B S, ∀ x ∈ S, ∀ z ∈ S, atLetter f x z ∈ T ∧
      ∀ p ∈ D, ReadsAt D T E p z → ∀ y, At E p y → atLetter f x z = y := by
  have hr : Ternary S B fun _ z y ↦ Reading D T E t z y := by
    have hr' := reading_test h a hd hc hb ht he hs ht' hu
    trace_def a [hr']
  have hv (x) (_ : x ∈ S) (z) (_ : z ∈ S) : ∃! y, y ∈ S ∧ Reading D T E t z y := by
    by_cases hz : ∃ p ∈ D, ReadsAt D T E p z
    · obtain ⟨p, hp, hz⟩ := hz
      obtain ⟨y, hy, heq⟩ := hu p hp
      have hh := (heq y).mpr rfl
      exact ⟨y, ⟨hs hy, .inl ⟨p, hp, hz, hh⟩⟩, fun _ hh' ↦ reading_value hu hp hz hh hh'.2⟩
    refine ⟨t, ⟨hs ht', .inr ⟨hz, rfl⟩⟩, fun y hy ↦ ?_⟩
    exact hy.2.elim (fun ⟨p, hp, h, _⟩ ↦ (hz ⟨p, hp, h⟩).elim) And.right
  obtain ⟨f, hf, hh⟩ := joint_array a hr hv
  exact ⟨f, hf, fun x hx z hz ↦ ⟨reading_mem ht' hu (hh x hx z hz),
    fun _ hp hr _ hy ↦ reading_value hu hp hr hy (hh x hx z hz)⟩⟩

end CaptureEvents

end TopologyByExample.Forcing
