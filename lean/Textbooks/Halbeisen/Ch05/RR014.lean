/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen, Related Result 14: Goodstein sequences

The Related Result introduces hereditary base `n` representations and Goodstein sequences, and records Goodstein's
theorem: every Goodstein sequence reaches zero. Natural numbers are Lean's `ℕ`. The hereditary base `b` representation
of `m` is rendered by the recursive function `hereditaryBump b c m`, which rewrites each base-`b` digit of `m`, and
recursively each exponent, using base `c` instead; with `c = b + 1` this is the book's replacement of `n` by `n + 1`.
The Goodstein step `goodsteinStep n m` subtracts one from that value, and `goodsteinSeq m k` is the sequence
`m₀, m₁, …` with `m₀ = m` and `m_{k+1} = G_{k+2}(m_k)`. The book's convention `G_n(0) = 0` holds automatically,
since the bump of `0` is `0`. The theorem is stated for every `m : ℕ`; the book's positive integers are a subset of
this, and `m = 0` is trivial.

The worked examples about `m = 265` are stated about the named objects: the hereditary base `2` representation,
the first Goodstein steps `265₁, …, 265₆`, and the ordinal `α₃(265)`, which replaces each base-`5` digit by `ω`
(`omegaBump`). The book's route to the theorem, left to the reader, is that the ordinals `α_k(m)` obtained in
this way from `m_k` in base `k + 2` strictly decrease while the sequence is non-zero; this claim is stated as a
Prop at the end of the file. The remark that Goodstein's theorem is not provable in Peano
Arithmetic is a metamathematical claim about provability and is not formalised here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 14 (auxiliary). The value obtained from the hereditary base `b` representation of `m`
by replacing the base `b` with `c`, both in the digits of `m` and recursively in the exponents. The sum runs over the
digit positions `i < m`; for `b ≥ 2` positions `i ≥ m` carry no digit, and the recursive call is on `i < m`. -/
-- LOCAL DEF
def hereditaryBump (b c : ℕ) (m : ℕ) : ℕ :=
  ∑ i : Fin m, ((m / b ^ (i : ℕ)) % b) * c ^ hereditaryBump b c (i : ℕ)
termination_by m
decreasing_by simp_wf

/-- Halbeisen, Related Result 14 (auxiliary). The Goodstein step `G_n` applied to `m`: replace `n` by `n + 1` in the
hereditary base `n` representation of `m` and subtract one. For `m = 0` this gives `0`. -/
-- LOCAL DEF
def goodsteinStep (n m : ℕ) : ℕ :=
  hereditaryBump n (n + 1) m - 1

/-- Halbeisen, Related Result 14 (auxiliary). The Goodstein sequence `m₀, m₁, …` for `m`: `m₀ = m` and
`m_{k+1} = G_{k+2}(m_k)`, so the first step uses base `2`. -/
-- LOCAL DEF
def goodsteinSeq (m : ℕ) : ℕ → ℕ
  | 0 => m
  | k + 1 => goodsteinStep (k + 2) (goodsteinSeq m k)

/-- Halbeisen, Related Result 14. Goodstein's theorem: for every natural number `m`, some term of the Goodstein
sequence for `m` is zero. -/
def RelatedResult.goodstein_sequence_eventually_zero : Prop :=
  ∀ m : ℕ, ∃ k : ℕ, goodsteinSeq m k = 0

/-- Halbeisen, Related Result 14 (auxiliary). The ordinal obtained from the hereditary base `b` representation of `m`
by replacing each base `b` with `ω`, both in the digits of `m` and recursively in the exponents. The terms are
summed with the highest exponent first, as in Cantor normal form. -/
-- LOCAL DEF
noncomputable def omegaBump (b m : ℕ) : Ordinal.{0} :=
  ((List.ofFn fun i : Fin m =>
    Ordinal.omega0.{0} ^ omegaBump b (i : ℕ) * (((m / b ^ (i : ℕ)) % b : ℕ) : Ordinal.{0})).reverse).sum
termination_by m
decreasing_by simp_wf

/-! ### Computing the hereditary base representations -/

private lemma lt_pow_succ_of_digit {b d e r : ℕ} (hd : d < b) (hr : r < b ^ e) :
    b ^ e * d + r < b ^ (e + 1) := by
  rw [pow_succ]
  calc b ^ e * d + r < b ^ e * d + b ^ e := by omega
    _ = b ^ e * (d + 1) := by ring
    _ ≤ b ^ e * b := Nat.mul_le_mul_left _ hd

