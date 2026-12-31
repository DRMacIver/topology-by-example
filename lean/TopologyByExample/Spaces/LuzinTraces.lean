/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Nat.Find
import Mathlib.Order.Filter.Finite
import Mathlib.Tactic.Choose

/-!
# Extending a countable family of traces

A point has a colour, a height and an extra coordinate. A new trace can meet
almost every old trace high up while avoiding each earlier separator modulo
finite sets. Reserving points of every fixed colour allows the construction
to continue at the next stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.LuzinTraces

/-- Points with a colour, a height and a spare coordinate. -/
abbrev Q := ℕ × ℕ × ℕ

/-- Only finitely many points occur up to each height. -/
def Thin (S : Set Q) : Prop := ∀ m : ℕ, {q ∈ S | q.2.1 ≤ m}.Finite

/-- Points of each colour have unbounded heights. -/
def Large (S : Set Q) : Prop := ∀ k m : ℕ, ∃ q ∈ S, q.1 = k ∧ m < q.2.1

variable {T : Type}

private theorem finite_inter {D : T → Set Q} (hd : ∀ i, (D i).Finite)
    {V : Set Q} (hv : ∀ᶠ i in cofinite, Disjoint (D i) V) :
    ((⋃ i, D i) ∩ V).Finite := by
  refine ((eventually_cofinite.mp hv).biUnion (fun i _ ↦ hd i)).subset ?_
  rintro q ⟨hq, hqv⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hq
  exact mem_iUnion₂.mpr ⟨i, fun h ↦ disjoint_left.mp h hi hqv, hi⟩

variable [Countable T]

/-- Satisfy requests of increasing size modulo the cofinite filter. A finite
index set is allowed, so we only request success eventually. -/
private theorem diagonal (S : T → Set Q) (f : Q → ℕ) (P : ℕ → T → Set Q → Prop)
    (hp : ∀ (F : Finset T) (n : ℕ), ∀ᶠ i in cofinite,
      ∃ D : Set Q, D.Finite ∧ (∀ q ∈ D, n < f q ∧ ∀ j ∈ F, q ∉ S j) ∧ P n i D) :
    ∃ L : Set Q, (∀ m, {q ∈ L | f q ≤ m}.Finite) ∧ (∀ j, (L ∩ S j).Finite) ∧
      ∀ m, ∀ᶠ i in cofinite, ∃ n ≥ m, ∃ D ⊆ L, P n i D := by
  classical
  obtain ⟨e, he⟩ := Countable.exists_injective_nat T
  let F (n : ℕ) := ((finite_Iic n).preimage he.injOn).toFinset
  let Good (i : T) (n : ℕ) (D : Set Q) := D.Finite ∧
    (∀ q ∈ D, n < f q ∧ ∀ j ∈ F n, q ∉ S j) ∧ P n i D
  let Can (i : T) (n : ℕ) := ∃ D, Good i n D
  let r (i : T) := Nat.findGreatest (Can i) (e i)
  have hb (i : T) : ∃ D : Set Q, D.Finite ∧ (Can i (r i) → Good i (r i) D) := by
    by_cases h : Can i (r i)
    · obtain ⟨D, hD⟩ := h
      exact ⟨D, hD.1, fun _ ↦ hD⟩
    exact ⟨∅, finite_empty, fun h' ↦ (h h').elim⟩
  choose D hfin hgood using hb
  have hlarge (m : ℕ) : ∀ᶠ i in cofinite, m ≤ r i ∧ Good i (r i) (D i) := by
    have hle : ∀ᶠ i in cofinite, m ≤ e i :=
      ((finite_Iio m).preimage he.injOn).eventually_cofinite_notMem.mono
        fun _ h ↦ le_of_not_gt h
    filter_upwards [hle, hp (F m) m] with i hi h
    exact ⟨Nat.le_findGreatest (P := Can i) hi h,
      hgood i (Nat.findGreatest_spec (P := Can i) hi h)⟩
  refine ⟨⋃ i, D i, fun m ↦ finite_inter (V := {q | f q ≤ m}) hfin ?_,
    fun j ↦ finite_inter hfin ?_, ?_⟩
  · filter_upwards [hlarge m] with i hi
    exact disjoint_left.mpr fun q hq hv ↦ (hi.1.trans_lt (hi.2.2.1 q hq).1).not_ge hv
  · filter_upwards [hlarge (e j)] with i hi
    exact disjoint_left.mpr fun q hq ↦
      (hi.2.2.1 q hq).2 j (by simpa [F] using hi.1)
  · intro m
    filter_upwards [hlarge m] with i hi
    exact ⟨r i, hi.1, D i, subset_iUnion D i, hi.2.2.2⟩

