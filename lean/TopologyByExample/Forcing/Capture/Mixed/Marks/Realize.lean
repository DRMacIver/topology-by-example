/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Bookings
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Union

/-!
# Lower bounds for protected runs

For each generic pattern choose a table valid for it. A booking for
the desired promise in that table gives a tuple still avoiding every
mark in the union. Thus the union itself is a condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

variable {N Q : ZFSet.{u}}

/-- The marks of a condition lie at or below a specified ceiling. -/
def Short (p δ : ZFSet.{u}) : Prop :=
  ∃ z u, p = ZFSet.pair z u ∧ ∃ a F, u = ZFSet.pair a F ∧ Bound a δ

/-- Height restriction on packed conditions. -/
theorem short_pack : Short (pack P A a F) δ ↔ Bound a δ := by
  refine ⟨fun ⟨_, _, e, _, _, e', h⟩ ↦ ?_, fun h ↦ ⟨_, _, rfl, _, _, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
  exact h

/-- The height test is bounded. -/
theorem pure_short (i j : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Short (ρ i) (ρ j) :=
  (PureDelta0.bex_pair i (PureDelta0.bex_pair 0 (pure_bound 1 (j + 4)))).of_iff
    fun _ ↦ Iff.rfl

/-- The series admits the union condition up to the specified height. -/
structure Realized (P : ForcingPoset V) (A δ Q : ZFSet.{u}) : Prop
    extends Series P A Q where
  bound : Bound (marks Q) δ
  condition : Condition P A (marks Q) (pledges Q)

/-- The lower bound obtained by realization. -/
def limit (P : ForcingPoset V) (A Q : ZFSet.{u}) := pack P A (marks Q) (pledges Q)

/-- The lower bound is a condition. -/
theorem Realized.valid (h : Realized P A δ Q) (ha : A ∈ V) :
    limit P A Q ∈ conditions P A := (pack_mem ha).mpr h.condition

/-- The lower bound extends each member of the series. -/
theorem Realized.below (h : Realized P A δ Q) {ha : A ∈ V} (hp : p ∈ Q) :
    (poset P ha).Le (limit P A Q) p := h.le h.condition hp

/-- The lower bound respects every global protection. -/
theorem Realized.clear (h : Realized P A δ Q) (hb : ∀ p ∈ Q, Clear p B) : Clear (limit P A Q) B :=
  clear_pack.mpr (h.free hb)

/-- The lower bound satisfies the height restriction. -/
theorem Realized.short (h : Realized P A δ Q) : Short (limit P A Q) δ := short_pack.mpr h.bound

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- A series which attends to every offer is realized. -/
theorem Offers.realize (h : Offers P A K N δ U) (hn : Pool P A K N δ)
    (hQ : Series P A Q) (hs : Q ⊆ N) (hb : Booked K U Q) : Realized P A δ Q := by
  have hbd : Bound (marks Q) δ := by
    intro c hc
    obtain ⟨_, _, hp, hc⟩ := hQ.mark hc
    exact (hn.room (hs hp)).1 _ hc
  refine ⟨hQ, hbd, hQ.combine hn.family hn.height hbd fun Z hz ↦ ?_⟩
  obtain ⟨a, F, hp, hz⟩ := hQ.pledge hz
  have hzk := hn.known (hs hp) hz
  have hpr := ((pack_mem hn.family).mp (hQ.sub hp)).promise hz
  apply room_of_read hpr
  intro G hg
  obtain ⟨f, hf, h'⟩ := h.covers G hg
  obtain ⟨q, hq, hqz, hh⟩ := hb _ hf _ hzk _ hp (holds_pack.mpr hz)
  obtain ⟨r, hr, he⟩ := h' _ (hs hq) _ hzk hqz
  exact ⟨_, hpr.toCode.eval_iff.mpr ⟨r, hr, he⟩, hQ.free hh⟩

/-- Fusion in any pool, with extra dense duties supplied by the caller. -/
theorem Pool.fuse (h : Pool P A K N δ) (hs : Sound P A) (hf : Quiet P)
    (hx : X ∈ M.carrier) (hsub : canopy M.carrier A K δ ⊆ X)
    (hp : p ∈ N) (hb : B ∈ b3FinSubsetsIn M.carrier X) (hc : Clear p B)
    (hd : Schedule M.carrier N X D) :
    ∃ Q, Run M.carrier N X D p B Q ∧ Realized P A δ Q := by
  obtain ⟨U, hu⟩ := h.offers hs hf
  obtain ⟨E, he, h'⟩ := hu.book h hx hsub
  obtain ⟨Q, hQ⟩ := (hd.union he).run h.mem hx hp hb hc
  exact ⟨_, hQ.restrict fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
    hu.realize h (hQ.series h) (hQ.sub) (h' (hQ.restrict fun _ h ↦
      ZFSet.mem_union.mpr (.inr h)))⟩

end TopologyByExample.Forcing.CaptureMarks
