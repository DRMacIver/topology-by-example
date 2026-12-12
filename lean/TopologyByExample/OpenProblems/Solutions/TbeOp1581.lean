/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Solutions.TbeOp1581.HaightRuzsa

/-!
# TBE-OP-1581: a compact set with `A - A` a neighbourhood of `0` and null `A + A + A + A`

T. Banakh asked (Problem 12 of Banakh, Choban, Guran and Protasov, *Some open problems in
topological algebra*, arXiv:1202.1619) whether `A + A + A + A` must have nonempty interior whenever
`A ⊆ ℝ` is compact and `A - A` is a neighbourhood of `0`. We prove
`disproved : ¬ SpmAndArxivSurveys.BanakhCompactRealDiffNhdZeroImpliesFourfoldSumInterior`.

The answer is recorded in the introduction of M. Filipczak and T. Filipczak, *Some algebraic
properties of finite binary sequences*, Tatra Mt. Math. Publ. 65 (2016), 93–104: they attribute to
D. Connolly and J. H. Williamson, building on J. A. Haight's difference covers, compact sets
`A ⊆ ℝ` with `A - A` containing an interval and `k`-fold sumset of measure zero, for every `k`.
That paper was not read; the argument here is the following one.

* **Finite step** (`HaightRuzsa.lean`). By the Haight–Ruzsa construction there are `q` and
  `D ⊆ ZMod q` with `D - D = ZMod q` and fewer than `q / 4` fourfold sums.
* **Digit set.** Let `C` be the set of reals `∑ dₙ / q ^ (n + 1)` with all digits in `D`
  (read as integers in `[0, q)`). It is compact. Finite digit strings realise every residue
  modulo `q ^ m`, so the translates of `C - C` by integers cover `ℝ`, and by the Baire category
  theorem `C - C` contains a ball around some `t`. Then `A = C ∪ (C + t)` is compact and `A - A`
  contains a ball around `0`.
* **Null sumset.** The integer fourfold digit sums number fewer than `q` (at most four integers in
  `[0, 4q)` share a residue), so `C + C + C + C` is covered by `qᵐ`-adic intervals of total
  length tending to `0`, hence is null, and `A + A + A + A` is a union of five translates of it.

The route (Nathanson's form of the Haight–Ruzsa lemma, the digit construction and the translation
by `t`) was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents and by
Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1581

open Finset MeasureTheory

section Digits

variable {q : ℕ}

/-- The real number `∑ₙ d n / q ^ (n + 1)` with digit sequence `d`. -/
noncomputable def digitVal (q : ℕ) (d : ℕ → ℝ) : ℝ := ∑' n, d n / (q : ℝ) ^ (n + 1)

lemma summable_digit (hq : 2 ≤ q) {d : ℕ → ℝ} {B : ℝ} (hB : ∀ n, |d n| ≤ B) :
    Summable fun n ↦ d n / (q : ℝ) ^ (n + 1) := by
  have hq1 : (1 : ℝ) < q := by exact_mod_cast hq
  have hq0 : (0 : ℝ) < q := by linarith
  have hg : Summable fun n : ℕ ↦ B / q * (1 / (q : ℝ)) ^ n :=
    (summable_geometric_of_lt_one (by positivity) ((div_lt_one hq0).2 hq1)).mul_left _
  refine Summable.of_norm_bounded hg fun n ↦ ?_
  rw [Real.norm_eq_abs, abs_div, abs_of_pos (by positivity : (0 : ℝ) < (q : ℝ) ^ (n + 1)),
    one_div, inv_pow, pow_succ]
  calc |d n| / ((q : ℝ) ^ n * q) ≤ B / ((q : ℝ) ^ n * q) := by
        gcongr; exact hB n
    _ = B / q * ((q : ℝ) ^ n)⁻¹ := by field_simp

lemma tsum_geom_digit (hq : 2 ≤ q) (m : ℕ) :
    ∑' n, (1 : ℝ) / (q : ℝ) ^ (n + m + 1) = 1 / ((q - 1) * (q : ℝ) ^ m) := by
  have hq1 : (1 : ℝ) < q := by exact_mod_cast hq
  have hq0 : (0 : ℝ) < q := by linarith
  have : (fun n : ℕ ↦ (1 : ℝ) / (q : ℝ) ^ (n + m + 1)) =
      fun n ↦ 1 / ((q : ℝ) ^ m * q) * (1 / (q : ℝ)) ^ n := by
    ext n
    rw [one_div_pow, pow_add, pow_add, pow_one]
    field_simp
  rw [this, tsum_mul_left, tsum_geometric_of_lt_one (by positivity) ((div_lt_one hq0).2 hq1)]
  have : (q : ℝ) - 1 ≠ 0 := by linarith
  field_simp