private theorem Thin.union {A B : Set Q} (ha : Thin A) (hb : Thin B) : Thin (A ∪ B) := by
  intro m
  exact ((ha m).union (hb m)).subset fun q h ↦
    h.1.imp (fun hp ↦ ⟨hp, h.2⟩) (fun hp ↦ ⟨hp, h.2⟩)

/-- Starting the contribution from each set at a different height keeps
each bounded part of the union finite. -/
private theorem thin_upper_bound (S : T → Set Q) (hs : ∀ i, Thin (S i)) :
    ∃ U : Set Q, Thin U ∧ ∀ i, (S i \ U).Finite := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat T
  let U := {q : Q | ∃ i, e i ≤ q.2.1 ∧ q ∈ S i}
  refine ⟨U, fun m ↦ ?_, fun i ↦ (hs i (e i)).subset ?_⟩
  · refine (((finite_Iic m).preimage he.injOn).biUnion (fun i _ ↦ hs i m)).subset ?_
    rintro q ⟨⟨i, hi, hq⟩, hm⟩
    exact mem_iUnion₂.mpr ⟨i, hi.trans hm, hq, hm⟩
  · exact fun _ h ↦ ⟨h.1, le_of_not_ge fun he ↦ h.2 ⟨i, he, h.1⟩⟩

/-- Choose a fresh point of each colour at each height above that colour. -/
private theorem fresh {U : Set Q} (hu : Thin U) :
    ∃ D : Set Q, Thin D ∧ Large D ∧ Disjoint D U := by
  have h (k m : ℕ) : ∃ z : ℕ, (k, m, z) ∉ U := by
    obtain ⟨z, hz⟩ := ((hu m).image (fun q ↦ q.2.2)).exists_notMem
    exact ⟨z, fun hm ↦ hz ⟨(k, m, z), ⟨hm, le_rfl⟩, rfl⟩⟩
  choose z hz using h
  let q (p : ℕ × ℕ) : Q := (p.1, p.1 + p.2, z p.1 (p.1 + p.2))
  refine ⟨range q, fun m ↦ ?_, fun k m ↦ ?_, disjoint_left.mpr ?_⟩
  · refine (((finite_Iic m).prod (finite_Iic m)).image q).subset ?_
    rintro _ ⟨⟨p, rfl⟩, hp⟩
    exact ⟨p, ⟨(Nat.le_add_right _ _).trans hp, (Nat.le_add_left _ _).trans hp⟩, rfl⟩
  · exact ⟨q (k, m + 1), mem_range_self _, rfl,
      lt_of_lt_of_le (Nat.lt_succ_self _) (Nat.le_add_left _ _)⟩
  · rintro _ ⟨p, rfl⟩
    exact hz _ _

variable (A S : T → Set Q)
  (hr : ∀ (F : Finset T) (k m : ℕ), ∀ᶠ i in cofinite,
    ∃ q ∈ A i, q.1 = k ∧ m < q.2.1 ∧ ∀ j ∈ F, q ∉ S j)