private lemma digit_top {b d e r : ℕ} (hd : d < b) (hr : r < b ^ e) :
    (b ^ e * d + r) / b ^ e % b = d := by
  have hpos : 0 < b ^ e := by
    rcases Nat.eq_zero_or_pos (b ^ e) with h | h
    · omega
    · exact h
  rw [Nat.mul_add_div hpos, Nat.div_eq_of_lt hr, add_zero, Nat.mod_eq_of_lt hd]

private lemma digit_low {b d e r i : ℕ} (hb : 1 < b) (hi : i < e) :
    (b ^ e * d + r) / b ^ i % b = r / b ^ i % b := by
  have hpos : 0 < b ^ i := pow_pos (by omega) i
  have he : b ^ e * d = b ^ i * (b * (b ^ (e - i - 1) * d)) := by
    rw [← mul_assoc, ← mul_assoc, ← pow_succ, ← pow_add]
    congr 2
    omega
  rw [he, Nat.mul_add_div hpos, Nat.mul_add_mod]

private lemma digit_high {b x i : ℕ} (hx : x < b ^ i) : x / b ^ i % b = 0 := by
  simp [Nat.div_eq_of_lt hx]

private lemma hereditaryBump_eq_sum_range {b : ℕ} (hb : 1 < b) (c : ℕ) {x N : ℕ}
    (hx : x < b ^ N) :
    hereditaryBump b c x = ∑ i ∈ Finset.range N, (x / b ^ i % b) * c ^ hereditaryBump b c i := by
  have key : ∀ M K, M ≤ K → x < b ^ M →
      ∑ i ∈ Finset.range M, (x / b ^ i % b) * c ^ hereditaryBump b c i =
        ∑ i ∈ Finset.range K, (x / b ^ i % b) * c ^ hereditaryBump b c i := by
    intro M K hMK hM
    refine Finset.sum_subset (Finset.range_mono hMK) fun i _ hi => ?_
    have : x < b ^ i :=
      hM.trans_le (Nat.pow_le_pow_right (by omega) (by simpa using hi))
    rw [digit_high this, zero_mul]
  rw [hereditaryBump, Fin.sum_univ_eq_sum_range (fun i => (x / b ^ i % b) * c ^ hereditaryBump b c i),
    key x (x + N) (by omega) (Nat.lt_pow_self hb), ← key N (x + N) (by omega) hx]

private lemma hereditaryBump_zero (b c : ℕ) : hereditaryBump b c 0 = 0 := by
  rw [hereditaryBump]
  simp

/-- One step of the hereditary representation: peel off the leading digit. -/
private lemma hereditaryBump_pow_mul_add {b : ℕ} (hb : 1 < b) (c : ℕ) {d e r : ℕ} (hd : d < b)
    (hr : r < b ^ e) :
    hereditaryBump b c (b ^ e * d + r) = c ^ hereditaryBump b c e * d + hereditaryBump b c r := by
  rw [hereditaryBump_eq_sum_range hb c (lt_pow_succ_of_digit hd hr),
    hereditaryBump_eq_sum_range hb c hr, Finset.sum_range_succ, digit_top hd hr, add_comm, mul_comm d]
  congr 1
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [digit_low hb (Finset.mem_range.1 hi)]

private lemma hereditaryBump_digit {b : ℕ} (hb : 1 < b) (c : ℕ) {d : ℕ} (hd : d < b) :
    hereditaryBump b c d = d := by
  have := hereditaryBump_pow_mul_add hb c hd (e := 0) (r := 0) (by simp)
  simpa [hereditaryBump_zero] using this

private lemma hereditaryBump_pow_add {b : ℕ} (hb : 1 < b) (c : ℕ) {e r : ℕ} (hr : r < b ^ e) :
    hereditaryBump b c (b ^ e + r) = c ^ hereditaryBump b c e + hereditaryBump b c r := by
  simpa using hereditaryBump_pow_mul_add hb c (d := 1) hb hr

private lemma hereditaryBump_pow {b : ℕ} (hb : 1 < b) (c e : ℕ) :
    hereditaryBump b c (b ^ e) = c ^ hereditaryBump b c e := by
  simpa [hereditaryBump_zero] using hereditaryBump_pow_add hb c (e := e) (r := 0) (by positivity)

