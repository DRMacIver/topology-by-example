/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Arithmetic
public import TopologyByExample.Forcing.OneRandom.Bits
import TopologyByExample.Forcing.RandomGuess.Nonmeagre
import TopologyByExample.Forcing.RandomGuess.Weight
import Mathlib.Analysis.PSeries
import Mathlib.Data.Set.Finite.List

/-!
# Lists of likely values

Let a set of natural numbers be read continuously from a sequence of independent fair bits: whether
`n` belongs to it depends on the first `h n` bits only. We consider two cases.

* The set is the graph of a function `w`. We list for each `n` the at most `(n + 1) ^ 2` numbers
  which are the value of `w` at `n` with probability at least `(n + 1)⁻²`. If a function `f`
  avoids the lists at almost all places, then almost surely `w` and `f` are eventually different.
* The set is infinite. We list for each `n` at most `8 (n + 1) ^ 4` numbers. If a function `f`
  avoids the lists at almost all places, then almost surely the set of the `n` for which the bit
  with index `(n, f n)` is one splits the given set.

The lists are arithmetical in the reading. The argument is that of the notes on models with one
random real in pull request 1717 of this repository, by Codex (OpenAI's AI model) under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.OneRandom

open MeasureTheory PartitionTight Filter Encodable
open scoped ENNReal

/-- The number `n` belongs to the set which is read from the point `y`. -/
@[expose] def Hit (h : ℕ → ℕ) (C : ℕ → Str → Prop) (n : ℕ) (y : ℕ → Bool) : Prop :=
  C n (seg y (h n))

variable {h : ℕ → ℕ} {C : ℕ → Str → Prop} {𝒱 : Set (Set ℕ)}

theorem take_seg {y : ℕ → Bool} {i l : ℕ} (h : i ≤ l) : (seg y l).take i = seg y i := by
  have := eq_seg (x := y) (k := l) (List.take_prefix i (seg y l))
  rwa [List.length_take, length_seg, min_eq_left h] at this

/-- The strings of a given length with a given property form a list. -/
private theorem exists_level (L : ℕ) (D : Str → Prop) : ∃ l : List Str, l.Nodup ∧
    (∀ s, s ∈ l ↔ s.length = L ∧ D s) ∧ bits.real {y | D (seg y L)} = l.length / 2 ^ L := by
  classical
  let F := (List.finite_length_eq Bool L).toFinset.filter D
  have hF (s : Str) : s ∈ F.toList ↔ s.length = L ∧ D s := by simp [F]
  refine ⟨F.toList, F.nodup_toList, hF, ?_⟩
  rw [← bits_list F.nodup_toList fun s hs ↦ ((hF s).mp hs).1]
  congr 1
  ext y
  simp [hF]

/-- Lists of strings give lower bounds for probabilities. -/
private theorem le_level {L : ℕ} {D : Str → Prop} {l : List Str} (hl : l.Nodup)
    (h : ∀ s ∈ l, s.length = L ∧ D s) : (l.length : ℝ) / 2 ^ L ≤ bits.real {y | D (seg y L)} := by
  rw [← bits_list hl fun s hs ↦ (h s hs).1]
  exact measureReal_mono fun y hy ↦ (h _ hy).2

private theorem mem_of_ar {S : Set ℕ} (h : Ar 𝒱 fun n : ℕ ↦ n ∈ S) : S ∈ 𝒱 := by
  unfold Ar at h
  simpa using h

private theorem encard_le {T : Set ℕ} {c : ℕ} (h : ∀ F : Finset ℕ, (∀ i ∈ F, i ∈ T) → F.card ≤ c) :
    T.encard ≤ c := by
  by_contra! hc
  obtain ⟨U, hU, hUc⟩ := Set.exists_subset_encard_eq (Order.add_one_le_of_lt hc)
  have hf : U.Finite := Set.finite_of_encard_eq_coe (k := c + 1) (by simpa using hUc)
  have h1 := h hf.toFinset fun i hi ↦ hU (by simpa using hi)
  have h2 : (hf.toFinset.card : ℕ∞) = c + 1 := by rw [← hf.encard_eq_coe_toFinset_card, hUc]
  have : hf.toFinset.card = c + 1 := by exact_mod_cast h2
  omega

private theorem tsum_ne_top : ∑' n : ℕ, ENNReal.ofReal (1 / ((n : ℝ) + 1) ^ 2) ≠ ∞ := by
  have h : Summable fun n : ℕ ↦ 1 / ((n : ℝ) + 1) ^ 2 := by
    have := (summable_nat_add_iff 1).mpr (Real.summable_one_div_nat_pow.mpr one_lt_two)
    exact_mod_cast this
  exact h.tsum_ofReal_ne_top

/-! ### Values of functions -/

/-- The number `i` is the first one such that the pair of `n` and `i` belongs to the set. -/
private def First (h : ℕ → ℕ) (C : ℕ → Str → Prop) (n i : ℕ) : Set (ℕ → Bool) :=
  {y | Hit h C (Nat.pair n i) y ∧ ∀ j < i, ¬ Hit h C (Nat.pair n j) y}

private theorem first_eq (n i : ℕ) {L : ℕ} (hL : ∀ j ≤ i, h (Nat.pair n j) ≤ L) :
    First h C n i = {y | C (Nat.pair n i) ((seg y L).take (h (Nat.pair n i))) ∧
      ∀ j < i, ¬ C (Nat.pair n j) ((seg y L).take (h (Nat.pair n j)))} := by
  ext y
  simp only [First, Hit, Set.mem_ofPred_eq, take_seg (hL i le_rfl)]
  exact and_congr_right fun _ ↦ forall₂_congr fun _ hj ↦ by rw [take_seg (hL _ hj.le)]

private theorem ar_length (h𝒱 : ArithClosed 𝒱) (hh : Ar 𝒱 fun p : ℕ × ℕ ↦ h p.1 = p.2) :
    Ar 𝒱 fun p : ℕ × ℕ ↦ h p.1 ≤ p.2 := by
  obtain ⟨H, hH, hH'⟩ : ∃ H : ℕ × ℕ → Prop, Ar 𝒱 H ∧ ∀ n k, h n = k ↔ H (n, k) :=
    ⟨_, hh, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒱 fun p : ℕ × ℕ ↦ ∃ k : ℕ, H (p.1, k) ∧ k ≤ p.2 := by arith h𝒱 [hH]
  exact this.of_iff fun p ↦ by simp [← hH']

private theorem ar_take (h𝒱 : ArithClosed 𝒱) (hh : Ar 𝒱 fun p : ℕ × ℕ ↦ h p.1 = p.2)
    (hC : Ar 𝒱 fun p : ℕ × Str ↦ C p.1 p.2) :
    Ar 𝒱 fun p : ℕ × Str ↦ C p.1 (p.2.take (h p.1)) := by
  obtain ⟨H, hH, hH'⟩ : ∃ H : ℕ × ℕ → Prop, Ar 𝒱 H ∧ ∀ n k, h n = k ↔ H (n, k) :=
    ⟨_, hh, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨D, hD, hD'⟩ : ∃ D : ℕ × Str → Prop, Ar 𝒱 D ∧ ∀ n s, C n s ↔ D (n, s) :=
    ⟨_, hC, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒱 fun p : ℕ × Str ↦ ∃ k : ℕ, H (p.1, k) ∧ D (p.1, p.2.take k) := by
    arith h𝒱 [hH, hD]
  exact this.of_iff fun p ↦ by simp [← hH', ← hD']

private theorem ar_size (h𝒱 : ArithClosed 𝒱) :
    Ar 𝒱 fun p : ℕ × ℕ × ℕ ↦ 2 ^ p.2.1 ≤ (p.1 + 1) * (p.1 + 1) * p.2.2 := by
  arith h𝒱 [Primrec.nat_mul, RandomGuess.primrec_two_pow]

private theorem exists_length (n : ℕ) (g : ℕ → ℕ) : ∃ L, ∀ j ≤ n, g j ≤ L :=
  ⟨(Finset.range (n + 1)).sup g, fun _ hj ↦
    Finset.le_sup (f := g) (Finset.mem_range.mpr (Nat.lt_succ_of_le hj))⟩

private theorem measurableSet_first (n i : ℕ) : MeasurableSet (First h C n i) := by
  obtain ⟨L, hL⟩ := exists_length i fun j ↦ h (Nat.pair n j)
  rw [first_eq n i hL]
  exact measurableSet_seg L fun s ↦ C (Nat.pair n i) (s.take (h (Nat.pair n i))) ∧
    ∀ j < i, ¬ C (Nat.pair n j) (s.take (h (Nat.pair n j)))

/-- **Lists for functions.** -/
theorem exists_lists_different (h𝒱 : ArithClosed 𝒱) (hh : Ar 𝒱 fun p : ℕ × ℕ ↦ h p.1 = p.2)
    (hC : Ar 𝒱 fun p : ℕ × Str ↦ C p.1 p.2) :
    ∃ S ∈ 𝒱, (∀ n : ℕ, {i | Nat.pair n i ∈ S}.encard ≤ ((n + 1) ^ 2 : ℕ)) ∧
      ∀ f : ℕ → ℕ, (∀ᶠ n in atTop, Nat.pair n (f n) ∉ S) → ∀ᵐ y ∂bits, ∀ w : ℕ → ℕ,
        (∀ n i, Hit h C (Nat.pair n i) y ↔ w n = i) → ∀ᶠ n in atTop, w n ≠ f n := by
  let c (n i : ℕ) (s : Str) : Prop := C (Nat.pair n i) (s.take (h (Nat.pair n i)))
  let D (n i : ℕ) (s : Str) : Prop := c n i s ∧ ∀ j : ℕ, j < i → ¬ c n j s
  let Q (n i : ℕ) : Prop := ∃ (L : ℕ) (l : List Str), l.Nodup ∧
    (∀ j : ℕ, j ≤ i → h (Nat.pair n j) ≤ L) ∧ (∀ s : Str, s ∈ l → s.length = L ∧ D n i s) ∧
      2 ^ L ≤ (n + 1) * (n + 1) * l.length
  have hQ (n i : ℕ) : Q n i ↔ 1 / ((n : ℝ) + 1) ^ 2 ≤ bits.real (First h C n i) := by
    have hpos : (0 : ℝ) < ((n : ℝ) + 1) ^ 2 := by positivity
    have key (L m : ℕ) : 2 ^ L ≤ (n + 1) * (n + 1) * m ↔
        1 / ((n : ℝ) + 1) ^ 2 ≤ (m : ℝ) / 2 ^ L := by
      rw [div_le_div_iff₀ hpos (by positivity), one_mul, ← sq, mul_comm]
      exact_mod_cast Iff.rfl
    constructor
    · rintro ⟨L, l, hl, hL, hs, hc⟩
      rw [first_eq n i hL]
      exact ((key _ _).mp hc).trans (le_level (D := D n i) hl hs)
    · intro hle
      obtain ⟨L, hL⟩ := exists_length i fun j ↦ h (Nat.pair n j)
      obtain ⟨l, hl, hs, he⟩ := exists_level L (D n i)
      exact ⟨L, l, hl, hL, fun s ↦ (hs s).mp, (key _ _).mpr
        (hle.trans (((congrArg bits.real (first_eq n i hL)).trans he).le))⟩
  have hQA : Ar 𝒱 fun k : ℕ ↦ Q k.unpair.1 k.unpair.2 := by
    have hn := RandomGuess.ar_nodup h𝒱
    obtain ⟨H, hH, hH'⟩ : ∃ H : ℕ × ℕ → Prop, Ar 𝒱 H ∧ ∀ n k, h n ≤ k ↔ H (n, k) :=
      ⟨_, ar_length h𝒱 hh, fun _ _ ↦ Iff.rfl⟩
    have hDA : Ar 𝒱 fun p : (ℕ × ℕ) × Str ↦ D p.1.1 p.1.2 p.2 := by
      obtain ⟨E, hE, hE'⟩ : ∃ E : ℕ × Str → Prop, Ar 𝒱 E ∧
        ∀ n s, C n (s.take (h n)) ↔ E (n, s) := ⟨_, ar_take h𝒱 hh hC, fun _ _ ↦ Iff.rfl⟩
      simp only [D, c, hE']
      arith h𝒱 [hE, Primrec₂.natPair]
    obtain ⟨E, hE, hE'⟩ : ∃ E : (ℕ × ℕ) × Str → Prop, Ar 𝒱 E ∧
      ∀ n i s, D n i s ↔ E ((n, i), s) := ⟨_, hDA, fun _ _ _ ↦ Iff.rfl⟩
    obtain ⟨Z, hZ, hZ'⟩ : ∃ Z : ℕ × ℕ × ℕ → Prop, Ar 𝒱 Z ∧
      ∀ n L m, 2 ^ L ≤ (n + 1) * (n + 1) * m ↔ Z (n, L, m) :=
        ⟨_, ar_size h𝒱, fun _ _ _ ↦ Iff.rfl⟩
    simp only [Q, hH', hE', hZ']
    arith h𝒱 [hn, hH, hE, hZ, Primrec.unpair, Primrec₂.natPair]
  refine ⟨{k | Q k.unpair.1 k.unpair.2}, mem_of_ar hQA, fun n ↦ ?_, fun f hf ↦ ?_⟩
  · refine encard_le fun F hF ↦ ?_
    have h1 (i) (hi : i ∈ F) : 1 / ((n : ℝ) + 1) ^ 2 ≤ bits.real (First h C n i) :=
      (hQ n i).mp (by simpa using hF i hi)
    have h2 := measureReal_biUnion_finset (μ := bits) (s := F) (f := First h C n)
      (fun i _ j _ hij ↦ Set.disjoint_left.mpr fun y hy hy' ↦ by
        rcases lt_or_gt_of_ne hij with h | h
        · exact hy'.2 i h hy.1
        · exact hy.2 j h hy'.1) fun i _ ↦ measurableSet_first n i
    have h3 := (Finset.sum_le_sum h1).trans (h2.symm.le.trans measureReal_le_one)
    rw [Finset.sum_const, nsmul_eq_mul, mul_one_div, div_le_one (by positivity)] at h3
    exact_mod_cast h3
  · classical
    let E (n : ℕ) : Set (ℕ → Bool) := if Q n (f n) then ∅ else First h C n (f n)
    have hE : ∑' n, bits (E n) ≠ ∞ := by
      refine ne_top_of_le_ne_top tsum_ne_top (tsum_le_tsum fun n ↦ ?_)
      by_cases hn : Q n (f n)
      · simp [E, hn]
      · have h1 := not_le.mp (mt (hQ n (f n)).mpr hn)
        simp only [E, hn, ite_false]
        rw [← ofReal_measureReal]
        exact ENNReal.ofReal_le_ofReal h1.le
    filter_upwards [ae_eventually_notMem hE] with y hy w hw
    filter_upwards [hy, hf] with n hn hnf he
    have hnf : ¬ Q n (f n) := by simpa using hnf
    simp only [E, hnf, ite_false] at hn
    exact hn ⟨(hw n (f n)).mpr he, fun j hj hj' ↦ hj.ne (((hw n j).mp hj').symm.trans he)⟩

/-! ### Infinite sets -/

/-- The point extends `t`, and `n` is the first member of the set from `N` on. -/
private def Next (h : ℕ → ℕ) (C : ℕ → Str → Prop) (t : Str) (N n : ℕ) : Set (ℕ → Bool) :=
  {y | t = seg y t.length ∧ Hit h C n y ∧ ∀ m, N ≤ m → m < n → ¬ Hit h C m y}

private theorem next_eq (t : Str) (N n : ℕ) {L : ℕ} (hL : ∀ j ≤ n, h j ≤ L) (ht : t.length ≤ L) :
    Next h C t N n = {y | t <+: seg y L ∧ C n ((seg y L).take (h n)) ∧
      ∀ m, N ≤ m → m < n → ¬ C m ((seg y L).take (h m))} := by
  ext y
  simp only [Next, Hit, Set.mem_ofPred_eq, take_seg (hL n le_rfl)]
  refine and_congr ⟨fun h ↦ h ▸ seg_prefix y ht, eq_seg⟩ (and_congr_right fun _ ↦
    forall₃_congr fun j _ hj ↦ by rw [take_seg (hL j hj.le)])

private theorem measurableSet_next (t : Str) (N n : ℕ) : MeasurableSet (Next h C t N n) := by
  obtain ⟨L, hL⟩ := exists_length n h
  rw [next_eq t N n (L := L + t.length) (fun j hj ↦ (hL j hj).trans (Nat.le_add_right _ _))
    (Nat.le_add_left _ _)]
  exact measurableSet_seg (L + t.length) fun s ↦ t <+: s ∧ C n (s.take (h n)) ∧
    ∀ m, N ≤ m → m < n → ¬ C m (s.take (h m))

private theorem measurableSet_hit (n : ℕ) : MeasurableSet {y | Hit h C n y} :=
  measurableSet_seg (h n) (C n)

private theorem measurableSet_bit (i : ℕ) (b : Bool) : MeasurableSet {y : ℕ → Bool | y i = b} := by
  simpa using measurableSet_values {i} fun _ ↦ b

/-- The events which decide the lists. -/
private def Likely (h : ℕ → ℕ) (C : ℕ → Str → Prop) (n i : ℕ) (t : Str) (N : ℕ) (b : Bool) : Prop :=
  1 / ((n : ℝ) + 1) ^ 2 ≤ bits.real (Next h C t N n) ∧
    3 * bits.real (Next h C t N n) ≤ 4 * bits.real (Next h C t N n ∩ {y | y (Nat.pair n i) = b})

private theorem exists_likely (h𝒱 : ArithClosed 𝒱) (hh : Ar 𝒱 fun p : ℕ × ℕ ↦ h p.1 = p.2)
    (hC : Ar 𝒱 fun p : ℕ × Str ↦ C p.1 p.2) :
    {k : ℕ | ∃ (t : Str) (N : ℕ) (b : Bool), encode t ≤ k.unpair.1 ∧ N ≤ k.unpair.1 ∧
      Likely h C k.unpair.1 k.unpair.2 t N b} ∈ 𝒱 := by
  let D (n : ℕ) (t : Str) (N : ℕ) (s : Str) : Prop := t <+: s ∧ C n (s.take (h n)) ∧
    ∀ m : ℕ, N ≤ m → m < n → ¬ C m (s.take (h m))
  let I (n : ℕ) (t : Str) (N L : ℕ) (l : List Str) : Prop := t.length ≤ L ∧
    (∀ j : ℕ, j ≤ n → h j ≤ L) ∧ l.Nodup ∧
    ∀ s : Str, (s ∈ l → s.length = L ∧ D n t N s) ∧ (s.length = L ∧ D n t N s → s ∈ l)
  let J (i : ℕ) (b : Bool) (l l' : List Str) : Prop :=
    l'.Nodup ∧ ∀ s : Str, s ∈ l' → s ∈ l ∧ s[i]? = some b
  let Q (n i : ℕ) (t : Str) (N : ℕ) (b : Bool) : Prop := ∃ (L : ℕ) (l l' : List Str),
    I n t N L l ∧ Nat.pair n i < L ∧ J (Nat.pair n i) b l l' ∧
      2 ^ L ≤ (n + 1) * (n + 1) * l.length ∧ 3 * l.length ≤ 4 * l'.length
  have hQ (n i : ℕ) (t : Str) (N : ℕ) (b : Bool) : Q n i t N b ↔ Likely h C n i t N b := by
    have hpos : (0 : ℝ) < ((n : ℝ) + 1) ^ 2 := by positivity
    have key (L m : ℕ) : 2 ^ L ≤ (n + 1) * (n + 1) * m ↔
        1 / ((n : ℝ) + 1) ^ 2 ≤ (m : ℝ) / 2 ^ L := by
      rw [div_le_div_iff₀ hpos (by positivity), one_mul, ← sq, mul_comm]
      exact_mod_cast Iff.rfl
    have key' (L m m' : ℕ) : 3 * m ≤ 4 * m' ↔ 3 * ((m : ℝ) / 2 ^ L) ≤ 4 * (m' / 2 ^ L) := by
      rw [← mul_div_assoc, ← mul_div_assoc, div_le_div_iff_of_pos_right (by positivity)]
      exact_mod_cast Iff.rfl
    have hbit {L : ℕ} (hi : Nat.pair n i < L) (y : ℕ → Bool) :
        (seg y L)[Nat.pair n i]? = some b ↔ y (Nat.pair n i) = b := by simp [seg, hi]
    constructor
    · rintro ⟨L, l, l', ⟨ht, hL, hl, hs⟩, hi, ⟨hl', hs'⟩, h1, h2⟩
      have hN := next_eq (C := C) t N n hL ht
      have hs2 (s : Str) : s ∈ l ↔ s.length = L ∧ D n t N s := ⟨(hs s).1, (hs s).2⟩
      have he : bits.real (Next h C t N n) = l.length / 2 ^ L := by
        rw [hN, ← bits_list hl fun s hsl ↦ ((hs2 s).mp hsl).1]
        congr 1
        ext y
        simp [hs2, D]
      have he' : (l'.length : ℝ) / 2 ^ L ≤
          bits.real (Next h C t N n ∩ {y | y (Nat.pair n i) = b}) := by
        refine (le_level (D := fun s ↦ D n t N s ∧ s[Nat.pair n i]? = some b) hl' fun s hsl ↦
          ⟨((hs2 s).mp (hs' s hsl).1).1, ((hs2 s).mp (hs' s hsl).1).2, (hs' s hsl).2⟩).trans
            (measureReal_mono fun y hy ↦ ?_)
        exact ⟨hN ▸ hy.1, (hbit hi y).mp hy.2⟩
      refine ⟨he ▸ (key _ _).mp h1, ?_⟩
      rw [he]
      linarith [(key' L _ _).mp h2]
    · rintro ⟨h1, h2⟩
      obtain ⟨L₀, hL₀⟩ := exists_length n h
      let L := L₀ + t.length + Nat.pair n i + 1
      have hL (j) (hj : j ≤ n) : h j ≤ L := (hL₀ j hj).trans (by omega)
      have hi : Nat.pair n i < L := by omega
      have hN := next_eq (C := C) t N n hL (show t.length ≤ L by omega)
      obtain ⟨l, hl, hs, he⟩ := exists_level L (D n t N)
      obtain ⟨l', hl', hs', he'⟩ := exists_level L fun s ↦
        D n t N s ∧ s[Nat.pair n i]? = some b
      have h3 : {y | D n t N (seg y L) ∧ (seg y L)[Nat.pair n i]? = some b} =
          Next h C t N n ∩ {y | y (Nat.pair n i) = b} := by
        rw [hN]
        ext y
        exact and_congr Iff.rfl (hbit hi y)
      rw [h3] at he'
      have he : bits.real (Next h C t N n) = l.length / 2 ^ L := hN ▸ he
      rw [he, he'] at h2
      rw [he] at h1
      refine ⟨L, l, l', ⟨by omega, hL, hl, fun s ↦ iff_def.mp (hs s)⟩, hi,
        ⟨hl', fun s hsl ↦ ?_⟩, (key _ _).mpr h1, (key' L _ _).mpr h2⟩
      obtain ⟨h4, h5, h6⟩ := (hs' s).mp hsl
      exact ⟨(hs s).mpr ⟨h4, h5⟩, h6⟩
  simp only [← hQ]
  refine mem_of_ar ?_
  have hn := RandomGuess.ar_nodup h𝒱
  obtain ⟨H, hH, hH'⟩ : ∃ H : ℕ × ℕ → Prop, Ar 𝒱 H ∧ ∀ n k, h n ≤ k ↔ H (n, k) :=
    ⟨_, ar_length h𝒱 hh, fun _ _ ↦ Iff.rfl⟩
  have hDA : Ar 𝒱 fun p : (ℕ × Str × ℕ) × Str ↦ D p.1.1 p.1.2.1 p.1.2.2 p.2 := by
    obtain ⟨E, hE, hE'⟩ : ∃ E : ℕ × Str → Prop, Ar 𝒱 E ∧
      ∀ n s, C n (s.take (h n)) ↔ E (n, s) := ⟨_, ar_take h𝒱 hh hC, fun _ _ ↦ Iff.rfl⟩
    simp only [D, hE']
    arith h𝒱 [hE]
  obtain ⟨E, hE, hE'⟩ : ∃ E : (ℕ × Str × ℕ) × Str → Prop, Ar 𝒱 E ∧
    ∀ n t N s, D n t N s ↔ E ((n, t, N), s) := ⟨_, hDA, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Z, hZ, hZ'⟩ : ∃ Z : ℕ × ℕ × ℕ → Prop, Ar 𝒱 Z ∧
    ∀ n L m, 2 ^ L ≤ (n + 1) * (n + 1) * m ↔ Z (n, L, m) :=
      ⟨_, ar_size h𝒱, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Y, hY, hY'⟩ : ∃ Y : ℕ × ℕ → Prop, Ar 𝒱 Y ∧ ∀ m m', 3 * m ≤ 4 * m' ↔ Y (m, m') :=
    ⟨fun p ↦ 3 * p.1 ≤ 4 * p.2, by arith h𝒱 [Primrec.nat_mul], fun _ _ ↦ Iff.rfl⟩
  have hIA : Ar 𝒱 fun p : (ℕ × Str × ℕ) × ℕ × List Str ↦ I p.1.1 p.1.2.1 p.1.2.2 p.2.1 p.2.2 := by
    simp only [I, hH', hE']
    arith h𝒱 [hn, hH, hE]
  have hJA : Ar 𝒱 fun p : (ℕ × Bool) × List Str × List Str ↦ J p.1.1 p.1.2 p.2.1 p.2.2 := by
    simp only [J]
    arith h𝒱 [hn]
  obtain ⟨I', hI, hI'⟩ : ∃ I' : (ℕ × Str × ℕ) × ℕ × List Str → Prop, Ar 𝒱 I' ∧
    ∀ n t N L l, I n t N L l ↔ I' ((n, t, N), L, l) := ⟨_, hIA, fun _ _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨J', hJ, hJ'⟩ : ∃ J' : (ℕ × Bool) × List Str × List Str → Prop, Ar 𝒱 J' ∧
    ∀ i b l l', J i b l l' ↔ J' ((i, b), l, l') := ⟨_, hJA, fun _ _ _ _ ↦ Iff.rfl⟩
  have hQA : Ar 𝒱 fun p : (ℕ × ℕ) × Str × ℕ × Bool ↦ Q p.1.1 p.1.2 p.2.1 p.2.2.1 p.2.2.2 := by
    simp only [Q, hI', hJ', hZ', hY']
    arith h𝒱 [hI, hJ, hZ, hY, Primrec₂.natPair]
  obtain ⟨X, hX, hX'⟩ : ∃ X : (ℕ × ℕ) × Str × ℕ × Bool → Prop, Ar 𝒱 X ∧
    ∀ n i t N b, Q n i t N b ↔ X ((n, i), t, N, b) := ⟨_, hQA, fun _ _ _ _ _ ↦ Iff.rfl⟩
  simp only [hX', Set.mem_ofPred_eq]
  arith h𝒱 [hX, Primrec.unpair]

private theorem encard_likely (n : ℕ) : {i | ∃ (t : Str) (N : ℕ) (b : Bool), encode t ≤ n ∧ N ≤ n ∧
    Likely h C n i t N b}.encard ≤ (8 * (n + 1) ^ 4 : ℕ) := by
  classical
  refine encard_le fun F hF ↦ ?_
  let J : Finset (ℕ × ℕ × Bool) := Finset.range (n + 1) ×ˢ Finset.range (n + 1) ×ˢ Finset.univ
  have hJ : J.card = 2 * (n + 1) ^ 2 := by simp [J]; ring
  let P (q : ℕ × ℕ × Bool) (i : ℕ) : Prop :=
    ∃ t : Str, encode t = q.1 ∧ Likely h C n i t q.2.1 q.2.2
  have h1 : F ⊆ J.biUnion fun q ↦ F.filter (P q) := by
    intro i hi
    obtain ⟨t, N, b, ht, hN, h⟩ := hF i hi
    refine Finset.mem_biUnion.mpr ⟨(encode t, N, b), ?_, Finset.mem_filter.mpr ⟨hi, t, rfl, h⟩⟩
    simp [J, Nat.lt_succ_of_le ht, Nat.lt_succ_of_le hN]
  have h2 (q) (_ : q ∈ J) : (F.filter (P q)).card ≤ 4 * (n + 1) ^ 2 := by
    rcases (F.filter (P q)).eq_empty_or_nonempty with he | ⟨i₀, hi₀⟩
    · simp [he]
    obtain ⟨t, ht, h0, -⟩ := (Finset.mem_filter.mp hi₀).2
    have h3 := card_mul_le (measurableSet_next (h := h) (C := C) t q.2.1 n) q.2.2
      ((F.filter (P q)).image (Nat.pair n)) fun j hj ↦ by
        obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hj
        obtain ⟨t', ht', -, h⟩ := (Finset.mem_filter.mp hi).2
        obtain rfl := encode_injective (ht'.trans ht.symm)
        exact h
    rw [Finset.card_image_of_injective _ fun i j h ↦ (Nat.pair_eq_pair.mp h).2] at h3
    have h4 := (mul_le_mul_of_nonneg_left h0 (Nat.cast_nonneg (F.filter (P q)).card)).trans h3
    rw [mul_one_div, div_le_iff₀ (by positivity)] at h4
    exact_mod_cast h4
  calc
    F.card ≤ _ := Finset.card_le_card h1
    _ ≤ J.card * (4 * (n + 1) ^ 2) := Finset.card_biUnion_le_card_mul _ _ _ h2
    _ = _ := by rw [hJ]; ring

/-- The set is infinite, and from `N₀` on the bits given by its members have the value `b`. -/
private def Constant (h : ℕ → ℕ) (C : ℕ → Str → Prop) (f : ℕ → ℕ) (b : Bool) (N₀ : ℕ) :
    Set (ℕ → Bool) :=
  {y | (∀ m, ∃ n, m ≤ n ∧ Hit h C n y) ∧ ∀ n, N₀ ≤ n → Hit h C n y → y (Nat.pair n (f n)) = b}

private theorem measurableSet_constant (f : ℕ → ℕ) (b : Bool) (N₀ : ℕ) :
    MeasurableSet (Constant h C f b N₀) := by
  have h1 : Constant h C f b N₀ = (⋂ m, ⋃ n, {y | m ≤ n ∧ Hit h C n y}) ∩
      ⋂ n, {y | N₀ ≤ n → Hit h C n y → y (Nat.pair n (f n)) = b} := by
    ext y
    simp [Constant]
  rw [h1]
  refine .inter (.iInter fun m ↦ .iUnion fun n ↦ ?_) (.iInter fun n ↦ ?_)
  · exact .inter (.const _) (measurableSet_hit n)
  · exact .imp (.const _) (.imp (measurableSet_hit n) (measurableSet_bit _ b))

private theorem constant_null {f : ℕ → ℕ} (hf : ∀ᶠ n in atTop, ∀ (t : Str) (N : ℕ) (b : Bool),
    encode t ≤ n → N ≤ n → ¬ Likely h C n (f n) t N b) (b : Bool) (N₀ : ℕ) :
    bits.real (Constant h C f b N₀) = 0 := by
  by_contra h0
  set B := Constant h C f b N₀
  have hB : MeasurableSet B := measurableSet_constant f b N₀
  obtain ⟨t, ht⟩ := exists_dense hB h0 (r := 15 / 16) (by norm_num)
  set m := bits.real (cyl t)
  have hm : 0 < m := by
    change 0 < bits.real (cyl t)
    rw [bits_cyl]; positivity
  have ht0 := ENNReal.tendsto_sum_nat_add _ tsum_ne_top
  have hm4 : (0 : ℝ≥0∞) < ENNReal.ofReal (m / 4) := ENNReal.ofReal_pos.mpr (by positivity)
  obtain ⟨N, hN1, hN2, hN3, hN4⟩ := ((ht0.eventually (Iio_mem_nhds hm4)).and
    ((eventually_forall_ge_atTop.mpr hf).and ((eventually_ge_atTop N₀).and
      (eventually_ge_atTop (encode t))))).exists
  let A (j : ℕ) := Next h C t N (j + N)
  let A' (j : ℕ) := A j ∩ {y | y (Nat.pair (j + N) (f (j + N))) = b}ᶜ
  have hA (j : ℕ) : MeasurableSet (A j) := measurableSet_next _ _ _
  have hA' (j : ℕ) : MeasurableSet (A' j) := (hA j).inter (measurableSet_bit _ b).compl
  have h1 : B ∩ cyl t ⊆ ⋃ j, A j := by
    classical
    rintro y ⟨hy, hyt⟩
    have hex := hy.1 N
    obtain ⟨h1, h2⟩ := Nat.find_spec hex
    obtain ⟨j, hj⟩ := Nat.exists_eq_add_of_le' h1
    refine Set.mem_iUnion.mpr ⟨j, (mem_cyl.mp hyt).symm, hj ▸ h2, fun k hk hkj hh ↦ ?_⟩
    exact Nat.find_min hex (hj ▸ hkj) ⟨hk, hh⟩
  have h2 : (⋃ j, A' j) ⊆ cyl t \ B := by
    intro y hy
    obtain ⟨j, hj, hjb⟩ := Set.mem_iUnion.mp hy
    exact ⟨mem_cyl.mpr hj.1.symm, fun hB ↦ hjb (hB.2 _ (hN3.trans (Nat.le_add_left _ _)) hj.2.1)⟩
  have h3 : Pairwise fun i j ↦ Disjoint (A' i) (A' j) := by
    intro i j hij
    refine Set.disjoint_left.mpr fun y hy hy' ↦ ?_
    rcases lt_or_gt_of_ne hij with h | h
    · exact hy'.1.2.2 (i + N) (Nat.le_add_left _ _) (by omega) hy.1.2.1
    · exact hy.1.2.2 (j + N) (Nat.le_add_left _ _) (by omega) hy'.1.2.1
  have h4 (j : ℕ) : bits (A j) ≤
      4 * bits (A' j) + ENNReal.ofReal (1 / (((j + N : ℕ) : ℝ) + 1) ^ 2) := by
    have h5 := hN2 (j + N) (Nat.le_add_left _ _) t N b (hN4.trans (Nat.le_add_left _ _))
      (Nat.le_add_left _ _)
    have h6 : bits.real (A j) ≤ 4 * bits.real (A' j) + 1 / (((j + N : ℕ) : ℝ) + 1) ^ 2 := by
      have h7 : bits.real (A j ∩ {y | y (Nat.pair (j + N) (f (j + N))) = b}) + bits.real (A' j) =
          bits.real (A j) := measureReal_inter_add_sdiff (measurableSet_bit _ b)
      have h8 : (0 : ℝ) ≤ 1 / (((j + N : ℕ) : ℝ) + 1) ^ 2 := by positivity
      have h9 : 0 ≤ bits.real (A' j) := measureReal_nonneg
      by_cases h10 : 1 / (((j + N : ℕ) : ℝ) + 1) ^ 2 ≤ bits.real (A j)
      · have := not_le.mp fun h ↦ h5 ⟨h10, h⟩
        linarith
      · linarith
    rw [← ofReal_measureReal (s := A j), ← ofReal_measureReal (s := A' j),
      show (4 : ℝ≥0∞) = ENNReal.ofReal 4 by simp, ← ENNReal.ofReal_mul (by norm_num),
      ← ENNReal.ofReal_add (by positivity) (by positivity)]
    exact ENNReal.ofReal_le_ofReal h6
  have h5 : bits (B ∩ cyl t) ≤ 4 * bits (cyl t \ B) + ENNReal.ofReal (m / 4) := by
    refine (measure_mono h1).trans ((measure_iUnion_le _).trans
      ((tsum_le_tsum h4).trans ?_))
    rw [tsum_add, ENNReal.tsum_mul_left, ← measure_iUnion h3 hA']
    exact add_le_add (mul_le_mul_right (measure_mono h2) _) (le_of_lt hN1)
  have h6 : bits.real (B ∩ cyl t) ≤ 4 * bits.real (cyl t \ B) + m / 4 := by
    rw [← ofReal_measureReal, ← ofReal_measureReal (s := cyl t \ B),
      show (4 : ℝ≥0∞) = ENNReal.ofReal 4 by simp, ← ENNReal.ofReal_mul (by norm_num),
      ← ENNReal.ofReal_add (by positivity) (by positivity)] at h5
    exact (ENNReal.ofReal_le_ofReal_iff (by positivity)).mp h5
  have h7 : bits.real (cyl t ∩ B) + bits.real (cyl t \ B) = m := measureReal_inter_add_sdiff hB
  rw [Set.inter_comm] at h7
  linarith

/-- **Lists for infinite sets.** -/
theorem exists_lists_split (h𝒱 : ArithClosed 𝒱) (hh : Ar 𝒱 fun p : ℕ × ℕ ↦ h p.1 = p.2)
    (hC : Ar 𝒱 fun p : ℕ × Str ↦ C p.1 p.2) :
    ∃ S ∈ 𝒱, (∀ n : ℕ, {i | Nat.pair n i ∈ S}.encard ≤ (8 * (n + 1) ^ 4 : ℕ)) ∧
      ∀ f : ℕ → ℕ, (∀ᶠ n in atTop, Nat.pair n (f n) ∉ S) → ∀ᵐ y ∂bits,
        {n | Hit h C n y}.Infinite → ∀ b : Bool,
          {n | Hit h C n y ∧ y (Nat.pair n (f n)) = b}.Infinite := by
  refine ⟨_, exists_likely h𝒱 hh hC, fun n ↦ ?_, fun f hf ↦ ?_⟩
  · simpa using encard_likely (h := h) (C := C) n
  · have hf' : ∀ᶠ n in atTop, ∀ (t : Str) (N : ℕ) (b : Bool), encode t ≤ n → N ≤ n →
        ¬ Likely h C n (f n) t N b := hf.mono fun n hn t N b h1 h2 h3 ↦
      hn ⟨t, N, b, by simpa using h1, by simpa using h2, by simpa using h3⟩
    have h1 : ∀ᵐ y ∂bits, ∀ (b : Bool) (N₀ : ℕ), y ∉ Constant h C f b N₀ :=
      ae_all_iff.mpr fun b ↦ ae_all_iff.mpr fun N₀ ↦ measure_eq_zero_iff_ae_notMem.mp
        ((measureReal_eq_zero_iff (measure_ne_top _ _)).mp (constant_null hf' b N₀))
    filter_upwards [h1] with y hy hi b hfin
    obtain ⟨N, hN⟩ := hfin.bddAbove
    refine hy (!b) (N + 1) ⟨fun m ↦ ?_, fun n hn hhit ↦ ?_⟩
    · obtain ⟨n, hn, hmn⟩ := hi.exists_gt m
      exact ⟨n, hmn.le, hn⟩
    · by_contra hne
      have := hN ⟨hhit, by simpa using hne⟩
      omega

end TopologyByExample.Forcing.OneRandom
