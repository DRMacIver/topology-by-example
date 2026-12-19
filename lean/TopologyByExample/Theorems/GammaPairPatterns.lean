/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaSelection

/-!
# Partial binary sequences modulo finite changes

We adapt the free-coordinate argument of Miller, Tsaban and Zdomskyy
to open covers. Retaining all finite modifications of each endpoint
allows us to refine modulo finite changes throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.GammaPair

/-- Cantor space in its binary presentation. -/
abbrev Bits := ℕ → Bool

/-- All binary sequences differing from a given one only at finitely many places. -/
def variants (x : Bits) : Set Bits := {y | ∀ᶠ n in atTop, y n = x n}

/-- The finitely many sequences having a prescribed tail. -/
def prefixVariants (x : Bits) (k : ℕ) : Set Bits := {y | ∀ n ≥ k, y n = x n}

theorem prefixVariants_finite (x : Bits) (k : ℕ) : (prefixVariants x k).Finite := by
  let f (y : Bits) (i : Fin k) := y i.val
  have hi : InjOn f (prefixVariants x k) := by
    intro y hy z hz h
    funext n
    rcases lt_or_ge n k with hn | hn
    · exact congrFun h ⟨n, hn⟩
    exact (hy n hn).trans (hz n hn).symm
  exact Set.Finite.of_finite_image (Set.toFinite _) hi

theorem variants_countable (x : Bits) : (variants x).Countable := by
  refine (countable_iUnion (fun n ↦ (prefixVariants_finite x n).countable)).mono ?_
  intro y hy
  obtain ⟨n, hn⟩ := eventually_atTop.mp hy
  exact mem_iUnion.mpr ⟨n, hn⟩

/-- A partial binary sequence, with infinitely many coordinates left free. -/
structure Pattern where
  /-- A sequence giving the prescribed bits off the free set. -/
  base : Bits
  /-- The coordinates not prescribed. -/
  free : Set ℕ
  /-- Free coordinates occur arbitrarily far out. -/
  unbounded : ∀ n, ∃ k ≥ n, k ∈ free

namespace Pattern

open Classical in
/-- Fill every free coordinate by the given bit. -/
def point (p : Pattern) (b : Bool) : Bits := fun n ↦ if n ∈ p.free then b else p.base n

/-- A point follows all but finitely many of the prescribed bits. -/
def Admits (p : Pattern) (x : Bits) : Prop :=
  ∀ᶠ n in atTop, n ∉ p.free → x n = p.base n

/-- Every sufficiently late constraint on the first pattern also holds on
the second one, with the refining pattern written first. -/
def Refines (q p : Pattern) : Prop :=
  ∀ᶠ n in atTop, n ∉ p.free → n ∉ q.free ∧ q.base n = p.base n

variable {p q r : Pattern} {x y : Bits} {b : Bool}

theorem refines_self (p : Pattern) : p.Refines p :=
  Eventually.of_forall fun _ h ↦ ⟨h, rfl⟩

