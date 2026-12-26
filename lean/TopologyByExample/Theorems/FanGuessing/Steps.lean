/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.Levels
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Finite sets for the later stages

Let the stages below the countable ordinal `b` be given, and let the fans announced at each of them
be kept at all later stages below `b`. We find an increasing sequence of finite sets with union `b`
which coheres with those of the earlier stages, such that all these fans are kept at the stage `b`.
The finite set with number `n` has at most `n` elements. At a successor stage one adds the last
ordinal to the finite sets with large numbers. At a limit stage one uses the finite sets of stages
`b i` with supremum `b`, and passes from `b i` to `b (i + 1)` so late that the fans with small
numbers are not affected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter
open scoped Finset

namespace TopologyByExample.Capturing

open OrdinalCombinatorics (OmegaOne)
open SplittingCompacta (AgreeBelow countable_Iio)

/-- The finite sets continue the stages below `b`. -/
structure Continues (R : Run) (b : OmegaOne) (L : ℕ → Finset OmegaOne) : Prop where
  isLevel : IsLevel b L
  card_le : ∀ n, #(L n) ≤ n
  slack : ∀ m, ∀ᶠ n in atTop, #(L n) + m ≤ n
  coheres : ∀ d < b, Coheres d (R d).level L
  thin : ∀ d < b, Thin (R d).level L (R d).fan
  keeps : ∀ d < b, Keeps (points R d) (points R b) (R d).level L (R d).fan

/-- The stage `a` continues the earlier ones, and its rule keeps all fans. -/
structure IsStep (R : Run) (a : OmegaOne) : Prop where
  continues : Continues R a (R a).level
  closed : ∀ q, (∀ n, ∃ z ∈ (R a).base, Agree ((R a).level n) q z) → q ∈ (R a).base
  keeps : ∀ d ≤ a, Keeps (points R d) {q ∈ points R a | (R a).Allows a q} (R d).level
    (fun n ↦ insert a ((R a).level n)) (R d).fan

variable {R : Run} {a b d : OmegaOne} {L : ℕ → Finset OmegaOne}

theorem IsStep.isGood (h : IsStep R a) : (R a).IsGood a := ⟨h.continues.isLevel, h.closed⟩

theorem coheres_self (h : IsLevel a L) : Coheres a L L :=
  .of_forall fun n x ↦ ⟨fun hx ↦ ⟨hx, h.lt n x hx⟩, And.left⟩

theorem thin_self (L : ℕ → Finset OmegaOne) (F : ℕ → Fan) : Thin L L F := fun m ↦ by
  filter_upwards [eventually_ge_atTop 1] with k hk _
  simpa using hk

theorem keeps_self (X : Set Point) (L : ℕ → Finset OmegaOne) (F : ℕ → Fan) :
    Keeps X X L L F := fun m ↦ by
  filter_upwards [eventually_ge_atTop (max m 1)] with k hk p _ h
  exact (Nat.pow_le_pow_right (le_of_max_le_right hk) (le_of_max_le_left hk)).trans h

/-- All fans of the stages up to `a` are given at the stage `a`. -/
theorem Continues.le (h : Continues R a (R a).level) (hd : d ≤ a) :
    Coheres d (R d).level (R a).level ∧ Thin (R d).level (R a).level (R d).fan ∧
      Keeps (points R d) (points R a) (R d).level (R a).level (R d).fan := by
  rcases hd.lt_or_eq with hd | rfl
  · exact ⟨h.coheres d hd, h.thin d hd, h.keeps d hd⟩
  · exact ⟨coheres_self h.isLevel, thin_self _ _, keeps_self _ _ _⟩