/-- Splitting a digit expansion with nonnegative digits at most `B`: the tail after `m` digits is
at most `B / ((q - 1) q ^ m)`. -/
lemma digitVal_mem_Icc (hq : 2 ≤ q) {d : ℕ → ℝ} {B : ℝ} (h0 : ∀ n, 0 ≤ d n) (hB : ∀ n, d n ≤ B)
    (m : ℕ) :
    digitVal q d ∈ Set.Icc (∑ n ∈ range m, d n / (q : ℝ) ^ (n + 1))
      (∑ n ∈ range m, d n / (q : ℝ) ^ (n + 1) + B / ((q - 1) * (q : ℝ) ^ m)) := by
  have hq1 : (1 : ℝ) < q := by exact_mod_cast hq
  have hq0 : (0 : ℝ) < q := by linarith
  have hs := summable_digit hq (d := d) (B := B) fun n ↦ by
    rw [abs_of_nonneg (h0 n)]; exact hB n
  unfold digitVal
  rw [← hs.sum_add_tsum_nat_add m]
  have hs' : Summable fun n ↦ d (n + m) / (q : ℝ) ^ (n + m + 1) :=
    (summable_nat_add_iff m).2 hs
  have hg : Summable fun n : ℕ ↦ B * (1 / (q : ℝ) ^ (n + m + 1)) := by
    refine Summable.mul_left _ ?_
    have := summable_digit hq (d := fun _ ↦ (1 : ℝ)) (B := 1) (fun _ ↦ by simp)
    exact (summable_nat_add_iff m).2 this
  constructor
  · have : 0 ≤ ∑' n, d (n + m) / (q : ℝ) ^ (n + m + 1) :=
      tsum_nonneg fun n ↦ div_nonneg (h0 _) (by positivity)
    linarith
  · have hle : ∑' n, d (n + m) / (q : ℝ) ^ (n + m + 1) ≤
        ∑' n, B * (1 / (q : ℝ) ^ (n + m + 1)) :=
      hs'.tsum_le_tsum (fun n ↦ by
        rw [mul_one_div]
        exact div_le_div_of_nonneg_right (hB _) (by positivity)) hg
    rw [tsum_mul_left, tsum_geom_digit hq m, mul_one_div] at hle
    linarith

/-- A digit expansion whose digits vanish from `m` on is a finite sum. -/
lemma digitVal_eq_sum {d : ℕ → ℝ} {m : ℕ} (hd : ∀ n, m ≤ n → d n = 0) :
    digitVal q d = ∑ n ∈ range m, d n / (q : ℝ) ^ (n + 1) := by
  unfold digitVal
  refine tsum_eq_sum fun n hn ↦ ?_
  rw [hd n (by simpa using hn), zero_div]

/-- The compact set of digit expansions with digits in a finite set `E ⊆ ℕ`. -/
def digitSet (q : ℕ) (E : Finset ℕ) : Set ℝ :=
  {x | ∃ d : ℕ → ℕ, (∀ n, d n ∈ E) ∧ digitVal q (fun n ↦ (d n : ℝ)) = x}

lemma isCompact_digitSet (hq : 2 ≤ q) (E : Finset ℕ) : IsCompact (digitSet q E) := by
  let Φ : (ℕ → E) → ℝ := fun d ↦ digitVal q (fun n ↦ ((d n : ℕ) : ℝ))
  have hΦ : Continuous Φ := by
    refine continuous_tsum (u := fun n ↦ ((E.sup id : ℕ) : ℝ) / q * (1 / (q : ℝ)) ^ n)
      (fun n ↦ ?_) ?_ (fun n d ↦ ?_)
    · exact (continuous_of_discreteTopology
        (f := fun e : E ↦ ((e : ℕ) : ℝ) / (q : ℝ) ^ (n + 1))).comp (continuous_apply n)
    · have hq1 : (1 : ℝ) < q := by exact_mod_cast hq
      have hq0 : (0 : ℝ) < q := by linarith
      exact (summable_geometric_of_lt_one (by positivity) ((div_lt_one hq0).2 hq1)).mul_left _
    · have hq0 : (0 : ℝ) < q := by
        have : (1 : ℝ) < q := by exact_mod_cast hq
        linarith
      rw [Real.norm_eq_abs, abs_div, abs_of_pos (by positivity : (0 : ℝ) < (q : ℝ) ^ (n + 1)),
        Nat.abs_cast, one_div, inv_pow, pow_succ]
      have : ((d n : ℕ) : ℝ) ≤ (E.sup id : ℕ) := by
        exact_mod_cast le_sup (f := id) (d n).property
      calc ((d n : ℕ) : ℝ) / ((q : ℝ) ^ n * q) ≤ (E.sup id : ℕ) / ((q : ℝ) ^ n * q) := by
            gcongr
        _ = _ := by field_simp
  have : digitSet q E = Set.range Φ := by
    ext x
    constructor
    · rintro ⟨d, hd, rfl⟩
      exact ⟨fun n ↦ ⟨d n, hd n⟩, rfl⟩
    · rintro ⟨d, rfl⟩
      exact ⟨fun n ↦ d n, fun n ↦ (d n).property, rfl⟩
  rw [this]
  exact isCompact_range hΦ

