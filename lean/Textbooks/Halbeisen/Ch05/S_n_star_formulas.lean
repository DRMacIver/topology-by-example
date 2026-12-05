/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.n_star_formulas: closed formulas for the count of repetition-free lists

This file states three formulas for the number `n*` of repetition-free lists over an `n`-element
set, the function `Halbeisen.nStar` of the glossary. The first is a sum over the number `k` of
elements used, with binomial coefficients and factorials. The second is a sum of quotients of
factorials. The third says that, for every positive `n`, `n*` is the integer part of `e · n!`,
where `e` is Euler's number, written `Real.exp 1`. All three are stated for `nStar : ℕ → ℕ`, and
the book's sums are taken over `k, j ∈ {0, …, n}` as written. The second formula is stated in the
rationals, so that each quotient `n! / j!` is the real quotient the book writes; it is an integer
since `j ≤ n`, but no integer division is involved.

The item's claims are all stated here; none is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- The repetition-free lists over `Fin n` of length `k` are exactly the injections `Fin k → Fin n`,
so there are `n.descFactorial k` of them. -/
private theorem card_nodup_length_eq (n k : ℕ) :
    Fintype.card {l : {l : List (Fin n) // l.Nodup} // l.1.length = k} = n.descFactorial k := by
  have h : Fintype.card (Fin k ↪ Fin n) = n.descFactorial k := by
    simp [Fintype.card_embedding_eq]
  rw [← h]
  symm
  refine Fintype.card_of_bijective
    (f := fun e : Fin k ↪ Fin n =>
      (⟨⟨List.ofFn e, List.nodup_ofFn.2 e.injective⟩, List.length_ofFn⟩ :
        {l : {l : List (Fin n) // l.Nodup} // l.1.length = k})) ⟨?_, ?_⟩
  · intro e₁ e₂ he
    have h1 : List.ofFn e₁ = List.ofFn e₂ := congrArg (fun x => x.1.1) he
    exact Function.Embedding.ext (fun i => congrFun (List.ofFn_injective h1) i)
  · rintro ⟨⟨l, hl⟩, hlen⟩
    subst hlen
    refine ⟨⟨l.get, List.nodup_iff_injective_get.1 hl⟩, ?_⟩
    apply Subtype.ext
    apply Subtype.ext
    simp

/-- The number of repetition-free lists over `Fin n`, counted by length, is the sum of the
descending factorials `n.descFactorial k` for `k ≤ n`. -/
private theorem nStar_eq_sum_descFactorial (n : ℕ) :
    nStar n = ∑ k ∈ Finset.range (n + 1), n.descFactorial k := by
  have hmem : ∀ l : {l : List (Fin n) // l.Nodup}, l.1.length ∈ Finset.range (n + 1) := by
    intro l
    rw [Finset.mem_range]
    have := List.Nodup.length_le_card l.2
    simp only [Fintype.card_fin] at this
    omega
  unfold nStar
  rw [Nat.card_eq_fintype_card, ← Finset.card_univ,
    Finset.card_eq_sum_card_fiberwise (f := fun l : {l : List (Fin n) // l.Nodup} => l.1.length)
      (fun l _ => hmem l)]
  refine Finset.sum_congr rfl (fun k _ => ?_)
  rw [← card_nodup_length_eq n k, Fintype.card_subtype]

/-- The sum of the quotients `n! / j!` over `j ≤ n`, as an identity in any field of
characteristic zero, equals `n*` (the count of repetition-free lists). -/
private theorem nStar_eq_sum_div (K : Type*) [Field K] [CharZero K] (n : ℕ) :
    (nStar n : K) = ∑ j ∈ Finset.range (n + 1), (n.factorial : K) / (j.factorial : K) := by
  rw [nStar_eq_sum_descFactorial]
  push_cast
  rw [← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl (fun j hj => ?_)
  have hj' : j ≤ n := by
    rw [Finset.mem_range] at hj
    omega
  have h1 : (n - (n - j)).factorial * n.descFactorial (n - j) = n.factorial :=
    Nat.factorial_mul_descFactorial (Nat.sub_le n j)
  rw [Nat.sub_sub_self hj'] at h1
  have h2 : (j.factorial : K) * (n.descFactorial (n - j) : K) = (n.factorial : K) := by
    exact_mod_cast h1
  rw [eq_div_iff (Nat.cast_ne_zero.2 (Nat.factorial_ne_zero j))]
  rw [mul_comm]
  exact h2

/-- Halbeisen 5.S.n_star_formulas. The number `n*` of repetition-free lists over an `n`-element
set equals the sum, over `k` from `0` to `n`, of the binomial coefficient `n choose k` times `k!`. -/
theorem nStar_eq_sum_choose_mul_factorial (n : ℕ) :
    nStar n = ∑ k ∈ Finset.range (n + 1), n.choose k * k.factorial := by
  rw [nStar_eq_sum_descFactorial]
  refine Finset.sum_congr rfl (fun k _ => ?_)
  rw [Nat.descFactorial_eq_factorial_mul_choose, mul_comm]

/-- Halbeisen 5.S.n_star_formulas. The number `n*` of repetition-free lists over an `n`-element
set equals the sum, over `j` from `0` to `n`, of `n! / j!`, computed in the rationals. -/
theorem nStar_eq_sum_factorial_div (n : ℕ) :
    (nStar n : ℚ) = ∑ j ∈ Finset.range (n + 1), (n.factorial : ℚ) / (j.factorial : ℚ) :=
  nStar_eq_sum_div ℚ n

/-- Halbeisen 5.S.n_star_formulas. For every positive natural number `n`, `n*` is the integer part
of `e` times `n!`, where `e` is Euler's number. -/
theorem nStar_eq_floor_exp_one_mul_factorial (n : ℕ) (hn : 0 < n) :
    (nStar n : ℤ) = ⌊Real.exp 1 * (n.factorial : ℝ)⌋ := by
  have hS : (nStar n : ℝ) = (n.factorial : ℝ) * ∑ j ∈ Finset.range (n + 1), 1 / (j.factorial : ℝ) := by
    rw [nStar_eq_sum_div ℝ n, Finset.mul_sum]
    refine Finset.sum_congr rfl (fun j _ => ?_)
    ring
  have hlow : ∑ j ∈ Finset.range (n + 1), 1 / (j.factorial : ℝ) ≤ Real.exp 1 := by
    have := Real.sum_le_exp_of_nonneg (zero_le_one' ℝ) (n + 1)
    simpa using this
  have hup := Real.exp_bound (x := 1) (by simp) (n := n + 1) (by omega)
  simp only [one_pow, abs_one, one_mul] at hup
  have hup' := (abs_le.1 hup).2
  have hF : (0 : ℝ) < n.factorial := by exact_mod_cast Nat.factorial_pos n
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
  symm
  rw [Int.floor_eq_iff]
  push_cast
  rw [hS]
  refine ⟨?_, ?_⟩
  · have := mul_le_mul_of_nonneg_left hlow hF.le
    linarith
  · have h3 := mul_le_mul_of_nonneg_left hup' hF.le
    have hX : (n.factorial : ℝ) * (((n + 1).succ : ℕ) : ℝ) / (((n + 1).factorial : ℝ) * ((n + 1 : ℕ) : ℝ))
        = ((n : ℝ) + 2) / (((n : ℝ) + 1) * ((n : ℝ) + 1)) := by
      rw [Nat.factorial_succ]
      push_cast
      field_simp
      ring
    have hlt : ((n : ℝ) + 2) / (((n : ℝ) + 1) * ((n : ℝ) + 1)) < 1 := by
      rw [div_lt_one (by positivity)]
      nlinarith
    have h4 : (n.factorial : ℝ) * (Real.exp 1 - ∑ j ∈ Finset.range (n + 1), 1 / (j.factorial : ℝ))
        ≤ ((n : ℝ) + 2) / (((n : ℝ) + 1) * ((n : ℝ) + 1)) := by
      rw [← hX]
      refine h3.trans (le_of_eq ?_)
      ring
    nlinarith

end Halbeisen