theorem Refines.trans (h : r.Refines q) (h' : q.Refines p) : r.Refines p := by
  filter_upwards [h, h'] with n hn hn' hf
  exact ⟨(hn (hn' hf).1).1, (hn (hn' hf).1).2.trans (hn' hf).2⟩

theorem admits_of_variant (h : x ∈ variants (p.point b)) : p.Admits x := by
  filter_upwards [show ∀ᶠ n in atTop, x n = p.point b n from h] with n hn hf
  rw [hn, point, ite_eq_right hf]

theorem Refines.admits (h : q.Refines p) (hx : q.Admits x) : p.Admits x := by
  filter_upwards [h, hx] with n hn hxn hf
  exact (hxn (hn hf).1).trans (hn hf).2

/-- Opposite endpoints of comparable patterns disagree arbitrarily late,
even after finitely many changes to either one. -/
theorem Refines.differ {c : Bool} (h : q.Refines p) (hne : b ≠ c)
    (hx : x ∈ variants (p.point b)) (hy : y ∈ variants (q.point c)) (k : ℕ) :
    ∃ n ≥ k, x n ≠ y n := by
  obtain ⟨m, hm⟩ := eventually_atTop.mp
    (((h.and (show ∀ᶠ n in atTop, x n = p.point b n from hx)).and
      (show ∀ᶠ n in atTop, y n = q.point c n from hy)).and (eventually_ge_atTop k))
  obtain ⟨n, hn, hnq⟩ := q.unbounded m
  obtain ⟨⟨⟨hr, hx'⟩, hy'⟩, hnk⟩ := hm n hn
  have hnp : n ∈ p.free := by_contra fun hf ↦ (hr hf).1 hnq
  exact ⟨n, hnk, by simpa only [hx', hy', point, ite_eq_left hnp, ite_eq_left hnq] using hne⟩

end Pattern

/-! ### A common refinement of a countable chain -/

/-- Finite sets eventually containing each point of a countable set. -/
theorem exhaustion {α : Type} {S : Set α} (h : S.Countable) :
    ∃ E : ℕ → Set α, (∀ n, (E n).Finite) ∧ (∀ n, E n ⊆ S) ∧
      ∀ x ∈ S, ∀ᶠ n in atTop, x ∈ E n := by
  obtain ⟨f, hf⟩ := Set.countable_iff_exists_injective.mp h
  refine ⟨fun n ↦ Subtype.val '' (f ⁻¹' Iic n),
    fun n ↦ ((finite_Iic n).preimage hf.injOn).image _,
    fun _ ↦ image_subset_iff.mpr fun x _ ↦ x.property, ?_⟩
  intro x hx
  filter_upwards [eventually_ge_atTop (f ⟨x, hx⟩)] with n hn
  exact ⟨⟨x, hx⟩, hn, rfl⟩

namespace Pattern

/-- The pattern with no prescribed coordinates. -/
def blank : Pattern := ⟨fun _ ↦ false, univ, fun n ↦ ⟨n, le_rfl, mem_univ _⟩⟩

/-- A family totally preordered by refinement modulo finite error. -/
def Chain (S : Set Pattern) : Prop := ∀ p ∈ S, ∀ q ∈ S, p.Refines q ∨ q.Refines p

variable {S : Set Pattern}

private theorem finite_common_aux (h : Chain S) {E : Set Pattern} (hf : E.Finite)
    (hsub : E ⊆ S) (hne : E.Nonempty) : ∃ q ∈ E, ∀ p ∈ E, q.Refines p := by
  induction E, hf using Set.Finite.induction_on with
  | empty => exact (not_nonempty_empty hne).elim
  | @insert p E _ _ ih =>
    obtain ⟨hp, hs⟩ := insert_subset_iff.mp hsub
    rcases E.eq_empty_or_nonempty with hE | hE
    · subst E
      exact ⟨p, mem_insert p _, by simpa using p.refines_self⟩
    obtain ⟨q, hq, hqr⟩ := ih hs hE
    rcases h p hp q (hs hq) with h' | h'
    · refine ⟨p, mem_insert p _, ?_⟩
      rintro r (rfl | hr)
      · exact r.refines_self
      exact h'.trans (hqr r hr)
    · refine ⟨q, mem_insert_of_mem _ hq, ?_⟩
      rintro r (rfl | hr)
      · exact h'
      exact hqr _ hr

private theorem finite_common (h : Chain S) {E : Set Pattern} (hf : E.Finite) (hsub : E ⊆ S) :
    ∃ q : Pattern, ∀ p ∈ E, q.Refines p := by
  rcases E.eq_empty_or_nonempty with hE | hE
  · exact ⟨blank, by simp [hE]⟩
  obtain ⟨q, _, hq⟩ := finite_common_aux h hf hsub hE
  exact ⟨q, hq⟩

private theorem choose_free {E : ℕ → Set Pattern} {p : ℕ → Pattern}
    (hf : ∀ n, (E n).Finite) (h : ∀ n, ∀ q ∈ E n, (p n).Refines q) :
    ∃ a : ℕ → ℕ, StrictMono a ∧ ∀ n, (∀ q ∈ E n, a n ∈ q.free) ∧
      ∀ k ≥ a n, ∀ q ∈ E n, k ∉ q.free → (p n).base k = q.base k := by
  have step : ∀ n m : ℕ, ∃ i ≥ m, (∀ q ∈ E n, i ∈ q.free) ∧
      ∀ k ≥ i, ∀ q ∈ E n, k ∉ q.free → (p n).base k = q.base k := by
    intro n m
    have he : ∀ᶠ k in atTop, ∀ q ∈ E n,
        k ∉ q.free → k ∉ (p n).free ∧ (p n).base k = q.base k :=
      (eventually_all_finite (hf n)).mpr (h n)
    obtain ⟨N, hN⟩ := eventually_atTop.mp he
    obtain ⟨i, hi, hfi⟩ := (p n).unbounded (max m N)
    obtain ⟨him, hiN⟩ := max_le_iff.mp hi
    exact ⟨i, him, fun q hq ↦ by_contra fun h' ↦ (hN i hiN q hq h').1 hfi,
      fun k hk q hq h' ↦ (hN k (hiN.trans hk) q hq h').2⟩
  choose f hf' hp using step
  let a : ℕ → ℕ := Nat.rec (f 0 0) (fun n i ↦ f (n + 1) (i + 1))
  refine ⟨a, strictMono_nat_of_lt_succ (fun n ↦ hf' (n + 1) (a n + 1)), ?_⟩
  rintro (_ | n)
  · exact hp 0 0
  exact hp (n + 1) (a n + 1)

/-- Every countable chain has a common refinement. -/
theorem Chain.diagonal (h : Chain S) (hc : S.Countable) :
    ∃ q : Pattern, ∀ p ∈ S, q.Refines p := by
  obtain ⟨E, hf, hs, he⟩ := exhaustion hc
  choose p hp using fun n ↦ finite_common h (hf n) (hs n)
  obtain ⟨a, ha, h'⟩ := choose_free hf hp
  let i (k : ℕ) := Nat.findGreatest (fun n ↦ a n ≤ k) k
  refine ⟨⟨fun k ↦ (p (i k)).base k, range a, fun n ↦
    ⟨a n, ha.id_le n, mem_range_self n⟩⟩, ?_⟩
  intro q hq
  obtain ⟨N, hN⟩ := eventually_atTop.mp (he q hq)
  filter_upwards [eventually_ge_atTop (a N)] with k hk hfree
  constructor
  · rintro ⟨n, rfl⟩
    exact hfree ((h' n).1 q (hN n (ha.le_iff_le.mp hk)))
  have hNk := (ha.id_le N).trans hk
  have hi : N ≤ i k := Nat.le_findGreatest (P := fun n ↦ a n ≤ k) hNk hk
  have hai : a (i k) ≤ k := Nat.findGreatest_spec (P := fun n ↦ a n ≤ k) hNk hk
  exact (h' (i k)).2 k hai q (hN _ hi) hfree

end Pattern

/-! ### Thinning the free coordinates -/

namespace Pattern

/-- Arbitrarily late prescribed intervals extending up to a given bound. -/
def Gaps (q : Pattern) (f : ℕ → ℕ) : Prop :=
  ∀ n, ∃ k ≥ n, ∀ j ≥ k, j < f k → j ∉ q.free

/-- The free coordinates in increasing order are bounded below termwise. -/
def Thin (q : Pattern) (f : ℕ → ℕ) : Prop :=
  ∃ a : ℕ → ℕ, StrictMono a ∧ q.free = range a ∧ ∀ i, f i ≤ a i

theorem Thin.mono {q : Pattern} {f g : ℕ → ℕ} (h : q.Thin f)
    (hg : ∀ i, g i ≤ f i) : q.Thin g := by
  obtain ⟨a, ha, hq, hb⟩ := h
  exact ⟨a, ha, hq, fun i ↦ (hg i).trans (hb i)⟩

/-- Retain just a sparse sequence of free coordinates. Off them,
use the old endpoint as the new prescribed bits. -/
theorem sparse (p : Pattern) (b : Bool) (f : ℕ → ℕ) :
    ∃ (q : Pattern) (k : ℕ → ℕ), q.Refines p ∧ q.point b = p.point b ∧
      q.base = p.point b ∧ StrictMono k ∧ q.Thin f ∧
      ∀ i, ∀ j ≥ k i, j < f (k i) → j ∉ q.free := by
  choose a hbound hfree using fun i ↦
    p.unbounded (max (max i (f i)) ((Finset.range (i + 1)).sup f))
  have ha (i) : max i (f i) ≤ a i := (max_le_iff.mp (hbound i)).1
  let k : ℕ → ℕ := Nat.rec 0 (fun _ m ↦ a m + 1)
  have hk : StrictMono k := strictMono_nat_of_lt_succ fun i ↦
    Nat.lt_succ_of_le ((le_max_left _ _).trans (ha (k i)))
  let q : Pattern :=
    ⟨p.point b, range (a ∘ k), fun n ↦ ⟨a (k n),
      (hk.id_le n).trans ((le_max_left _ _).trans (ha _)), mem_range_self n⟩⟩
  have hsub : q.free ⊆ p.free := by
    rintro _ ⟨n, rfl⟩
    exact hfree _
  refine ⟨q, k, Eventually.of_forall ?_, ?_, rfl, hk, ?_, ?_⟩
  · intro n hn
    exact ⟨fun hm ↦ hn (hsub hm), by change p.point b n = _; simp [point, hn]⟩
  · funext n
    by_cases h : n ∈ q.free
    · simp [point, h, hsub h]
    · exact ite_eq_right h
  · refine ⟨a ∘ k, fun i j hij ↦
      Nat.lt_of_succ_lt_succ (hk (Nat.succ_lt_succ hij)), rfl, fun i ↦ ?_⟩
    exact (Finset.le_sup (f := f) (Finset.mem_range.mpr (Nat.lt_succ_of_le (hk.id_le i)))).trans
      (max_le_iff.mp (hbound (k i))).2
  · rintro i _ hj hfj ⟨r, rfl⟩
    change k i ≤ a (k r) at hj
    change a (k r) < f (k i) at hfj
    rcases lt_or_ge r i with h | h
    · exact (not_lt_of_ge hj) ((show a (k r) < k (r + 1) from Nat.lt_succ_self _).trans_le
        (hk.monotone h))
    · have he : a (k i) ≤ a (k r) := Nat.le_of_succ_le_succ
        (hk.monotone (Nat.succ_le_succ h))
      exact (not_lt_of_ge (((le_max_right _ _).trans (ha (k i))).trans he)) hfj

end Pattern

end TopologyByExample.GammaPair