end Digits

section Construction

variable {q : ℕ} [NeZero q]

/-- The digits `{d.val : d ∈ D}` of a set `D ⊆ ZMod q`. -/
def natDigits (D : Finset (ZMod q)) : Finset ℕ := D.image ZMod.val

/-- The integer sums of four digits. -/
def fourSums (E : Finset ℕ) : Finset ℕ :=
  (E ×ˢ E ×ˢ E ×ˢ E).image fun x ↦ x.1 + x.2.1 + x.2.2.1 + x.2.2.2

lemma lt_of_mem_natDigits {D : Finset (ZMod q)} {n : ℕ} (hn : n ∈ natDigits D) : n < q := by
  obtain ⟨d, -, rfl⟩ := mem_image.1 hn
  exact ZMod.val_lt d

lemma le_of_mem_fourSums {D : Finset (ZMod q)} {n : ℕ} (hn : n ∈ fourSums (natDigits D)) :
    n ≤ 4 * (q - 1) := by
  obtain ⟨⟨a, b, c, d⟩, hx, rfl⟩ := mem_image.1 hn
  simp only [mem_product] at hx
  have := lt_of_mem_natDigits hx.1
  have := lt_of_mem_natDigits hx.2.1
  have := lt_of_mem_natDigits hx.2.2.1
  have := lt_of_mem_natDigits hx.2.2.2
  dsimp only
  omega