private lemma hereditaryBump_pow_mul {b : ℕ} (hb : 1 < b) (c : ℕ) {d e : ℕ} (hd : d < b) :
    hereditaryBump b c (b ^ e * d) = c ^ hereditaryBump b c e * d := by
  simpa [hereditaryBump_zero] using
    hereditaryBump_pow_mul_add hb c (e := e) (r := 0) hd (by positivity)

private lemma hereditaryBump_mul_add {b : ℕ} (hb : 1 < b) (c : ℕ) {d r : ℕ} (hd : d < b)
    (hr : r < b) :
    hereditaryBump b c (b * d + r) = c * d + hereditaryBump b c r := by
  have := hereditaryBump_pow_mul_add hb c (e := 1) hd (by simpa using hr)
  simpa [hereditaryBump_digit hb c hb] using this

private lemma hereditaryBump_mul_digit {b : ℕ} (hb : 1 < b) (c : ℕ) {d : ℕ} (hd : d < b) :
    hereditaryBump b c (b * d) = c * d := by
  simpa [hereditaryBump_zero] using hereditaryBump_mul_add hb c (r := 0) hd (by omega)

private lemma hereditaryBump_self {b : ℕ} (hb : 1 < b) (c : ℕ) : hereditaryBump b c b = c := by
  simpa [hereditaryBump_digit hb c hb] using hereditaryBump_pow hb c 1

private lemma hereditaryBump_succ_self {b : ℕ} (hb : 1 < b) (c : ℕ) :
    hereditaryBump b c (b + 1) = c + 1 := by
  simpa [hereditaryBump_digit hb c hb] using hereditaryBump_mul_add hb c (d := 1) (r := 1) hb hb

private lemma hereditaryBump_tower {b : ℕ} (hb : 1 < b) (c : ℕ) :
    hereditaryBump b c (b ^ b ^ (b + 1)) = c ^ c ^ (c + 1) := by
  rw [hereditaryBump_pow hb, hereditaryBump_pow hb, hereditaryBump_succ_self hb]

private lemma goodsteinSeq_succ (m k n b c : ℕ) (hn : k + 1 = n) (hb : k + 2 = b) (hc : b + 1 = c) :
    goodsteinSeq m n = hereditaryBump b c (goodsteinSeq m k) - 1 := by
  subst hn hb hc
  rw [goodsteinSeq, goodsteinStep]

