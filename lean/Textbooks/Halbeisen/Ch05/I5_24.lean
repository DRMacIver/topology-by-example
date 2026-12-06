/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.24: divisibility by a power of two of the counts `n*`

The item says that if `2^k` divides both `n*` and `(n + t)*` for natural numbers `k`, `n`, `t`, then
`2^k` divides `t`. Here `n*` is the glossary's `nStar n`, the number of repetition-free lists over an
`n`-element set, and the statement is one theorem about all natural numbers `k`, `n`, `t`. The
glossary gives `nStar` as a natural number, so divisibility is Mathlib's `∣` on `ℕ`.

The claim is read with `t` universally quantified: for all `k`, `n`, `t`, the two divisibility
hypotheses imply `2^k ∣ t`. The phrase "for some `t ∈ ω`" in the book is read this way, since the
proof argues for an arbitrary `t`. No degenerate-case hypothesis is added: the case `t = 0` holds
trivially, and the statement is not restricted in `k` or `n`.

The proof works from a recurrence. The count `n*` satisfies `0* = 1` and `(m+1)* = (m+1) · m* + 1`,
which is proved from the counting definition by sorting the repetition-free lists by their length.
From the recurrence:

* `m*` is even exactly when `m` is odd.
* For `q ≥ 1`, `(m + q)* - m*` is `q` times an integer `e_m`, and these integers satisfy
  `e_{m+1} = (m+1) e_m + (m+q)*`.
* For even `q` and `m ≥ 2`, `e_m` is even exactly when `m` is even. So for odd `m ≥ 3` the difference
  `(m + q)* - m*` is an odd multiple of `q`, and `2q` cannot divide both `m*` and `(m + q)*`.