include hr in
/-- Make high intersections with the old traces. Requiring the colours
as well as the heights to grow leaves each colour almost untouched. -/
private theorem links :
    ∃ L : Set Q, Thin L ∧ (∀ k, {q ∈ L | q.1 = k}.Finite) ∧
      (∀ j, (L ∩ S j).Finite) ∧
      ∀ m : ℕ, ∀ᶠ i in cofinite, ∃ q ∈ A i ∩ L, m < q.2.1 := by
  let f (q : Q) := min q.1 q.2.1
  let P (n : ℕ) (i : T) (D : Set Q) := ∃ q ∈ A i ∩ D, n < q.2.1
  have hp (F : Finset T) (n : ℕ) : ∀ᶠ i in cofinite,
      ∃ D : Set Q, D.Finite ∧ (∀ q ∈ D, n < f q ∧ ∀ j ∈ F, q ∉ S j) ∧ P n i D := by
    filter_upwards [hr F (n + 1) n] with i hi
    obtain ⟨q, hq, hk, hm, hs⟩ := hi
    refine ⟨{q}, finite_singleton _, ?_, q, ⟨hq, rfl⟩, hm⟩
    rintro _ rfl
    exact ⟨lt_min (by rw [hk]; exact Nat.lt_succ_self _) hm, hs⟩
  obtain ⟨L, hl, hls, hla⟩ := diagonal S f P hp
  refine ⟨L, fun m ↦ (hl m).subset ?_, fun k ↦ (hl k).subset ?_, hls, fun m ↦ ?_⟩
  · exact fun _ h ↦ ⟨h.1, (min_le_right _ _).trans h.2⟩
  · exact fun _ h ↦ ⟨h.1, (min_le_left _ _).trans h.2.le⟩
  · filter_upwards [hla m] with i hi
    obtain ⟨n, hn, D, hd, q, hq, h⟩ := hi
    exact ⟨q, ⟨hq.1, hd hq.2⟩, hn.trans_lt h⟩

include hr in
/-- Reserve high points in each fixed colour for future stages, outside
the links and almost disjoint from each old separator. -/
private theorem reserves {L : Set Q} (hl : ∀ k, {q ∈ L | q.1 = k}.Finite) :
    ∃ R : Set Q, Thin R ∧ (∀ j, (R ∩ S j).Finite) ∧
      ∀ k m : ℕ, ∀ᶠ i in cofinite, ∃ q ∈ A i ∩ R, q ∉ L ∧ q.1 = k ∧ m < q.2.1 := by
  let P (n : ℕ) (i : T) (D : Set Q) :=
    ∀ k ≤ n, ∃ q ∈ A i ∩ D, q ∉ L ∧ q.1 = k ∧ n < q.2.1
  have hp (F : Finset T) (n : ℕ) : ∀ᶠ i in cofinite,
      ∃ D : Set Q, D.Finite ∧ (∀ q ∈ D, n < q.2.1 ∧ ∀ j ∈ F, q ∉ S j) ∧ P n i D := by
    have h (k : Iic n) : ∀ᶠ i in cofinite,
        ∃ q ∈ A i, q ∉ L ∧ q.1 = k.val ∧ n < q.2.1 ∧ ∀ j ∈ F, q ∉ S j := by
      obtain ⟨m, hm⟩ := ((hl k).image (fun q ↦ q.2.1)).bddAbove
      filter_upwards [hr F k (max n m)] with i hi
      obtain ⟨q, hq, hk, ht, hs⟩ := hi
      refine ⟨q, hq, ?_, hk, (le_max_left _ _).trans_lt ht, hs⟩
      exact fun hq' ↦ ((le_max_right _ _).trans_lt ht).not_ge (hm ⟨q, ⟨hq', hk⟩, rfl⟩)
    filter_upwards [eventually_all.mpr h] with i hi
    choose q hq hn hc ht hs using hi
    refine ⟨range q, finite_range _, ?_, fun k hk ↦ ?_⟩
    · rintro _ ⟨k, rfl⟩
      exact ⟨ht k, hs k⟩
    · let a : Iic n := ⟨k, hk⟩
      exact ⟨q a, ⟨hq a, mem_range_self _⟩, hn a, hc a, ht a⟩
  obtain ⟨R, hr', hrs, hra⟩ := diagonal S (fun q ↦ q.2.1) P hp
  refine ⟨R, hr', hrs, fun k m ↦ ?_⟩
  filter_upwards [hra (max k m)] with i hi
  obtain ⟨n, hn, D, hd, hD⟩ := hi
  obtain ⟨q, hq, hq', hk, ht⟩ := hD k ((le_max_left _ _).trans hn)
  exact ⟨q, ⟨hq.1, hd hq.2⟩, hq', hk, ((le_max_right _ _).trans hn).trans_lt ht⟩