private lemma lt_pow_of_lt_pow {b e e' r : ℕ} (hb : 0 < b) (h : r < b ^ e') (he : e' ≤ e) :
    r < b ^ e :=
  h.trans_le (Nat.pow_le_pow_right hb he)

/-- The reversed sum `f (N - 1) + ⋯ + f 0` of ordinals. -/
private def revSum (f : ℕ → Ordinal.{0}) : ℕ → Ordinal.{0}
  | 0 => 0
  | n + 1 => f n + revSum f n

private lemma ofFn_reverse_sum (f : ℕ → Ordinal.{0}) (m : ℕ) :
    ((List.ofFn fun i : Fin m => f i).reverse).sum = revSum f m := by
  induction m with
  | zero => simp [revSum]
  | succ m ih =>
    rw [List.ofFn_succ', List.concat_eq_append, List.reverse_append, List.sum_append]
    simp [revSum, ih]

private lemma revSum_stable (f : ℕ → Ordinal.{0}) {M : ℕ} (hf : ∀ i, M ≤ i → f i = 0) :
    ∀ K, M ≤ K → revSum f K = revSum f M := by
  intro K hK
  induction K, hK using Nat.le_induction with
  | base => rfl
  | succ K hMK ih => rw [revSum, hf K hMK, zero_add, ih]

private lemma revSum_congr {f g : ℕ → Ordinal.{0}} {N : ℕ} (h : ∀ i < N, f i = g i) :
    revSum f N = revSum g N := by
  induction N with
  | zero => rfl
  | succ N ih => rw [revSum, revSum, h N (by omega), ih fun i hi => h i (by omega)]

private lemma omegaBump_eq_revSum {b : ℕ} (hb : 1 < b) {x N : ℕ} (hx : x < b ^ N) :
    omegaBump b x =
      revSum (fun i => Ordinal.omega0 ^ omegaBump b i * ((x / b ^ i % b : ℕ) : Ordinal.{0})) N := by
  have hz : ∀ M, x < b ^ M → ∀ i, M ≤ i →
      Ordinal.omega0 ^ omegaBump b i * ((x / b ^ i % b : ℕ) : Ordinal.{0}) = 0 := by
    intro M hM i hi
    rw [digit_high (hM.trans_le (Nat.pow_le_pow_right (by omega) hi))]
    simp
  rw [omegaBump, ofFn_reverse_sum (fun i => Ordinal.omega0 ^ omegaBump b i *
      ((x / b ^ i % b : ℕ) : Ordinal.{0})) x,
    ← revSum_stable _ (hz x (Nat.lt_pow_self hb)) (x + N) (by omega),
    revSum_stable _ (hz N hx) (x + N) (by omega)]

private lemma omegaBump_zero (b : ℕ) : omegaBump b 0 = 0 := by
  rw [omegaBump]
  simp

private lemma omegaBump_pow_mul_add {b : ℕ} (hb : 1 < b) {d e r : ℕ} (hd : d < b)
    (hr : r < b ^ e) :
    omegaBump b (b ^ e * d + r) =
      Ordinal.omega0 ^ omegaBump b e * (d : Ordinal.{0}) + omegaBump b r := by
  rw [omegaBump_eq_revSum hb (lt_pow_succ_of_digit hd hr), omegaBump_eq_revSum hb hr, revSum,
    digit_top hd hr]
  congr 1
  refine revSum_congr fun i hi => ?_
  rw [digit_low hb hi]

private lemma omegaBump_digit {b : ℕ} (hb : 1 < b) {d : ℕ} (hd : d < b) :
    omegaBump b d = (d : Ordinal.{0}) := by
  simpa [omegaBump_zero] using omegaBump_pow_mul_add hb hd (e := 0) (r := 0) (by simp)

private lemma omegaBump_pow_add {b : ℕ} (hb : 1 < b) {e r : ℕ} (hr : r < b ^ e) :
    omegaBump b (b ^ e + r) = Ordinal.omega0 ^ omegaBump b e + omegaBump b r := by
  simpa using omegaBump_pow_mul_add hb (d := 1) hb hr

private lemma omegaBump_pow {b : ℕ} (hb : 1 < b) (e : ℕ) :
    omegaBump b (b ^ e) = Ordinal.omega0 ^ omegaBump b e := by
  simpa [omegaBump_zero] using omegaBump_pow_add hb (e := e) (r := 0) (by positivity)

private lemma omegaBump_mul_add {b : ℕ} (hb : 1 < b) {d r : ℕ} (hd : d < b) (hr : r < b) :
    omegaBump b (b * d + r) = Ordinal.omega0 * (d : Ordinal.{0}) + omegaBump b r := by
  have := omegaBump_pow_mul_add hb (e := 1) hd (by simpa using hr)
  simpa [omegaBump_digit hb hb] using this

private lemma omegaBump_self {b : ℕ} (hb : 1 < b) : omegaBump b b = Ordinal.omega0 := by
  simpa [omegaBump_digit hb hb] using omegaBump_pow hb 1

private lemma omegaBump_succ_self {b : ℕ} (hb : 1 < b) :
    omegaBump b (b + 1) = Ordinal.omega0 + 1 := by
  simpa [omegaBump_digit hb hb] using omegaBump_mul_add hb (d := 1) (r := 1) hb hb

private lemma omegaBump_tower {b : ℕ} (hb : 1 < b) :
    omegaBump b (b ^ b ^ (b + 1)) =
      Ordinal.omega0 ^ (Ordinal.omega0 ^ (Ordinal.omega0 + 1)) := by
  rw [omegaBump_pow hb, omegaBump_pow hb, omegaBump_succ_self hb]

/-- Halbeisen, Related Result 14 (example). The hereditary base `2` representation of `265` is
`2^(2^(2+1)) + 2^(2+1) + 1`: replacing the base `2` throughout it by any `c` gives `c^(c^(c+1)) + c^(c+1) + 1`. -/
theorem goodstein_265_hereditary_base_two (c : ℕ) :
    hereditaryBump 2 c 265 = c ^ c ^ (c + 1) + c ^ (c + 1) + 1 := by
  have hb : 1 < 2 := by norm_num
  rw [show (265 : ℕ) = 2 ^ 2 ^ (2 + 1) + (2 ^ (2 + 1) + 1) from rfl,
    hereditaryBump_pow_add hb c, hereditaryBump_pow_add hb c, hereditaryBump_pow hb, hereditaryBump_succ_self hb,
    hereditaryBump_digit hb c hb, add_assoc]
  all_goals norm_num

/-- Halbeisen, Related Result 14 (example). The book's `G_2(265)`: the step from `265₀` to `265₁` is
`3^(3^(3+1)) + 3^(3+1)`. -/
theorem goodstein_265_step_two :
    goodsteinStep 2 265 = 3 ^ (3 ^ (3 + 1)) + 3 ^ (3 + 1) := by
  rw [goodsteinStep, goodstein_265_hereditary_base_two, Nat.add_sub_cancel]

/-- Halbeisen, Related Result 14 (example). The displayed terms `265₁, …, 265₆` of the Goodstein sequence for `265`. -/
theorem goodstein_265_term_one : goodsteinSeq 265 1 = 3 ^ (3 ^ (3 + 1)) + 3 ^ (3 + 1) := by
  rw [goodsteinSeq_succ 265 0 1 2 3 rfl rfl rfl, goodsteinSeq, goodstein_265_hereditary_base_two,
    Nat.add_sub_cancel]

theorem goodstein_265_term_two :
    goodsteinSeq 265 2 = 4 ^ (4 ^ (4 + 1)) + 4 ^ (4 + 1) - 1 ∧
      goodsteinSeq 265 2 = 4 ^ (4 ^ (4 + 1)) + 4 ^ 4 * 3 + 4 ^ 3 * 3 + 4 ^ 2 * 3 + 4 * 3 + 3 := by
  have hb : 1 < 3 := by norm_num
  have hr : 3 ^ (3 + 1) < 3 ^ 3 ^ (3 + 1) := Nat.pow_lt_pow_right hb (by norm_num)
  have h : goodsteinSeq 265 2 = 4 ^ (4 ^ (4 + 1)) + 4 ^ (4 + 1) - 1 := by
    rw [goodsteinSeq_succ 265 1 2 3 4 rfl rfl rfl, goodstein_265_term_one, hereditaryBump_pow_add hb 4 hr,
      hereditaryBump_pow hb, hereditaryBump_succ_self hb]
  have key : ∀ T : ℕ, T + 4 ^ (4 + 1) - 1 = T + 4 ^ 4 * 3 + 4 ^ 3 * 3 + 4 ^ 2 * 3 + 4 * 3 + 3 := by
    intro T
    simp only [Nat.reducePow, Nat.reduceMul, Nat.reduceAdd]
    omega
  exact ⟨h, h.trans (key _)⟩

theorem goodstein_265_term_three :
    goodsteinSeq 265 3 =
      5 ^ (5 ^ (5 + 1)) + 5 ^ 5 * 3 + 5 ^ 3 * 3 + 5 ^ 2 * 3 + 5 * 3 + 2 := by
  have hb : 1 < 4 := by norm_num
  have hr : 4 ^ 4 * 3 + (4 ^ 3 * 3 + (4 ^ 2 * 3 + (4 * 3 + 3))) < 4 ^ 4 ^ (4 + 1) :=
    lt_pow_of_lt_pow (e' := 4 + 1) (by norm_num) (by norm_num) (by norm_num)
  rw [goodsteinSeq_succ 265 2 3 4 5 rfl rfl rfl, goodstein_265_term_two.2]
  simp only [Nat.add_assoc]
  rw [hereditaryBump_pow_add hb 5 hr, hereditaryBump_pow hb, hereditaryBump_succ_self hb,
    hereditaryBump_pow_mul_add hb 5, hereditaryBump_pow_mul_add hb 5, hereditaryBump_pow_mul_add hb 5,
    hereditaryBump_mul_add hb 5, hereditaryBump_self hb, hereditaryBump_digit hb 5 (by norm_num : 3 < 4),
    hereditaryBump_digit hb 5 (by norm_num : 2 < 4)]
  · have key : ∀ T : ℕ, T + (5 ^ 5 * 3 + (5 ^ 3 * 3 + (5 ^ 2 * 3 + (5 * 3 + 3)))) - 1 =
        T + (5 ^ 5 * 3 + (5 ^ 3 * 3 + (5 ^ 2 * 3 + (5 * 3 + 2)))) := by
      intro T
      simp only [Nat.reducePow, Nat.reduceMul]
      omega
    exact key _
  all_goals norm_num

theorem goodstein_265_term_four :
    goodsteinSeq 265 4 =
      6 ^ (6 ^ (6 + 1)) + 6 ^ 6 * 3 + 6 ^ 3 * 3 + 6 ^ 2 * 3 + 6 * 3 + 1 := by
  have hb : 1 < 5 := by norm_num
  have hr : 5 ^ 5 * 3 + (5 ^ 3 * 3 + (5 ^ 2 * 3 + (5 * 3 + 2))) < 5 ^ 5 ^ (5 + 1) :=
    lt_pow_of_lt_pow (e' := 5 + 1) (by norm_num) (by norm_num) (by norm_num)
  rw [goodsteinSeq_succ 265 3 4 5 6 rfl rfl rfl, goodstein_265_term_three]
  simp only [Nat.add_assoc]
  rewrite [hereditaryBump_pow_add hb 6 hr, hereditaryBump_pow hb, hereditaryBump_succ_self hb,
    hereditaryBump_pow_mul_add hb 6, hereditaryBump_pow_mul_add hb 6, hereditaryBump_pow_mul_add hb 6,
    hereditaryBump_mul_add hb 6, hereditaryBump_self hb, hereditaryBump_digit hb 6 (by norm_num : 3 < 5),
    hereditaryBump_digit hb 6 (by norm_num : 2 < 5)]
  · have key : ∀ T : ℕ, T + (6 ^ 6 * 3 + (6 ^ 3 * 3 + (6 ^ 2 * 3 + (6 * 3 + 2)))) - 1 =
        T + (6 ^ 6 * 3 + (6 ^ 3 * 3 + (6 ^ 2 * 3 + (6 * 3 + 1)))) := by
      intro T
      simp only [Nat.reducePow, Nat.reduceMul]
      omega
    exact key _
  all_goals norm_num

theorem goodstein_265_term_five :
    goodsteinSeq 265 5 =
      7 ^ (7 ^ (7 + 1)) + 7 ^ 7 * 3 + 7 ^ 3 * 3 + 7 ^ 2 * 3 + 7 * 3 := by
  have hb : 1 < 6 := by norm_num
  have hr : 6 ^ 6 * 3 + (6 ^ 3 * 3 + (6 ^ 2 * 3 + (6 * 3 + 1))) < 6 ^ 6 ^ (6 + 1) :=
    lt_pow_of_lt_pow (e' := 6 + 1) (by norm_num) (by norm_num) (by norm_num)
  rw [goodsteinSeq_succ 265 4 5 6 7 rfl rfl rfl, goodstein_265_term_four]
  simp only [Nat.add_assoc]
  rewrite [hereditaryBump_pow_add hb 7 hr, hereditaryBump_pow hb, hereditaryBump_succ_self hb,
    hereditaryBump_pow_mul_add hb 7, hereditaryBump_pow_mul_add hb 7, hereditaryBump_pow_mul_add hb 7,
    hereditaryBump_mul_add hb 7, hereditaryBump_self hb, hereditaryBump_digit hb 7 (by norm_num : 3 < 6),
    hereditaryBump_digit hb 7 (by norm_num : 2 < 6), hereditaryBump_digit hb 7 (by norm_num : 1 < 6)]
  · have key : ∀ T : ℕ, T + (7 ^ 7 * 3 + (7 ^ 3 * 3 + (7 ^ 2 * 3 + (7 * 3 + 1)))) - 1 =
        T + (7 ^ 7 * 3 + (7 ^ 3 * 3 + (7 ^ 2 * 3 + 7 * 3))) := by
      intro T
      simp only [Nat.reducePow, Nat.reduceMul]
      omega
    exact key _
  all_goals norm_num

theorem goodstein_265_term_six :
    goodsteinSeq 265 6 = 8 ^ (8 ^ (8 + 1)) + 8 ^ 8 * 3 + 8 ^ 3 * 3 + 8 ^ 2 * 3 + 8 * 3 - 1 ∧
      goodsteinSeq 265 6 = 8 ^ (8 ^ (8 + 1)) + 8 ^ 8 * 3 + 8 ^ 3 * 3 + 8 ^ 2 * 3 + 8 * 2 + 7 := by
  have hb : 1 < 7 := by norm_num
  have hr : 7 ^ 7 * 3 + (7 ^ 3 * 3 + (7 ^ 2 * 3 + 7 * 3)) < 7 ^ 7 ^ (7 + 1) :=
    lt_pow_of_lt_pow (e' := 7 + 1) (by norm_num) (by norm_num) (by norm_num)
  have h : goodsteinSeq 265 6 = 8 ^ (8 ^ (8 + 1)) + 8 ^ 8 * 3 + 8 ^ 3 * 3 + 8 ^ 2 * 3 + 8 * 3 - 1 := by
    rw [goodsteinSeq_succ 265 5 6 7 8 rfl rfl rfl, goodstein_265_term_five]
    simp only [Nat.add_assoc]
    rw [hereditaryBump_pow_add hb 8 hr, hereditaryBump_pow hb, hereditaryBump_succ_self hb,
      hereditaryBump_pow_mul_add hb 8, hereditaryBump_pow_mul_add hb 8, hereditaryBump_pow_mul_add hb 8,
      hereditaryBump_self hb, hereditaryBump_digit hb 8 (by norm_num : 3 < 7),
      hereditaryBump_digit hb 8 (by norm_num : 2 < 7), hereditaryBump_mul_digit hb 8]
    all_goals norm_num
  have key : ∀ T : ℕ, T + 8 ^ 8 * 3 + 8 ^ 3 * 3 + 8 ^ 2 * 3 + 8 * 3 - 1 =
      T + 8 ^ 8 * 3 + 8 ^ 3 * 3 + 8 ^ 2 * 3 + 8 * 2 + 7 := by
    intro T
    simp only [Nat.reducePow, Nat.reduceMul]
    omega
  exact ⟨h, h.trans (key _)⟩

/-- Halbeisen, Related Result 14 (example). The ordinal `α₃(265)`: the hereditary base `5` representation of
`265₃` with each `5` replaced by `ω`, which is `ω^(ω^(ω+1)) + ω^ω·3 + ω^3·3 + ω^2·3 + ω·3 + 2`. -/
theorem goodstein_265_alpha_three :
    omegaBump 5 (goodsteinSeq 265 3) =
      Ordinal.omega0.{0} ^ (Ordinal.omega0.{0} ^ (Ordinal.omega0.{0} + 1)) + Ordinal.omega0.{0} ^ Ordinal.omega0.{0} * 3
        + Ordinal.omega0.{0} ^ 3 * 3 + Ordinal.omega0.{0} ^ 2 * 3 + Ordinal.omega0.{0} * 3 + 2 := by
  have hb : 1 < 5 := by norm_num
  have hr : 5 ^ 5 * 3 + (5 ^ 3 * 3 + (5 ^ 2 * 3 + (5 * 3 + 2))) < 5 ^ 5 ^ (5 + 1) :=
    lt_pow_of_lt_pow (e' := 5 + 1) (by norm_num) (by norm_num) (by norm_num)
  rw [goodstein_265_term_three]
  simp only [Nat.add_assoc]
  rw [omegaBump_pow_add hb hr, omegaBump_pow hb, omegaBump_succ_self hb, omegaBump_pow_mul_add hb,
    omegaBump_pow_mul_add hb, omegaBump_pow_mul_add hb, omegaBump_mul_add hb,
    omegaBump_self hb, omegaBump_digit hb (by norm_num : 3 < 5),
    omegaBump_digit hb (by norm_num : 2 < 5)]
  · rw [Ordinal.opow_natCast, Ordinal.opow_natCast]
    simp only [Nat.cast_ofNat, add_assoc]
  all_goals norm_num

/-- Halbeisen, Related Result 14 (exercise). Write `α_k(m)` for the ordinal obtained from the hereditary base
`k + 2` representation of the term `m_k` by replacing each `k + 2` with `ω`. As long as the Goodstein sequence has
not reached zero, each such ordinal is strictly smaller than the one before it. Since there is no infinite
strictly decreasing sequence of ordinals, this yields Goodstein's theorem. Stated, not proved. -/
def RelatedResult.goodstein_ordinals_strictly_decreasing : Prop :=
  ∀ m k : ℕ, goodsteinSeq m k ≠ 0 →
    omegaBump (k + 3) (goodsteinSeq m (k + 1)) < omegaBump (k + 2) (goodsteinSeq m k)

end Halbeisen
