/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Pruned
public import TopologyByExample.Forcing.Capture.Signs.Small.Pick

/-!
# A path through the surviving finite sets

Use a fixed enumeration of the objects. At each stage append a value for
the current object, selecting the first viable extension. This gives a
single trace test describing the whole sequence of finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Pruning

open CaptureFrame CaptureTraces

variable {H E t : ZFSet.{u}} {L : ZFSet.{u} → ZFSet.{u} → Prop}
  {G J : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {e : ℕ → ZFSet.{u}}

/-- A presentation of all the arguments of a function. -/
structure Schedule (S B H : ZFSet.{u}) (e : ℕ → ZFSet.{u}) : Prop where
  /-- All entries are objects. -/
  mem : ∀ i, e i ∈ H
  /-- Every object is covered. -/
  onto : ∀ x ∈ H, ∃ i, e i = x
  /-- The graph is a trace test. -/
  test : Binary S B fun i x ↦ ∃ n, i = zfNat n ∧ x = e n

theorem schedule (F : Frame V S X B) : ∃ e, Schedule S B (core F) e := by
  classical
  obtain ⟨J, hj, he⟩ := F.list ∅ F.no_constants
  have h := F.alg
  have hh := (Core.domain F).empty
  have hw := F.naturals
  have hc := Core.test F
  choose f hf hf' using fun n : ℕ ↦ (hj.unique ∅ h.empty (zfNat n)
    (zfNat_mem_omega n)).exists
  let e (n : ℕ) := if f n ∈ core F then f n else ∅
  refine ⟨e, fun i ↦ ?_, ?_, ?_⟩
  · unfold e
    split <;> assumption
  · intro x hx
    obtain ⟨hx', hs⟩ := (Core.mem F).mp hx
    obtain ⟨i, hi, hj'⟩ := he _ h.empty x hx' (by simp [hs])
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    have eq := (hj.unique _ h.empty _ hi).unique ⟨hf n, hf' n⟩ ⟨hx', hj'⟩
    exact ⟨n, by simp [e, eq, hx]⟩
  have hp : Binary S B fun i x ↦ i ∈ ZFSet.omega ∧ ∃ u ∈ S, J ∅ i u ∧
      ((u ∈ core F ∧ x = u) ∨ (u ∉ core F ∧ x = ∅)) := by trace_def h [hj.test]
  refine Read.of_iff h.toDomain hp fun ρ _ ↦ ?_
  constructor
  · rintro ⟨hi, u, hu, hj', hx⟩
    obtain ⟨n, hn⟩ := mem_omega_iff.mp hi
    rw [hn] at hj'
    obtain rfl := (hj.unique _ h.empty _ (zfNat_mem_omega n)).unique
      ⟨hu, hj'⟩ ⟨hf n, hf' n⟩
    exact ⟨n, hn, by unfold e; split <;> tauto⟩
  rintro ⟨n, hn, he⟩
  rw [hn, he]
  exact ⟨zfNat_mem_omega n, _, hf n, hf' n, by unfold e; split <;> tauto⟩

/-- Given a finite state and the next argument, any viable extension. -/
def Child (H : ZFSet.{u}) (L : ZFSet.{u} → ZFSet.{u} → Prop)
    (t z a : ZFSet.{u}) :=
  a ∈ H ∧ L t a ∧ ∃ y ∈ H, insert (ZFSet.pair (unpack z).2 y) (unpack z).1 = a

/-- The deterministic relation for the recursion. -/
def Step (H : ZFSet.{u}) (e : ℕ → ZFSet.{u})
    (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (t i p : ZFSet.{u}) :=
  ∃ x ∈ H, (∃ n, i = zfNat n ∧ x = e n) ∧ G t (ZFSet.pair (unpack p).1 x) (unpack p).2

/-- An infinite run of the recursion. -/
structure Way (H : ZFSet.{u}) (L : ZFSet.{u} → ZFSet.{u} → Prop)
    (e : ℕ → ZFSet.{u}) (t : ZFSet.{u}) (u : ℕ → ZFSet.{u}) : Prop where
  /-- Initial state. -/
  root : u 0 = ∅
  /-- Every state is an object. -/
  finite : ∀ n, u n ∈ H
  /-- Each state is live. -/
  live : ∀ n, L t (u n)
  /-- Extend the graph by one pair at each stage. -/
  advance : ∀ n, ∃ y ∈ H, insert (ZFSet.pair (e n) y) (u n) = u (n+1)

omit [TransitiveModel V] in
theorem way (F : Frame V S X B) (he : Schedule S B (core F) e)
    (hl : Good (core F) E t (L t)) (hg : Picks S B (Child (core F) L) G)
    (ht : t ∈ S) (hr : L t ∅) :
    ∃ u, Way (core F) L e t u ∧
      ∀ n y, y ∈ S → (Reached S ∅ (Step (core F) e G) t (zfNat n) y ↔ y = u n) := by
  have a := F.alg.toDomain
  have h := Core.domain F
  have hv (d : ZFSet.{u}) (hd : d ∈ core F) (hL : L t d) (i : ℕ) :
      ∃ u ∈ S, G t (ZFSet.pair d (e i)) u := by
    refine hg.total _ ht _ (a.pair (Core.sub F hd) (Core.sub F (he.mem i))) ?_
    obtain ⟨y, hy, hy'⟩ := (hl d hd hL).2 _ (he.mem i)
    have hu := h.insert (h.pair (he.mem i) hy) (h.trans hd) (Core.small F hd).1
    exact ⟨_, Core.sub F hu, hu, hy', _, hy, by simp⟩
  choose! g hgs hgg using hv
  let u : ℕ → ZFSet.{u} := Nat.rec ∅ (fun n d ↦ g d n)
  have hu n : u n ∈ core F ∧ L t (u n) := by
    induction n with
    | zero => exact ⟨h.empty, hr⟩
    | succ n ih =>
      have hh := hg.sound t ht _ (a.pair (Core.sub F ih.1) (Core.sub F (he.mem n)))
        _ (hgs _ ih.1 ih.2 n) (hgg _ ih.1 ih.2 n)
      exact ⟨hh.1, hh.2.1⟩
  have hd n := a.pair (Core.sub F (hu n).1) (Core.sub F (he.mem n))
  have hg' n : G t (ZFSet.pair (u n) (e n)) (u (n+1)) := hgg _ (hu n).1 (hu n).2 n
  have ha n := Core.sub F (hu n).1
  refine ⟨u, ⟨rfl, fun n ↦ (hu n).1, fun n ↦ (hu n).2, fun n ↦ ?_⟩, fun n y hy ↦ ?_⟩
  · simpa using (hg.sound _ ht _ (hd n) _ (ha (n+1)) (hg' n)).2.2
  refine reached_iff a ha rfl (fun i ↦ ?_) ?_ hy n
  · exact ⟨_, he.mem i, ⟨i, rfl, rfl⟩, by simpa using hg' i⟩
  rintro i z hz ⟨x, _, ⟨j, hj, rfl⟩, hG⟩
  obtain rfl := PartitionForcing.zfNat_injective hj
  simp only [unpack_pair] at hG
  exact hg.unique _ ht _ (hd _) _ hz _ (ha (i+1)) hG (hg' i)

end Pruning

end TopologyByExample.Forcing.CaptureSmall