/-- Extend a countable family by a new trace and separator. Prior separators
are contained in the new one modulo finite sets, but the new trace meets
each of them only finitely. Above any fixed height the new trace meets
cofinitely many old traces, and the exterior of the new separator meets
cofinitely many of them in each prescribed colour. -/
theorem extend (hs : ∀ i, Thin (S i))
    (h : ∀ (F : Finset T) (k m : ℕ), ∀ᶠ i in cofinite,
      ∃ q ∈ A i, q.1 = k ∧ m < q.2.1 ∧ ∀ j ∈ F, q ∉ S j) :
    ∃ B U : Set Q, B ⊆ U ∧ Thin U ∧ Large B ∧
      (∀ i, (B ∩ S i).Finite ∧ (S i \ U).Finite) ∧
      (∀ m : ℕ, ∀ᶠ i in cofinite, ∃ q ∈ A i ∩ B, m < q.2.1) ∧
      (∀ k m : ℕ, ∀ᶠ i in cofinite, ∃ q ∈ A i \ U, q.1 = k ∧ m < q.2.1) := by
  obtain ⟨V, hv, hsv⟩ := thin_upper_bound S hs
  obtain ⟨L, hl, hlc, hls, hla⟩ := links A S h
  obtain ⟨R, hr', hrs, hra⟩ := reserves A S h hlc
  obtain ⟨D, hd, hd', hdis⟩ := fresh (hv.union hr')
  let B := L ∪ D
  let U := (V \ R) ∪ B
  refine ⟨B, U, subset_union_right, ?_, ?_, fun i ↦ ⟨?_, ?_⟩, ?_, ?_⟩
  · intro m
    refine ((hv.union (hl.union hd)) m).subset fun q hq ↦ ⟨?_, hq.2⟩
    exact hq.1.imp_left And.left
  · intro k m
    obtain ⟨q, hq, hk, hm⟩ := hd' k m
    exact ⟨q, Or.inr hq, hk, hm⟩
  · refine ((hls i).union (hsv i)).subset ?_
    rintro q ⟨hq | hq, hs'⟩
    · exact .inl ⟨hq, hs'⟩
    · exact .inr ⟨hs', fun hv' ↦ disjoint_left.mp hdis hq (.inl hv')⟩
  · refine ((hsv i).union (hrs i)).subset ?_
    rintro q ⟨hs', hn⟩
    by_cases hq : q ∈ R
    · exact .inr ⟨hq, hs'⟩
    · exact .inl ⟨hs', fun hv' ↦ hn (.inl ⟨hv', hq⟩)⟩
  · intro m
    filter_upwards [hla m] with i hi
    obtain ⟨q, hq, hm⟩ := hi
    exact ⟨q, ⟨hq.1, .inl hq.2⟩, hm⟩
  · intro k m
    filter_upwards [hra k m] with i hi
    obtain ⟨q, hq, hn, hk, hm⟩ := hi
    refine ⟨q, ⟨hq.1, ?_⟩, hk, hm⟩
    rintro (hv' | hl' | hd'')
    · exact hv'.2 hq.2
    · exact hn hl'
    · exact disjoint_left.mp hdis hd'' (.inr hq.2)

end TopologyByExample.LuzinTraces