/-- At most four integers in `[0, 4q)` share a residue modulo `q`, so the integer fourfold digit
sums number at most four times the fourfold sums in `ZMod q`. -/
lemma card_fourSums_le (D : Finset (ZMod q)) :
    #(fourSums (natDigits D)) ≤
      4 * #((D ×ˢ D ×ˢ D ×ˢ D).image fun x ↦ x.1 + x.2.1 + x.2.2.1 + x.2.2.2) := by
  classical
  have hq : 0 < q := Nat.pos_of_ne_zero (NeZero.ne q)
  refine (card_le_mul_card_image (fourSums (natDigits D)) 4 (f := fun n : ℕ ↦ (n : ZMod q))
    fun r _ ↦ ?_).trans (Nat.mul_le_mul_left 4 (card_le_card ?_))
  · refine (card_le_card_of_injOn (fun n ↦ n / q) (t := range 4) (fun n hn ↦ ?_)
      (fun n hn m hm hnm ↦ ?_)).trans (by simp)
    · have := le_of_mem_fourSums (mem_filter.1 hn).1
      simp only [coe_range, Set.mem_Iio]
      exact Nat.div_lt_of_lt_mul (by omega)
    · have h1 := (mem_filter.1 hn).2
      have h2 := (mem_filter.1 hm).2
      have h3 : n % q = m % q := (ZMod.natCast_eq_natCast_iff' n m q).1 (h1.trans h2.symm)
      have hnm' : n / q = m / q := hnm
      rw [← Nat.div_add_mod n q, ← Nat.div_add_mod m q, hnm', h3]
  · intro r hr
    obtain ⟨n, hn, rfl⟩ := mem_image.1 hr
    obtain ⟨⟨a, b, c, d⟩, hx, rfl⟩ := mem_image.1 hn
    simp only [mem_product, natDigits, mem_image] at hx
    obtain ⟨⟨a', ha', rfl⟩, ⟨b', hb', rfl⟩, ⟨c', hc', rfl⟩, ⟨d', hd', rfl⟩⟩ := hx
    refine mem_image.2 ⟨(a', b', c', d'), by simp [ha', hb', hc', hd'], ?_⟩
    simp

omit [NeZero q] in
/-- Digit expansions add digitwise. -/
lemma digitVal_add (hq : 2 ≤ q) {d e : ℕ → ℝ} {B : ℝ} (hd : ∀ n, |d n| ≤ B)
    (he : ∀ n, |e n| ≤ B) : digitVal q d + digitVal q e = digitVal q (fun n ↦ d n + e n) := by
  unfold digitVal
  rw [← (summable_digit hq hd).tsum_add (summable_digit hq he)]
  congr 1
  ext n
  ring

omit [NeZero q] in
/-- Digit expansions subtract digitwise. -/
lemma digitVal_sub (hq : 2 ≤ q) {d e : ℕ → ℝ} {B : ℝ} (hd : ∀ n, |d n| ≤ B)
    (he : ∀ n, |e n| ≤ B) : digitVal q d - digitVal q e = digitVal q (fun n ↦ d n - e n) := by
  unfold digitVal
  rw [← (summable_digit hq hd).tsum_sub (summable_digit hq he)]
  congr 1
  ext n
  ring

lemma abs_digit_le {D : Finset (ZMod q)} {d : ℕ → ℕ} (hd : ∀ n, d n ∈ natDigits D) (n : ℕ) :
    |(d n : ℝ)| ≤ q := by
  rw [Nat.abs_cast]
  exact_mod_cast (lt_of_mem_natDigits (hd n)).le

/-- Sums of four points of the digit set lie in the digit set of the fourfold digit sums. -/
lemma add_four_mem (hq : 2 ≤ q) {D : Finset (ZMod q)} {a b c d : ℝ}
    (ha : a ∈ digitSet q (natDigits D)) (hb : b ∈ digitSet q (natDigits D))
    (hc : c ∈ digitSet q (natDigits D)) (hd : d ∈ digitSet q (natDigits D)) :
    a + b + c + d ∈ digitSet q (fourSums (natDigits D)) := by
  obtain ⟨da, hda, rfl⟩ := ha
  obtain ⟨db, hdb, rfl⟩ := hb
  obtain ⟨dc, hdc, rfl⟩ := hc
  obtain ⟨dd, hdd, rfl⟩ := hd
  refine ⟨fun n ↦ da n + db n + dc n + dd n, fun n ↦ mem_image.2
    ⟨(da n, db n, dc n, dd n), by simp [hda n, hdb n, hdc n, hdd n], rfl⟩, ?_⟩
  have h1 := abs_digit_le hda
  have h2 := abs_digit_le hdb
  have h3 := abs_digit_le hdc
  have h4 := abs_digit_le hdd
  rw [digitVal_add hq (B := 2 * q) (fun n ↦ by linarith [h1 n, abs_nonneg ((da n : ℝ))])
      (fun n ↦ by linarith [h2 n, abs_nonneg ((db n : ℝ))]),
    digitVal_add hq (B := 4 * q) (fun n ↦ by
        have := abs_add_le (da n : ℝ) (db n : ℝ); linarith [h1 n, h2 n])
      (fun n ↦ by linarith [h3 n, abs_nonneg ((dc n : ℝ))]),
    digitVal_add hq (B := 4 * q) (fun n ↦ by
        have := abs_add_le ((da n : ℝ) + db n) (dc n : ℝ)
        have := abs_add_le (da n : ℝ) (db n : ℝ); linarith [h1 n, h2 n, h3 n])
      (fun n ↦ by linarith [h4 n, abs_nonneg ((dd n : ℝ))])]
  congr 1
  ext n
  push_cast
  ring

/-- The digit set of the fourfold digit sums is Lebesgue-null when there are fewer than `q` of
them. -/
lemma volume_digitSet_eq_zero (hq : 2 ≤ q) (D : Finset (ZMod q))
    (hcard : #(fourSums (natDigits D)) < q) :
    volume (digitSet q (fourSums (natDigits D))) = 0 := by
  set E := fourSums (natDigits D) with hE
  have hq1 : (1 : ℝ) < q := by exact_mod_cast hq
  have hq0 : (0 : ℝ) < q := by linarith
  have hbound : ∀ m : ℕ, volume (digitSet q E) ≤
      ENNReal.ofReal (4 * ((#E : ℝ) / q) ^ m) := by
    intro m
    let P : (Fin m → ℕ) → ℝ := fun u ↦ ∑ i : Fin m, (u i : ℝ) / (q : ℝ) ^ ((i : ℕ) + 1)
    have hsub : digitSet q E ⊆ ⋃ u ∈ Fintype.piFinset (fun _ : Fin m ↦ E),
        Set.Icc (P u) (P u + 4 / (q : ℝ) ^ m) := by
      rintro x ⟨s, hs, rfl⟩
      have hmem := digitVal_mem_Icc hq (d := fun n ↦ (s n : ℝ)) (B := 4 * ((q : ℝ) - 1))
        (fun n ↦ by positivity) (fun n ↦ by
          have := le_of_mem_fourSums (hs n)
          have h1 : ((4 * (q - 1) : ℕ) : ℝ) = 4 * ((q : ℝ) - 1) := by
            rw [Nat.cast_mul, Nat.cast_sub (by omega)]; simp
          rw [← h1]; exact_mod_cast this) m
      refine Set.mem_biUnion (x := fun i : Fin m ↦ s i)
        (Fintype.mem_piFinset.2 fun i ↦ hs i) ?_
      have hP : P (fun i : Fin m ↦ s i) = ∑ n ∈ range m, (s n : ℝ) / (q : ℝ) ^ (n + 1) :=
        Fin.sum_univ_eq_sum_range (fun n ↦ (s n : ℝ) / (q : ℝ) ^ (n + 1)) m
      have h4 : 4 * ((q : ℝ) - 1) / ((q - 1) * (q : ℝ) ^ m) = 4 / (q : ℝ) ^ m := by
        have : (q : ℝ) - 1 ≠ 0 := by linarith
        field_simp
      rw [hP]
      rw [h4] at hmem
      exact hmem
    calc volume (digitSet q E)
        ≤ volume (⋃ u ∈ Fintype.piFinset (fun _ : Fin m ↦ E),
            Set.Icc (P u) (P u + 4 / (q : ℝ) ^ m)) := measure_mono hsub
      _ ≤ ∑ u ∈ Fintype.piFinset (fun _ : Fin m ↦ E),
            volume (Set.Icc (P u) (P u + 4 / (q : ℝ) ^ m)) := measure_biUnion_finset_le _ _
      _ = ∑ _u ∈ Fintype.piFinset (fun _ : Fin m ↦ E), ENNReal.ofReal (4 / (q : ℝ) ^ m) := by
          refine sum_congr rfl fun u _ ↦ ?_
          rw [Real.volume_Icc]
          ring_nf
      _ = ENNReal.ofReal (4 * ((#E : ℝ) / q) ^ m) := by
          rw [sum_const, Fintype.card_piFinset, prod_const, card_univ, Fintype.card_fin,
            nsmul_eq_mul, ← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul (by positivity)]
          congr 1
          rw [div_pow]
          push_cast
          ring
  have hr0 : (0 : ℝ) ≤ (#E : ℝ) / q := by positivity
  have hr1 : (#E : ℝ) / q < 1 := by
    rw [div_lt_one hq0]; exact_mod_cast hcard
  have hlim : Filter.Tendsto (fun m : ℕ ↦ ENNReal.ofReal (4 * ((#E : ℝ) / q) ^ m))
      Filter.atTop (nhds (ENNReal.ofReal (4 * 0))) :=
    ENNReal.tendsto_ofReal ((tendsto_pow_atTop_nhds_zero_of_lt_one hr0 hr1).const_mul 4)
  have := ge_of_tendsto' hlim hbound
  simpa using this

/-- Points of the digit set lie in `[0, 1]`. -/
lemma digitSet_subset_Icc (hq : 2 ≤ q) (D : Finset (ZMod q)) :
    digitSet q (natDigits D) ⊆ Set.Icc 0 1 := by
  rintro x ⟨d, hd, rfl⟩
  have hq1 : (1 : ℝ) < q := by exact_mod_cast hq
  have h := digitVal_mem_Icc hq (d := fun n ↦ (d n : ℝ)) (B := (q : ℝ) - 1)
    (fun n ↦ by positivity) (fun n ↦ by
      have := lt_of_mem_natDigits (hd n)
      have h1 : ((d n : ℕ) : ℝ) ≤ ((q - 1 : ℕ) : ℝ) := by exact_mod_cast (by omega)
      rw [Nat.cast_sub (by omega)] at h1; simpa using h1) 0
  simp only [range_zero, sum_empty, pow_zero, mul_one, zero_add] at h
  rw [div_self (by linarith)] at h
  exact h

/-- Finite digit strings with digits in `D` realise every residue: for every `m` and every
integer `N` there are digit sequences `a, b`, equal from `m` on, with
`∑_{n < m} (a n - b n) / q ^ (n + 1) ≡ N / q ^ m` modulo `1`. -/
lemma exists_digits_residue {D : Finset (ZMod q)} (hD : ∀ z, ∃ a ∈ D, ∃ b ∈ D, a - b = z)
    (m : ℕ) (N : ℤ) :
    ∃ a b : ℕ → ℕ, (∀ n, a n ∈ natDigits D) ∧ (∀ n, b n ∈ natDigits D) ∧
      (∀ n, m ≤ n → a n = b n) ∧
      ∃ j : ℤ, ∑ n ∈ range m, ((a n : ℝ) - b n) / (q : ℝ) ^ (n + 1) = N / (q : ℝ) ^ m + j := by
  have hq0 : (0 : ℝ) < q := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne q)
  induction m generalizing N with
  | zero =>
    obtain ⟨a, ha, -, -, -⟩ := hD 0
    refine ⟨fun _ ↦ a.val, fun _ ↦ a.val, fun _ ↦ mem_image_of_mem _ ha,
      fun _ ↦ mem_image_of_mem _ ha, fun _ _ ↦ rfl, -N, ?_⟩
    simp
  | succ m ih =>
    obtain ⟨a', ha', b', hb', hab⟩ := hD (N : ZMod q)
    have hdvd : (q : ℤ) ∣ N - ((a'.val : ℤ) - b'.val) := by
      rw [← ZMod.intCast_eq_intCast_iff_dvd_sub]
      push_cast
      simp [hab]
    obtain ⟨N', hN'⟩ := hdvd
    obtain ⟨a, b, ha, hb, hab', j, hj⟩ := ih N'
    refine ⟨fun n ↦ if n = m then a'.val else a n, fun n ↦ if n = m then b'.val else b n,
      fun n ↦ ?_, fun n ↦ ?_, fun n hn ↦ ?_, j, ?_⟩
    · dsimp only
      split_ifs
      · exact mem_image_of_mem _ ha'
      · exact ha n
    · dsimp only
      split_ifs
      · exact mem_image_of_mem _ hb'
      · exact hb n
    · have hne : ¬ n = m := by omega
      simp only [hne, ↓reduceIte]
      exact hab' n (by omega)
    · simp only [sum_range_succ, ↓reduceIte]
      have hrest : ∑ n ∈ range m, (((if n = m then a'.val else a n : ℕ) : ℝ) -
          ((if n = m then b'.val else b n : ℕ) : ℝ)) / (q : ℝ) ^ (n + 1) =
          ∑ n ∈ range m, ((a n : ℝ) - b n) / (q : ℝ) ^ (n + 1) := by
        refine sum_congr rfl fun n hn ↦ ?_
        have hne : ¬ n = m := by simp at hn; omega
        simp only [hne, ↓reduceIte]
      rw [hrest, hj]
      have hN : (N : ℝ) = q * N' + ((a'.val : ℝ) - b'.val) := by
        have : (N : ℤ) = q * N' + ((a'.val : ℤ) - b'.val) := by linarith
        exact_mod_cast this
      rw [hN, pow_succ]
      field_simp
      ring

/-- The difference set of the digit set, together with its translates by `-1, 0, 1`, covers
`[0, 1)`. -/
lemma mem_sub_of_mem_Ico (hq : 2 ≤ q) {D : Finset (ZMod q)}
    (hD : ∀ z, ∃ a ∈ D, ∃ b ∈ D, a - b = z) {x : ℝ} (hx : x ∈ Set.Ico 0 1) :
    ∃ k : ℤ, x - k ∈ (fun p : ℝ × ℝ ↦ p.1 - p.2) ''
      (digitSet q (natDigits D) ×ˢ digitSet q (natDigits D)) := by
  set C := digitSet q (natDigits D)
  set S := (fun p : ℝ × ℝ ↦ p.1 - p.2) '' (C ×ˢ C)
  have hq1 : (1 : ℝ) < q := by exact_mod_cast hq
  have hq0 : (0 : ℝ) < q := by linarith
  have hSc : IsClosed S :=
    (((isCompact_digitSet hq _).prod (isCompact_digitSet hq _)).image continuous_sub).isClosed
  let F : Set ℝ := ⋃ k ∈ ({-1, 0, 1} : Finset ℤ), (fun y ↦ y - k) ⁻¹' S
  have hFc : IsClosed F :=
    isClosed_biUnion_finset fun k _ ↦ hSc.preimage (continuous_sub_right _)
  have hxF : x ∈ closure F := by
    rw [Metric.mem_closure_iff]
    intro ε hε
    obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one hε ((div_lt_one hq0).2 hq1 : 1 / (q : ℝ) < 1)
    set N : ℤ := ⌊x * (q : ℝ) ^ m⌋ with hNdef
    obtain ⟨a, b, ha, hb, hab, j, hj⟩ := exists_digits_residue hD m N
    set z := digitVal q (fun n ↦ (a n : ℝ)) - digitVal q (fun n ↦ (b n : ℝ)) with hz
    have hzS : z ∈ S := ⟨(_, _), ⟨⟨a, ha, rfl⟩, ⟨b, hb, rfl⟩⟩, rfl⟩
    have hzval : z = N / (q : ℝ) ^ m + j := by
      rw [hz, digitVal_sub hq (abs_digit_le ha) (abs_digit_le hb), digitVal_eq_sum
        (m := m) (fun n hn ↦ by rw [hab n hn, sub_self])]
      exact hj
    have hzI : z ∈ Set.Icc (-1 : ℝ) 1 := by
      have h1 := digitSet_subset_Icc hq D ⟨a, ha, rfl⟩
      have h2 := digitSet_subset_Icc hq D ⟨b, hb, rfl⟩
      constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
    have hqm : (0 : ℝ) < (q : ℝ) ^ m := by positivity
    have hN1 : (N : ℝ) ≤ x * (q : ℝ) ^ m := Int.floor_le _
    have hN2 : x * (q : ℝ) ^ m < N + 1 := Int.lt_floor_add_one _
    have hNq1 : (N : ℝ) / (q : ℝ) ^ m ≤ x := by rw [div_le_iff₀ hqm]; exact hN1
    have hNq2 : x < (N : ℝ) / (q : ℝ) ^ m + 1 / (q : ℝ) ^ m := by
      rw [← add_div, lt_div_iff₀ hqm]; exact hN2
    have hpow : 1 / (q : ℝ) ^ m = (1 / (q : ℝ)) ^ m := by rw [one_div_pow]
    have hsmall : 1 / (q : ℝ) ^ m ≤ 1 := by
      rw [div_le_one hqm]; exact one_le_pow₀ hq1.le
    have hjr : (-j : ℝ) ∈ Set.Ioo (-2 : ℝ) 2 := by
      constructor <;> linarith [hx.1, hx.2, hzI.1, hzI.2]
    have hjZ : -j ∈ ({-1, 0, 1} : Finset ℤ) := by
      have h1 : (-2 : ℤ) < -j := by exact_mod_cast hjr.1
      have h2 : -j < (2 : ℤ) := by exact_mod_cast hjr.2
      simp only [mem_insert, mem_singleton]
      omega
    refine ⟨z + (-j : ℤ), Set.mem_biUnion hjZ (by simpa using hzS), ?_⟩
    rw [Real.dist_eq, abs_lt]
    push_cast
    constructor <;> linarith
  obtain ⟨k, hk, hkS⟩ := Set.mem_iUnion₂.1 (hFc.closure_eq ▸ hxF)
  exact ⟨k, hkS⟩

/-- The difference set of the digit set has nonempty interior. -/
lemma exists_ball_subset_sub (hq : 2 ≤ q) {D : Finset (ZMod q)}
    (hD : ∀ z, ∃ a ∈ D, ∃ b ∈ D, a - b = z) :
    ∃ t : ℝ, ∃ ε > 0, Metric.ball t ε ⊆ (fun p : ℝ × ℝ ↦ p.1 - p.2) ''
      (digitSet q (natDigits D) ×ˢ digitSet q (natDigits D)) := by
  set S := (fun p : ℝ × ℝ ↦ p.1 - p.2) ''
    (digitSet q (natDigits D) ×ˢ digitSet q (natDigits D))
  have hSc : IsClosed S :=
    (((isCompact_digitSet hq _).prod (isCompact_digitSet hq _)).image continuous_sub).isClosed
  let f : ℤ → Set ℝ := fun k ↦ (fun y ↦ y - k) ⁻¹' S
  have hcov : ⋃ k, f k = Set.univ := by
    refine Set.eq_univ_of_forall fun x ↦ Set.mem_iUnion.2 ?_
    obtain ⟨k, hk⟩ := mem_sub_of_mem_Ico hq hD (x := Int.fract x)
      ⟨Int.fract_nonneg x, Int.fract_lt_one x⟩
    refine ⟨⌊x⌋ + k, ?_⟩
    change x - ((⌊x⌋ + k : ℤ) : ℝ) ∈ S
    rw [Int.fract] at hk
    push_cast
    convert hk using 1
    ring
  obtain ⟨k, y, hy⟩ := nonempty_interior_of_iUnion_of_closed
    (fun k ↦ hSc.preimage (continuous_sub_right _)) hcov
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 isOpen_interior y hy
  refine ⟨y - k, ε, hε, fun w hw ↦ ?_⟩
  have : w + k ∈ f k := interior_subset (hball (by
    rw [Metric.mem_ball, Real.dist_eq] at hw ⊢
    convert hw using 2; ring))
  simpa [f] using this

end Construction

/-- **Banakh's Problem 12 has a negative answer.** There is a compact set `A ⊆ ℝ` with `A - A` a
neighbourhood of `0` whose fourfold sumset `A + A + A + A` is Lebesgue-null, hence has empty
interior. -/
theorem disproved :
    ¬ SpmAndArxivSurveys.BanakhCompactRealDiffNhdZeroImpliesFourfoldSumInterior := by
  intro H
  obtain ⟨q, hq, D, hD, hcard⟩ := exists_diffCover_small_fourSums 4
  set S4 := (D ×ˢ D ×ˢ D ×ˢ D).image fun x ↦ x.1 + x.2.1 + x.2.2.1 + x.2.2.2
  have hS4 : 0 < #S4 := by
    obtain ⟨a, ha, -, -, -⟩ := hD 0
    exact card_pos.2 ⟨a + a + a + a, mem_image.2 ⟨(a, a, a, a), by simp [ha], rfl⟩⟩
  have hq2 : 2 ≤ q := by omega
  have hE : #(fourSums (natDigits D)) < q := by
    calc #(fourSums (natDigits D)) ≤ 4 * #S4 := card_fourSums_le D
      _ < q := by omega
  set C := digitSet q (natDigits D)
  obtain ⟨t, ε, hε, hball⟩ := exists_ball_subset_sub hq2 hD
  set A : Set ℝ := C ∪ (fun x ↦ x + t) '' C
  have hA : IsCompact A :=
    (isCompact_digitSet hq2 _).union
      ((isCompact_digitSet hq2 _).image (continuous_id.add continuous_const))
  have hdiff : (0 : ℝ) ∈ interior {z : ℝ | ∃ a ∈ A, ∃ b ∈ A, z = a - b} := by
    rw [mem_interior_iff_mem_nhds]
    refine Filter.mem_of_superset (Metric.ball_mem_nhds 0 hε) fun w hw ↦ ?_
    have : w + t ∈ Metric.ball t ε := by
      rw [Metric.mem_ball, Real.dist_eq] at hw ⊢
      convert hw using 2; ring
    obtain ⟨⟨c, c'⟩, ⟨hc, hc'⟩, hcc⟩ := hball this
    refine ⟨c, Or.inl hc, c' + t, Or.inr ⟨c', hc', rfl⟩, ?_⟩
    simp only at hcc
    linarith
  obtain ⟨y, hy⟩ := H A hA hdiff
  set T := digitSet q (fourSums (natDigits D))
  have hT : volume T = 0 := volume_digitSet_eq_zero hq2 D hE
  have hmemA : ∀ a ∈ A, ∃ c ∈ C, ∃ i : ℕ, i ≤ 1 ∧ a = c + i * t := by
    rintro a (ha | ⟨c, hc, rfl⟩)
    · exact ⟨a, ha, 0, by norm_num, by simp⟩
    · exact ⟨c, hc, 1, le_rfl, by simp⟩
  have hsub : {z : ℝ | ∃ a ∈ A, ∃ b ∈ A, ∃ c ∈ A, ∃ d ∈ A, z = a + b + c + d} ⊆
      ⋃ j : Fin 5, (fun x ↦ x + -((j : ℕ) * t)) ⁻¹' T := by
    rintro z ⟨a, ha, b, hb, c, hc, d, hd, rfl⟩
    obtain ⟨a', ha', ia, hia, rfl⟩ := hmemA a ha
    obtain ⟨b', hb', ib, hib, rfl⟩ := hmemA b hb
    obtain ⟨c', hc', ic, hic, rfl⟩ := hmemA c hc
    obtain ⟨d', hd', id, hid, rfl⟩ := hmemA d hd
    refine Set.mem_iUnion.2 ⟨⟨ia + ib + ic + id, by omega⟩, ?_⟩
    have := add_four_mem hq2 ha' hb' hc' hd'
    simp only [Set.mem_preimage]
    convert this using 1
    push_cast
    ring
  have hnull : volume {z : ℝ | ∃ a ∈ A, ∃ b ∈ A, ∃ c ∈ A, ∃ d ∈ A, z = a + b + c + d} = 0 :=
    measure_mono_null hsub (measure_iUnion_null_iff.2 fun j ↦ by
      rw [measure_preimage_add_right]; exact hT)
  have hpos := isOpen_interior.measure_pos volume ⟨y, hy⟩
  exact hpos.ne' (measure_mono_null interior_subset hnull)

end TopologyByExample.OpenProblems.Solutions.TbeOp1581