/-- For large `k`, only large members of the sequence of finite sets matter. -/
private theorem Keeps.congr {Y X : Set Point} {D L L' : ℕ → Finset OmegaOne} {F : ℕ → Fan}
    (h : Keeps Y X D L F) (hL : ∀ᶠ n in atTop, L n = L' n) : Keeps Y X D L' F := fun m ↦ by
  obtain ⟨n₀, hn₀⟩ := eventually_atTop.mp hL
  filter_upwards [h m, eventually_ge_atTop n₀] with k hk hk' p hp hpk
  refine (hk p hp hpk).trans (Set.ncard_le_ncard ?_ finite_levels)
  rintro n ⟨hkn, hn, q, hq⟩
  exact ⟨hkn, hn, q, hq.mem, hq.fan, hq.agree, hq.not_agree,
    hn₀ _ (hk'.trans (hkn.trans hn.le)) ▸ hq.above⟩

private theorem continues_succ (h : IsStep R a) (hb : ∀ x, x < b ↔ x ≤ a) :
    ∃ L, Continues R b L := by
  classical
  have hL := h.continues.isLevel
  have hp : points R b = {q ∈ points R a | (R a).Allows a q} := by
    ext q
    refine ⟨fun hq ↦ ⟨fun x hx ↦ hq x ((hb x).mpr hx.le), hq a ((hb a).mpr le_rfl)⟩,
      fun ⟨hq, hqa⟩ x hx ↦ ?_⟩
    rcases ((hb x).mp hx).lt_or_eq with hx | rfl
    exacts [hq x hx, hqa]
  obtain ⟨n₀, hn₀⟩ := eventually_atTop.mp (h.continues.slack 1)
  let L (n : ℕ) : Finset OmegaOne := if n₀ ≤ n then insert a ((R a).level n) else ∅
  have hLn {n : ℕ} (hn : n₀ ≤ n) : L n = insert a ((R a).level n) := ite_eq_left hn
  have hcard (n : ℕ) (hn : n₀ ≤ n) : #(L n) ≤ #((R a).level n) + 1 :=
    hLn hn ▸ Finset.card_insert_le _ _
  refine ⟨L, ⟨fun n x hx ↦ (hb x).mpr ?_, fun n m hnm x hx ↦ ?_, fun x hx ↦ ?_⟩, fun n ↦ ?_,
    fun m ↦ ?_, fun d hd ↦ ?_, fun d hd m ↦ ?_, fun d hd ↦ ?_⟩
  · by_cases hn : n₀ ≤ n
    · rw [hLn hn] at hx
      exact (Finset.mem_insert.mp hx).elim le_of_eq fun hx ↦ (hL.lt n x hx).le
    · simp [L, hn] at hx
  · by_cases hn : n₀ ≤ n
    · rw [hLn hn] at hx
      rw [hLn (hn.trans hnm)]
      exact Finset.insert_subset_insert _ (hL.mono hnm) hx
    · simp [L, hn] at hx
  · rcases ((hb x).mp hx).lt_or_eq with hx | rfl
    · obtain ⟨n, hn⟩ := hL.exhaust x hx
      refine ⟨max n n₀, ?_⟩
      rw [hLn (le_max_right _ _)]
      exact Finset.mem_insert_of_mem (hL.mono (le_max_left _ _) hn)
    · exact ⟨n₀, by rw [hLn le_rfl]; exact Finset.mem_insert_self _ _⟩
  · by_cases hn : n₀ ≤ n
    · exact (hcard n hn).trans (hn₀ n hn)
    · simp [L, hn]
  · filter_upwards [h.continues.slack (m + 1), eventually_ge_atTop n₀] with n hn hn'
    have := hcard n hn'
    omega
  · filter_upwards [(h.continues.le ((hb d).mp hd)).1, eventually_ge_atTop n₀] with n hn hn' x
    rw [hLn hn']
    refine (hn x).trans ⟨fun h ↦ ⟨Finset.mem_insert_of_mem h.1, h.2⟩, fun h ↦
      ⟨(Finset.mem_insert.mp h.1).resolve_left (h.2.trans_le ((hb d).mp hd)).ne, h.2⟩⟩
  · filter_upwards [(h.continues.le ((hb d).mp hd)).2.1 (2 * m),
      eventually_ge_atTop (2 ^ (2 * m)), eventually_ge_atTop n₀] with k hk hkm hk' hkF
    rw [hLn (hk'.trans hkF)]
    have h₁ : #(insert a ((R a).level ((R d).fan k).1) \ (R d).level ((R d).fan k).1) ≤
        #((R a).level ((R d).fan k).1 \ (R d).level ((R d).fan k).1) + 1 := by
      refine (Finset.card_le_card fun x hx ↦ ?_).trans (Finset.card_insert_le a _)
      obtain ⟨hx, hxD⟩ := Finset.mem_sdiff.mp hx
      exact Finset.mem_insert.mpr ((Finset.mem_insert.mp hx).imp id fun hx ↦
        Finset.mem_sdiff.mpr ⟨hx, hxD⟩)
    refine (Nat.pow_le_pow_left (Nat.pow_le_pow_right two_pos h₁) m).trans ?_
    set s := #((R a).level ((R d).fan k).1 \ (R d).level ((R d).fan k).1)
    have h₂ : ((2 ^ (s + 1)) ^ m) ^ 2 ≤ k ^ 2 :=
      calc ((2 ^ (s + 1)) ^ m) ^ 2 = 2 ^ (2 * m) * (2 ^ s) ^ (2 * m) := by ring
        _ ≤ k * k := Nat.mul_le_mul hkm (hk hkF)
        _ = k ^ 2 := by ring
    exact (Nat.pow_le_pow_iff_left two_ne_zero).mp h₂
  · refine hp ▸ (h.keeps d ((hb d).mp hd)).congr ?_
    filter_upwards [eventually_ge_atTop n₀] with n hn using (hLn hn).symm

/-- A strictly increasing sequence which starts with `0` divides the numbers into intervals. -/
private theorem exists_interval {f : ℕ → ℕ} (hf : StrictMono f) (h0 : f 0 = 0) (n : ℕ) :
    ∃ i, f i ≤ n ∧ n < f (i + 1) := by
  refine ⟨Nat.findGreatest (fun i ↦ f i ≤ n) n,
    Nat.findGreatest_spec (P := fun i ↦ f i ≤ n) (Nat.zero_le n)
      (h0.trans_le (Nat.zero_le n)), ?_⟩
  by_contra! h
  have := Nat.le_findGreatest (P := fun i ↦ f i ≤ n) ((hf.id_le _).trans h) h
  exact Nat.not_succ_le_self _ this

/-- One can choose numbers with prescribed lower bounds which strictly increase. -/
private theorem exists_strictMono (f : ℕ → ℕ) : ∃ g : ℕ → ℕ, StrictMono g ∧ g 0 = 0 ∧
    ∀ i, 0 < i → f i ≤ g i := by
  refine ⟨fun i ↦ ∑ j ∈ Finset.range i, (f (j + 1) + 1), strictMono_nat_of_lt_succ fun i ↦ ?_,
    by simp, fun i hi ↦ ?_⟩
  · rw [Finset.sum_range_succ]
    omega
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hi.ne'
    change _ ≤ ∑ j ∈ Finset.range (j + 1), (f (j + 1) + 1)
    rw [Finset.sum_range_succ, Nat.succ_eq_add_one]
    omega

private theorem exists_cofinal (hb : (Iio b).Nonempty) (hlim : ∀ a < b, ∃ c < b, a < c) :
    ∃ f : ℕ → OmegaOne, StrictMono f ∧ (∀ i, f i < b) ∧ ∀ a < b, ∃ i, a < f i := by
  obtain ⟨e, he⟩ := (countable_Iio b).exists_eq_range hb
  have heb (i : ℕ) : e i < b := (he ▸ mem_range_self i : e i ∈ Iio b)
  choose! s hs hs' using hlim
  let f (n : ℕ) : OmegaOne := Nat.rec (s (e 0)) (fun n x ↦ s (max x (e (n + 1)))) n
  have hfb (n : ℕ) : f n < b := by
    induction n with
    | zero => exact hs _ (heb 0)
    | succ n ih => exact hs _ (max_lt ih (heb _))
  have hlt (n : ℕ) : max (f n) (e (n + 1)) < f (n + 1) := hs' _ (max_lt (hfb n) (heb _))
  refine ⟨f, strictMono_nat_of_lt_succ fun n ↦ (le_max_left _ _).trans_lt (hlt n), hfb,
    fun a ha ↦ ?_⟩
  obtain ⟨n, rfl⟩ : a ∈ range e := he ▸ ha
  cases n with
  | zero => exact ⟨0, hs' _ (heb 0)⟩
  | succ n => exact ⟨n + 1, (le_max_right _ _).trans_lt (hlt n)⟩

/-- The levels at an earlier stage are levels at a later one with the same finite set. -/
private theorem levels_subset (hR : ∀ a < b, (R a).IsGood a) {c : OmegaOne} (hcb : c < b)
    (hdc : d ≤ c) {D L' : ℕ → Finset OmegaOne} (hD : ∀ n, ∀ x ∈ D n, x < d) {F : Fan} {k : ℕ}
    (hL : L F.1 = L' F.1) (p : Point) :
    levels (points R c) D L' F k p ⊆ levels (points R b) D L F k p := by
  rintro n ⟨hk, hn, q, hq⟩
  obtain ⟨r, hr, hrq⟩ := exists_extension hR hq.mem
  have h (i : ℕ) : Agree (D i) r q :=
    agree_of_agreeBelow hrq fun x hx ↦ (hD i x hx).trans_le hdc
  exact ⟨hk, hn, r, hr, trace_eq_iff.mpr (h _) ▸ hq.fan, (h n).trans hq.agree,
    fun h' ↦ hq.not_agree ((h _).symm.trans h'), fun s hs hsr ↦
      hL ▸ hq.above s (points_anti hcb.le hs) (hsr.trans (h _))⟩

private theorem continues_limit (h : ∀ a < b, IsStep R a) (hb : (Iio b).Nonempty)
    (hlim : ∀ a < b, ∃ c < b, a < c) : ∃ L, Continues R b L := by
  classical
  obtain ⟨f, hf, hfb, hfc⟩ := exists_cofinal hb hlim
  obtain ⟨e, he⟩ := (countable_Iio b).exists_eq_range hb
  have hC (i : ℕ) := (h (f i) (hfb i)).continues
  -- the numbers from which on the first fans are kept at the first stages
  have hm (i : ℕ) : ∃ M, ∀ k, M ≤ k → ∀ l ∈ Finset.range (i + 1), ∀ j ∈ Finset.range (i + 1),
      e l < f j →
      (k ≤ ((R (e l)).fan k).1 → (2 ^ #((R (f j)).level ((R (e l)).fan k).1 \
        (R (e l)).level ((R (e l)).fan k).1)) ^ i ≤ k) ∧
      ∀ p ∈ points R (f j), k ^ k ≤ (levels (points R (e l)) (R (e l)).level (R (e l)).level
        ((R (e l)).fan k) k p).ncard → k ^ i ≤ (levels (points R (f j)) (R (e l)).level
          (R (f j)).level ((R (e l)).fan k) k p).ncard := by
    refine eventually_atTop.mp ((eventually_all_finset _).mpr fun l _ ↦
      (eventually_all_finset _).mpr fun j _ ↦ ?_)
    by_cases hl : e l < f j
    · filter_upwards [(hC j).thin _ hl i, (hC j).keeps _ hl i] with k h₁ h₂ _
      exact ⟨h₁, h₂⟩
    · exact .of_forall fun k hl' ↦ (hl hl').elim
  choose M hM using hm
  obtain ⟨m, hmm, hm0, hMm⟩ := exists_strictMono M
  -- the numbers at which the stages change
  have hh (i : ℕ) : ∃ H, (∀ l ∈ Finset.range (i + 1), ∀ k ∈ Finset.range (m i),
      ((R (e l)).fan k).1 < H) ∧ (∀ n, H ≤ n → ∀ j ∈ Finset.range i, ∀ x,
        x ∈ (R (f j)).level n ↔ x ∈ (R (f i)).level n ∧ x < f j) ∧
      ∀ n, H ≤ n → #((R (f i)).level n) + i ≤ n := by
    obtain ⟨H, hH⟩ := eventually_atTop.mp (((eventually_all_finset (Finset.range i)).mpr
      fun j hj ↦ (hC i).coheres _ (hf (Finset.mem_range.mp hj))).and ((hC i).slack i))
    refine ⟨H + ∑ l ∈ Finset.range (i + 1), ∑ k ∈ Finset.range (m i), (((R (e l)).fan k).1 + 1),
      fun l hl k hk ↦ ?_, fun n hn ↦ (hH n (by omega)).1, fun n hn ↦ (hH n (by omega)).2⟩
    have h₁ := Finset.single_le_sum (f := fun k ↦ ((R (e l)).fan k).1 + 1)
      (fun _ _ ↦ Nat.zero_le _) hk
    have h₂ := Finset.single_le_sum
      (f := fun l ↦ ∑ k ∈ Finset.range (m i), (((R (e l)).fan k).1 + 1))
      (fun _ _ ↦ Nat.zero_le _) hl
    omega
  choose H hH hHc hHs using hh
  obtain ⟨g, hgm, hg0, hHg⟩ := exists_strictMono H
  have hco {i j n : ℕ} (hij : i ≤ j) (hn : g j ≤ n) (x : OmegaOne) :
      x ∈ (R (f i)).level n ↔ x ∈ (R (f j)).level n ∧ x < f i := by
    rcases hij.lt_or_eq with hij | rfl
    · exact hHc j n ((hHg j (Nat.zero_lt_of_lt hij)).trans hn) i (Finset.mem_range.mpr hij) x
    · exact ⟨fun hx ↦ ⟨hx, (hC i).isLevel.lt n x hx⟩, And.left⟩
  choose s hs hs' using exists_interval hgm hg0
  have hsg {i n : ℕ} (hn : g i ≤ n) : i ≤ s n := by
    by_contra! hlt
    exact absurd ((hgm.monotone (Nat.succ_le_of_lt hlt)).trans hn) (not_le.mpr (hs' n))
  let L (n : ℕ) : Finset OmegaOne := (R (f (s n))).level n
  have hG (a) (ha : a < b) : (R a).IsGood a := (h a ha).isGood
  -- a fan with a large number uses one of the first stages
  have hfan {d : OmegaOne} (hd : d < b) (u : ℕ) : ∀ᶠ k in atTop, k ≤ ((R d).fan k).1 →
      ∃ i l, u ≤ i ∧ e l = d ∧ l ∈ Finset.range (i + 1) ∧ M i ≤ k ∧
        s ((R d).fan k).1 ∈ Finset.range (i + 1) ∧ d < f (s ((R d).fan k).1) := by
    obtain ⟨l, rfl⟩ : d ∈ range e := he ▸ hd
    obtain ⟨i₀, hi₀⟩ := hfc _ hd
    filter_upwards [eventually_ge_atTop (m (max u (l + 1))), eventually_ge_atTop (g i₀)]
      with k hk hk' hkF
    obtain ⟨i, hi, hi'⟩ := exists_interval hmm hm0 k
    have hui : max u (l + 1) ≤ i := by
      by_contra! hlt
      exact absurd ((hmm.monotone (Nat.succ_le_of_lt hlt)).trans hk) (not_le.mpr hi')
    refine ⟨i, l, le_of_max_le_left hui, rfl, Finset.mem_range.mpr (by omega),
      (hMm i (by omega)).trans hi, Finset.mem_range.mpr ?_,
        hi₀.trans_le (hf.monotone (hsg (hk'.trans hkF)))⟩
    have h₁ := (hH (i + 1) l (Finset.mem_range.mpr (by omega)) k
      (Finset.mem_range.mpr hi')).trans_le (hHg (i + 1) i.succ_pos)
    exact hgm.lt_iff_lt.mp ((hs _).trans_lt h₁)
  refine ⟨L, ⟨fun n x hx ↦ ((hC _).isLevel.lt n x hx).trans (hfb _),
    monotone_nat_of_le_succ fun n x hx ↦ ?_, fun x hx ↦ ?_⟩, fun n ↦ (hC _).card_le n,
    fun u ↦ ?_, fun d hd ↦ ?_, fun d hd u ↦ ?_, fun d hd u ↦ ?_⟩
  · exact ((hco (hsg ((hs n).trans n.le_succ)) (hs _) x).mp
      ((hC _).isLevel.mono n.le_succ hx)).1
  · obtain ⟨i, hi⟩ := hfc x hx
    obtain ⟨n, hn⟩ := (hC i).isLevel.exhaust x hi
    exact ⟨max n (g i), ((hco (hsg (le_max_right _ _)) (hs _) x).mp
      ((hC i).isLevel.mono (le_max_left _ _) hn)).1⟩
  · filter_upwards [eventually_ge_atTop (g (u + 1))] with n hn
    have h₁ : u + 1 ≤ s n := hsg hn
    have h₂ := hHs (s n) n ((hHg _ (by omega)).trans (hs n))
    change #((R (f (s n))).level n) + u ≤ n
    omega
  · obtain ⟨i, hi⟩ := hfc d hd
    filter_upwards [(hC i).coheres d hi, eventually_ge_atTop (g i)] with n hn hin x
    rw [hn x, hco (hsg hin) (hs n) x, and_assoc]
    exact and_congr_right fun _ ↦ and_iff_right_of_imp fun hx ↦ hx.trans hi
  · filter_upwards [hfan hd u, eventually_ge_atTop 1] with k hk hk1 hkF
    obtain ⟨i, l, hui, rfl, hl, hMk, hj, hlt⟩ := hk hkF
    exact (Nat.pow_le_pow_right Nat.one_le_two_pow hui).trans ((hM i k hMk l hl _ hj hlt).1 hkF)
  · filter_upwards [hfan hd u, eventually_ge_atTop 1] with k hk hk1 p hp hpk
    have hkF : k ≤ ((R d).fan k).1 := by
      obtain ⟨n, hn⟩ := (Set.ncard_pos finite_levels).mp ((Nat.pow_pos hk1).trans_le hpk)
      exact hn.1.trans hn.2.1.le
    obtain ⟨i, l, hui, rfl, hl, hMk, hj, hlt⟩ := hk hkF
    refine (Nat.pow_le_pow_right hk1 hui).trans (((hM i k hMk l hl _ hj hlt).2 p
      (points_anti (hfb _).le hp) hpk).trans (Set.ncard_le_ncard ?_ finite_levels))
    exact levels_subset (L := L) (L' := (R (f (s ((R (e l)).fan k).1))).level) hG (hfb _) hlt.le
      (h _ hd).continues.isLevel.lt rfl p

/-- **There are finite sets which continue the earlier stages.** -/
theorem exists_continues (h : ∀ a < b, IsStep R a) : ∃ L, Continues R b L := by
  classical
  rcases (Iio b).eq_empty_or_nonempty with hb | hb
  · have hb' (a) : ¬ a < b := fun ha ↦ (hb ▸ ha : a ∈ (∅ : Set OmegaOne)).elim
    exact ⟨fun _ ↦ ∅, ⟨by simp, monotone_const, fun a ha ↦ (hb' a ha).elim⟩, by simp,
      fun m ↦ by simpa using eventually_ge_atTop m,
      fun a ha ↦ (hb' a ha).elim, fun a ha ↦ (hb' a ha).elim, fun a ha ↦ (hb' a ha).elim⟩
  by_cases hlim : ∀ a < b, ∃ c < b, a < c
  · exact continues_limit h hb hlim
  · push Not at hlim
    obtain ⟨a, ha, hab⟩ := hlim
    exact continues_succ (h a ha) fun x ↦ ⟨hab x, fun hx ↦ hx.trans_lt ha⟩

/-- **The rule of a stage can be chosen such that all fans are kept.** -/
theorem exists_isStep (hG : ∀ a < b, IsStep R a) (hL : Continues R b L) (F : ℕ → Fan)
    {Z : Set Point} (hZ : ∀ q, (∀ n, ∃ z ∈ Z, Agree (L n) q z) → q ∈ Z)
    (hs : ∀ d < b, Slim Z L (R d).fan) (hsF : Slim Z L F) :
    ∃ c, IsStep (Function.update R b ⟨L, F, Z, c⟩) b := by
  classical
  -- the finite sets, the points and the fans of the stages up to `b`
  let L' (d : OmegaOne) : ℕ → Finset OmegaOne := if d = b then L else (R d).level
  let F' (d : OmegaOne) : ℕ → Fan := if d = b then F else (R d).fan
  have hne : (Iic b).Nonempty := ⟨b, mem_Iic.mpr le_rfl⟩
  have hcount : (Iic b).Countable := by
    have : Iic b = insert b (Iio b) := by
      ext x
      simp [le_iff_eq_or_lt]
    exact this ▸ (countable_Iio b).insert b
  obtain ⟨e, he⟩ := hcount.exists_eq_range hne
  have heb (i : ℕ) : e i ≤ b := (he ▸ mem_range_self i : e i ∈ Iic b)
  have key (d) (hd : d ≤ b) : Monotone (L' d) ∧ Coheres d (L' d) L ∧ Thin (L' d) L (F' d) ∧
      Slim Z L (F' d) ∧ Keeps (points R d) (points R b) (L' d) L (F' d) := by
    rcases hd.lt_or_eq with hd | rfl
    · simp only [L', F', ite_eq_right hd.ne]
      exact ⟨(hG d hd).continues.isLevel.mono, hL.coheres d hd, hL.thin d hd, hs d hd,
        hL.keeps d hd⟩
    · simp only [L', F', ite_eq_left]
      exact ⟨hL.isLevel.mono, coheres_self hL.isLevel, thin_self _ _, hsF, keeps_self _ _ _⟩
  obtain ⟨c, hc⟩ := exists_keeps (X := points R b) hL.isLevel F hZ
    (fun q hq r hqr ↦ mem_points_congr (fun a ha ↦ (hG a ha).isGood) hqr hq)
    (Y := fun i ↦ points R (e i)) (fun i ↦ (key _ (heb i)).1) heb (fun i ↦ (key _ (heb i)).2.1)
    (fun i ↦ (key _ (heb i)).2.2.1) (fun i ↦ (key _ (heb i)).2.2.2.1)
    fun i ↦ (key _ (heb i)).2.2.2.2
  refine ⟨c, ?_⟩
  set R' : Run := Function.update R b ⟨L, F, Z, c⟩
  have hb : R' b = ⟨L, F, Z, c⟩ := Function.update_self _ _ _
  have hd (d : OmegaOne) (hd : d < b) : R' d = R d := Function.update_of_ne hd.ne _ _
  have hp (d : OmegaOne) (hdb : d ≤ b) : points R' d = points R d := by
    ext q
    exact forall₂_congr fun x hx ↦ by rw [hd x (hx.trans_le hdb)]
  refine ⟨?_, hb ▸ hZ, fun d hdb ↦ ?_⟩
  · rw [hb]
    refine ⟨hL.isLevel, hL.card_le, hL.slack, fun d h ↦ ?_, fun d h ↦ ?_, fun d h ↦ ?_⟩
    · exact hd d h ▸ hL.coheres d h
    · exact hd d h ▸ hL.thin d h
    · rw [hp d h.le, hp b le_rfl, hd d h]
      exact hL.keeps d h
  · obtain ⟨i, rfl⟩ : d ∈ range e := he ▸ hdb
    have h := hc i
    rw [hp _ hdb, hp b le_rfl, hb]
    have hLF : (R' (e i)).level = L' (e i) ∧ (R' (e i)).fan = F' (e i) := by
      rcases hdb.lt_or_eq with h | h
      · simp only [L', F', hd _ h, ite_eq_right h.ne, and_self]
      · simp only [h, L', F', hb, ite_eq_left, and_self]
    rw [hLF.1, hLF.2]
    exact h

end TopologyByExample.Capturing