These give the theorem by induction on `k`. The case `k = 1` is a parity argument. For the step from
`k` to `k + 1`, the shift `t` is reduced modulo `2^(k+1)`, using that `m*` is periodic modulo
`2^(k+1)`. The induction hypothesis then forces the reduced shift to be `0` or `2^k`, and the case
`2^k` is excluded by the last fact above.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- The count of repetition-free lists over `Fin n`, sorted by length: it is the sum of the falling
factorials `n.descFactorial k` over `k ≤ n`. The lists of length `k` correspond to the embeddings
`Fin k ↪ Fin n`. -/
private theorem i524_card_nodup_lists (n : ℕ) :
    Nat.card {l : List (Fin n) // l.Nodup} = ∑ k ∈ Finset.range (n + 1), n.descFactorial k := by
  let Ψ : (Σ k : Fin (n + 1), (Fin k.1 ↪ Fin n)) → {l : List (Fin n) // l.Nodup} :=
    fun p => ⟨List.ofFn (⇑p.2), List.nodup_ofFn.2 p.2.injective⟩
  have hΨ : Function.Bijective Ψ := by
    constructor
    · rintro ⟨⟨k, hk⟩, f⟩ ⟨⟨k', hk'⟩, g⟩ h
      have hl : List.ofFn (⇑f) = List.ofFn (⇑g) := congrArg Subtype.val h
      have hkk : k = k' := by
        have := congrArg List.length hl
        simpa using this
      subst hkk
      have hfg : (⇑f) = ⇑g := List.ofFn_injective hl
      have hfg' : f = g := DFunLike.coe_injective hfg
      subst hfg'
      rfl
    · rintro ⟨l, hl⟩
      refine ⟨⟨⟨l.length, Nat.lt_succ_of_le (by simpa using hl.length_le_card)⟩,
        ⟨fun i => l.get i, fun i j hij => hl.get_inj_iff.1 hij⟩⟩, ?_⟩
      apply Subtype.ext
      simp only [Ψ]
      exact List.ofFn_get l
  rw [← Nat.card_congr (Equiv.ofBijective Ψ hΨ), Nat.card_eq_fintype_card, Fintype.card_sigma]
  simp only [Fintype.card_embedding_eq, Fintype.card_fin]
  exact Fin.sum_univ_eq_sum_range (fun k => n.descFactorial k) (n + 1)

private theorem i524_nStar_eq_sum (n : ℕ) :
    nStar n = ∑ k ∈ Finset.range (n + 1), n.descFactorial k :=
  i524_card_nodup_lists n

private theorem i524_nStar_zero : nStar 0 = 1 := by
  rw [i524_nStar_eq_sum]
  simp

/-- The recurrence `(m+1)* = (m+1) · m* + 1`. -/
private theorem i524_nStar_succ (m : ℕ) : nStar (m + 1) = (m + 1) * nStar m + 1 := by
  rw [i524_nStar_eq_sum, i524_nStar_eq_sum, Finset.sum_range_succ', Finset.mul_sum]
  simp only [Nat.descFactorial_zero, Nat.succ_descFactorial_succ]

private theorem i524_nStar_one : nStar 1 = 2 := by
  have h := i524_nStar_succ 0
  rw [i524_nStar_zero] at h
  norm_num at h
  exact h

private theorem i524_nStar_two : nStar 2 = 5 := by
  have h := i524_nStar_succ 1
  rw [i524_nStar_one] at h
  norm_num at h
  exact h

/-- `m*` is even exactly when `m` is odd. -/
private theorem i524_even_nStar_iff (x : ℕ) : Even (nStar x) ↔ Odd x := by
  induction x with
  | zero => simp [i524_nStar_zero]
  | succ m ih =>
    rw [i524_nStar_succ, Nat.even_add_one, Nat.even_mul, ih, Nat.odd_add_one]
    rw [Nat.even_add_one, Nat.not_even_iff_odd]
    simp

/-- Each difference `(m + q)* - m*` is `q` times an integer. -/
private theorem i524_seq (q : ℕ) (hq : 0 < q) (m : ℕ) :
    ∃ e : ℤ, (nStar (m + q) : ℤ) = nStar m + q * e := by
  induction m with
  | zero =>
    obtain ⟨q', rfl⟩ : ∃ q', q = q' + 1 := ⟨q - 1, by omega⟩
    refine ⟨nStar q', ?_⟩
    rw [zero_add, i524_nStar_succ, i524_nStar_zero]
    push_cast
    ring
  | succ m ih =>
    obtain ⟨e, he⟩ := ih
    refine ⟨((m : ℤ) + 1) * e + nStar (m + q), ?_⟩
    have h1 : nStar (m + 1 + q) = (m + q + 1) * nStar (m + q) + 1 := by
      rw [show m + 1 + q = (m + q) + 1 by omega]
      exact i524_nStar_succ (m + q)
    have h2 : nStar (m + 1) = (m + 1) * nStar m + 1 := i524_nStar_succ m
    have h1' : (nStar (m + 1 + q) : ℤ) = ((m : ℤ) + q + 1) * (nStar (m + q) : ℤ) + 1 := by
      exact_mod_cast h1
    have h2' : (nStar (m + 1) : ℤ) = ((m : ℤ) + 1) * (nStar m : ℤ) + 1 := by
      exact_mod_cast h2
    rw [h1', h2', he]
    ring

/-- Divisibility by `q` is preserved by shifting `x` by multiples of `q`. -/
private theorem i524_lift (q : ℕ) (hq : 0 < q) (x u : ℕ) :
    (q : ℤ) ∣ (nStar (x + q * u) : ℤ) - nStar x := by
  induction u with
  | zero => simp
  | succ u ih =>
    obtain ⟨e, he⟩ := i524_seq q hq (x + q * u)
    rw [show x + q * (u + 1) = (x + q * u) + q by ring, he]
    have : (nStar (x + q * u) : ℤ) + q * e - nStar x
        = ((nStar (x + q * u) : ℤ) - nStar x) + q * e := by ring
    rw [this]
    exact dvd_add ih (dvd_mul_right _ _)

/-- For even `q` and `m ≥ 2`, the cofactor `e_m` of `(m + q)* = m* + q e_m` has the parity of `m`. -/
private theorem i524_core_seq (q : ℕ) (hq : 0 < q) (hq2 : 2 ∣ q) (m : ℕ) (hm : 2 ≤ m) :
    ∃ e : ℤ, (nStar (m + q) : ℤ) = nStar m + q * e ∧ (Even m ↔ Even e) := by
  induction m, hm using Nat.le_induction with
  | base =>
    obtain ⟨e1, he1⟩ := i524_seq q hq 1
    rw [i524_nStar_one] at he1
    push_cast at he1
    refine ⟨2 * e1 + (nStar (1 + q) : ℤ), ?_, ?_⟩
    · rw [show 2 + q = 1 + q + 1 by ring, i524_nStar_succ (1 + q), i524_nStar_two]
      push_cast
      rw [he1]
      ring
    · obtain ⟨j, hj⟩ := hq2
      have hodd : Odd (1 + q) := ⟨j, by omega⟩
      have hX : Even (nStar (1 + q)) := (i524_even_nStar_iff (1 + q)).2 hodd
      have hXz : Even ((nStar (1 + q) : ℕ) : ℤ) := (Int.even_natCast _).2 hX
      exact iff_of_true even_two ((even_two_mul e1).add hXz)
  | succ m hm ih =>
    obtain ⟨e, he, hpar⟩ := ih
    obtain ⟨j, hj⟩ := hq2
    refine ⟨((m : ℤ) + 1) * e + (nStar (m + q) : ℤ), ?_, ?_⟩
    · have h1 : nStar (m + 1 + q) = (m + q + 1) * nStar (m + q) + 1 := by
        rw [show m + 1 + q = (m + q) + 1 by omega]
        exact i524_nStar_succ (m + q)
      have h2 : nStar (m + 1) = (m + 1) * nStar m + 1 := i524_nStar_succ m
      have h1' : (nStar (m + 1 + q) : ℤ) = ((m : ℤ) + q + 1) * (nStar (m + q) : ℤ) + 1 := by
        exact_mod_cast h1
      have h2' : (nStar (m + 1) : ℤ) = ((m : ℤ) + 1) * (nStar m : ℤ) + 1 := by
        exact_mod_cast h2
      rw [h1', h2', he]
      ring
    · have hA : Even ((nStar (m + q) : ℕ) : ℤ) ↔ Odd (m + q) := by
        rw [Int.even_natCast]
        exact i524_even_nStar_iff (m + q)
      have hq_even : Even q := ⟨j, by omega⟩
      rcases Nat.even_or_odd m with hm' | hm'
      · have hE : Even e := hpar.1 hm'
        have hmq : Even (m + q) := hm'.add hq_even
        have hnX : ¬ Even ((nStar (m + q) : ℕ) : ℤ) := fun h =>
          (Nat.not_odd_iff_even.2 hmq) (hA.1 h)
        have hEA : Even (((m : ℤ) + 1) * e) := hE.mul_left _
        have hnot : ¬ Even (((m : ℤ) + 1) * e + (nStar (m + q) : ℤ)) := fun h =>
          hnX ((Int.even_add.1 h).1 hEA)
        have hm1 : ¬ Even (m + 1) := by
          rw [Nat.even_add_one]
          exact not_not.2 hm'
        exact iff_of_false hm1 hnot
      · have hE : ¬ Even e := fun h => (Nat.not_even_iff_odd.2 hm') (hpar.2 h)
        have hmq : Odd (m + q) := hm'.add_even hq_even
        have hX : Even ((nStar (m + q) : ℕ) : ℤ) := hA.2 hmq
        have hm1 : Even (m + 1) := by
          rw [Nat.even_add_one]
          exact Nat.not_even_iff_odd.2 hm'
        have hm1z : Even ((m : ℤ) + 1) := by
          have : ((m : ℤ) + 1) = ((m + 1 : ℕ) : ℤ) := by push_cast; ring
          rw [this]
          exact (Int.even_natCast _).2 hm1
        exact iff_of_true hm1 ((hm1z.mul_right e).add hX)

/-- If `2q` divides `n*` for an odd `n ≥ 3`, then `2q` does not divide `(n + q)*`. -/
private theorem i524_core (q : ℕ) (hq : 0 < q) (hq2 : 2 ∣ q) (n : ℕ) (hn3 : 3 ≤ n)
    (hodd : Odd n) (h : 2 * q ∣ nStar n) : ¬ 2 * q ∣ nStar (n + q) := by
  obtain ⟨e, he, hpar⟩ := i524_core_seq q hq hq2 n (by omega)
  have hnotE : ¬ Even e := fun h' => (Nat.not_even_iff_odd.2 hodd) (hpar.2 h')
  intro h2
  have hq0 : (q : ℤ) ≠ 0 := by exact_mod_cast hq.ne'
  have hz1 : ((2 * q : ℕ) : ℤ) ∣ (nStar n : ℤ) := Int.natCast_dvd_natCast.2 h
  have hz2 : ((2 * q : ℕ) : ℤ) ∣ (nStar (n + q) : ℤ) := Int.natCast_dvd_natCast.2 h2
  push_cast at hz1 hz2
  have hd : (2 * (q : ℤ)) ∣ (q : ℤ) * e := by
    have := dvd_sub hz2 hz1
    rw [he, show (nStar n : ℤ) + q * e - nStar n = q * e by ring] at this
    exact this
  have h2e : (2 : ℤ) ∣ e := by
    refine (mul_dvd_mul_iff_left hq0).1 ?_
    rw [show (q : ℤ) * 2 = 2 * q by ring]
    exact hd
  exact hnotE (even_iff_two_dvd.2 h2e)

/-- Halbeisen 5.24, for `k ≥ 1`, by induction on `k`. -/
private theorem i524_main (k : ℕ) (hk : 1 ≤ k) :
    ∀ n t : ℕ, 2 ^ k ∣ nStar n → 2 ^ k ∣ nStar (n + t) → 2 ^ k ∣ t := by
  induction k, hk using Nat.le_induction with
  | base =>
    intro n t h1 h2
    have e1 : Even (nStar n) := even_iff_two_dvd.2 (by simpa using h1)
    have e2 : Even (nStar (n + t)) := even_iff_two_dvd.2 (by simpa using h2)
    have o1 := (i524_even_nStar_iff n).1 e1
    have o2 := (i524_even_nStar_iff (n + t)).1 e2
    rw [Nat.odd_iff] at o1 o2
    norm_num
    omega
  | succ k hk ih =>
    intro n t hn ht
    obtain ⟨Q, hQ⟩ : ∃ Q, Q = 2 ^ (k + 1) := ⟨_, rfl⟩
    rw [← hQ] at hn ht ⊢
    have hQpos : 0 < Q := by rw [hQ]; positivity
    have hQk : 2 ^ k ∣ Q := by
      rw [hQ]
      exact pow_dvd_pow 2 (Nat.le_succ k)
    -- Reduce the shift modulo Q.
    have hsplit : n + t % Q + Q * (t / Q) = n + t := by
      rw [add_assoc, Nat.mod_add_div]
    have hlift := i524_lift Q hQpos (n + t % Q) (t / Q)
    rw [hsplit] at hlift
    have hQt : (Q : ℤ) ∣ (nStar (n + t) : ℤ) := Int.natCast_dvd_natCast.2 ht
    have hQr : Q ∣ nStar (n + t % Q) := by
      have := dvd_sub hQt hlift
      rw [sub_sub_cancel] at this
      exact Int.natCast_dvd_natCast.1 this
    have hr2k : 2 ^ k ∣ t % Q := ih n (t % Q) (dvd_trans hQk hn) (dvd_trans hQk hQr)
    have hrlt : t % Q < Q := Nat.mod_lt t hQpos
    obtain ⟨s, hs⟩ := hr2k
    have hs2 : s < 2 := by
      have hlt : 2 ^ k * s < 2 ^ k * 2 := by
        rw [← pow_succ, ← hQ, ← hs]
        exact hrlt
      exact Nat.lt_of_mul_lt_mul_left hlt
    interval_cases s
    · simp at hs
      exact Nat.dvd_of_mod_eq_zero hs
    · exfalso
      rw [mul_one] at hs
      rw [hs] at hQr
      have hQeq : Q = 2 * 2 ^ k := by
        rw [hQ]
        ring
      rw [hQeq] at hn hQr
      have hn2 : 2 ∣ nStar n := dvd_trans (dvd_mul_right 2 _) hn
      have hnodd : Odd n := (i524_even_nStar_iff n).1 (even_iff_two_dvd.2 hn2)
      have hn3 : 3 ≤ n := by
        rcases hnodd with ⟨j, rfl⟩
        by_contra hlt
        have hj0 : j = 0 := by omega
        subst hj0
        have h2 : 2 * 2 ^ k ∣ 2 := by simpa [i524_nStar_one] using hn
        have hle := Nat.le_of_dvd (by norm_num) h2
        have hpow : 2 ≤ 2 ^ k := by
          calc 2 = 2 ^ 1 := by norm_num
            _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk
        omega
      have hq2 : 2 ∣ 2 ^ k := dvd_pow_self 2 (by omega)
      exact i524_core (2 ^ k) (by positivity) hq2 n hn3 hnodd hn hQr

theorem two_pow_dvd_of_two_pow_dvd_nStar (k n t : ℕ)
    (h₁ : 2 ^ k ∣ nStar n) (h₂ : 2 ^ k ∣ nStar (n + t)) :
    2 ^ k ∣ t := by
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · simp
  · exact i524_main k (by omega) n t h₁ h₂

end Halbeisen
