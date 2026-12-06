/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.product_mod7_example: an infinite monochromatic product of sets of multiples

The book's first example of a generalisation of Ramsey's theorem colours the product
`[ω]^2 × [ω]^3 × [ω]^1` with two colours by a primality test on `2 ^ (x₁ · x₂) + 13 ^ (y₁ · y₂ · y₃) + 17 ^ z₁ - 3`.
It then observes that, for the infinite sets `H₁` of multiples of three, `H₂` of multiples of two and `H₃` of
multiples of six, a calculation modulo seven shows that `[H₁]^2 × [H₂]^3 × [H₃]^1` is an infinite monochromatic set.
The colouring is formalized as `pi1Colouring`, a total function on triples of finite sets of naturals
(`Fin 3 → Finset ℕ → Fin 2`), where the product of the elements of a finite set stands for the book's product of
its elements. The sizes `2, 3, 1` and the sets `H₁, H₂, H₃` are `productSizes` and `productSets`. The claims are
that the product `[H₁]^2 × [H₂]^3 × [H₃]^1` is monochromatic for `pi1Colouring`, and that it is infinite.
Both `pi1Colouring` and the two auxiliary sequences are local to this item and are marked `LOCAL DEF` below.
No claim of the item is deferred, and no degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 4.S.product_mod7_example. The sizes `2, 3, 1` of the three coordinates of the product
`[ω]^2 × [ω]^3 × [ω]^1`. -/
def productSizes : Fin 3 → ℕ := ![2, 3, 1]

-- LOCAL DEF
/-- Halbeisen 4.S.product_mod7_example. The sets `H₁ = {3 k : k ∈ ω}`, `H₂ = {2 k : k ∈ ω}` and
`H₃ = {6 k : k ∈ ω}` of multiples of three, two and six, in the order of the coordinates. -/
def productSets : Fin 3 → Set ℕ :=
  ![Set.range fun k : ℕ => 3 * k, Set.range fun k : ℕ => 2 * k, Set.range fun k : ℕ => 6 * k]

-- LOCAL DEF
/-- Halbeisen 4.S.product_mod7_example. The colouring `π₁` of the product `[ω]^2 × [ω]^3 × [ω]^1` with two
colours. A triple `x = (x₀, x₁, x₂)` of finite sets, of sizes `2, 3, 1`, gets colour `1` when
`2 ^ (∏ x₀) + 13 ^ (∏ x₁) + 17 ^ (∏ x₂) - 3` is prime and colour `0` otherwise, where `∏ xᵢ` is the product of
the elements of `xᵢ`. On the book's domain this is the book's colouring. The subtraction is harmless: the sum of
the three powers is at least `3`. -/
def pi1Colouring (x : Fin 3 → Finset ℕ) : Fin 2 :=
  if Nat.Prime (2 ^ (∏ a ∈ x 0, a) + 13 ^ (∏ a ∈ x 1, a) + 17 ^ (∏ a ∈ x 2, a) - 3) then 1 else 0

-- The power of two of an exponent divisible by three is congruent to one modulo seven, and similarly for
-- the other bases used in the colouring.
private lemma pow_mod_seven_of_dvd {b k e : ℕ} (hb : b ^ k % 7 = 1) (hk : k ∣ e) : b ^ e % 7 = 1 := by
  obtain ⟨m, rfl⟩ := hk
  rw [pow_mul, Nat.pow_mod, hb, one_pow]
  norm_num

private lemma seven_dvd_sub (A B C : ℕ) (hA : A % 7 = 1) (hB : B % 7 = 1) (hC : C % 7 = 1) :
    7 ∣ A + B + C - 3 := by
  omega

-- A nonempty finite set of multiples of `d` has a member, which is a multiple of `d` and divides the product.
private lemma dvd_prod_of_mem_finSubsets {d n : ℕ} {S : Set ℕ} (hS : ∀ a ∈ S, d ∣ a) {s : Finset ℕ}
    (hs : s ∈ finSubsets S n) (hn : 0 < n) : d ∣ ∏ a ∈ s, a := by
  have hc : 0 < s.card := hs.2 ▸ hn
  obtain ⟨a, ha⟩ := Finset.card_pos.mp hc
  have haS : a ∈ S := hs.1 (Finset.mem_coe.mpr ha)
  exact (hS a haS).trans (Finset.dvd_prod_of_mem (fun a : ℕ => a) ha)

private lemma dvd_of_mem_range_mul {d a : ℕ} (h : a ∈ Set.range fun k : ℕ => d * k) : d ∣ a := by
  obtain ⟨k, rfl⟩ := Set.mem_range.mp h
  exact dvd_mul_right d k

-- A set of two distinct multiples of three has product different from three.
private lemma prod_ne_three_of_pair {s : Finset ℕ} (hs : s ∈ finSubsets (Set.range fun k : ℕ => 3 * k) 2) :
    ∏ a ∈ s, a ≠ 3 := by
  obtain ⟨a, b, hab, rfl⟩ := Finset.card_eq_two.mp hs.2
  have ha3 : 3 ∣ a := dvd_of_mem_range_mul (hs.1 (by simp))
  have hb3 : 3 ∣ b := dvd_of_mem_range_mul (hs.1 (by simp))
  obtain ⟨k, rfl⟩ := ha3
  obtain ⟨j, rfl⟩ := hb3
  rw [Finset.prod_pair hab]
  intro h
  have h' : 9 * (k * j) = 3 := by rw [← h]; ring
  generalize k * j = t at h'
  omega

-- The colour of a triple is `0` whenever the exponents are as in the book's product: the number is
-- divisible by seven and different from seven, hence not prime.
private lemma not_prime_of_pows {P0 P1 P2 : ℕ} (h0 : 3 ∣ P0) (h1 : 2 ∣ P1) (h2 : 6 ∣ P2) (hP0 : P0 ≠ 3) :
    ¬ Nat.Prime (2 ^ P0 + 13 ^ P1 + 17 ^ P2 - 3) := by
  intro hp
  have hA : 2 ^ P0 % 7 = 1 := pow_mod_seven_of_dvd (b := 2) (k := 3) (by norm_num) h0
  have hB : 13 ^ P1 % 7 = 1 := pow_mod_seven_of_dvd (b := 13) (k := 2) (by norm_num) h1
  have hC : 17 ^ P2 % 7 = 1 := pow_mod_seven_of_dvd (b := 17) (k := 6) (by norm_num) h2
  have hA1 : 1 ≤ 2 ^ P0 := Nat.one_le_pow _ _ (by norm_num)
  have hB1 : 1 ≤ 13 ^ P1 := Nat.one_le_pow _ _ (by norm_num)
  have hC1 : 1 ≤ 17 ^ P2 := Nat.one_le_pow _ _ (by norm_num)
  have h7 : 7 ∣ 2 ^ P0 + 13 ^ P1 + 17 ^ P2 - 3 := seven_dvd_sub _ _ _ hA hB hC
  rcases hp.eq_one_or_self_of_dvd 7 h7 with h | h
  · omega
  · have hsum : 2 ^ P0 + 13 ^ P1 + 17 ^ P2 = 10 := by omega
    have hB' : 13 ^ P1 = 1 := by
      rcases Nat.eq_zero_or_pos P1 with h1z | h1p
      · subst h1z
        simp
      · have h13 : 13 ^ 1 ≤ 13 ^ P1 := Nat.pow_le_pow_right (by norm_num) h1p
        rw [pow_one] at h13
        omega
    have hC' : 17 ^ P2 = 1 := by
      rcases Nat.eq_zero_or_pos P2 with h2z | h2p
      · subst h2z
        simp
      · have h17 : 17 ^ 1 ≤ 17 ^ P2 := Nat.pow_le_pow_right (by norm_num) h2p
        rw [pow_one] at h17
        omega
    have h8 : 2 ^ P0 = 2 ^ 3 := by
      have h8' : (2 : ℕ) ^ 3 = 8 := by norm_num
      rw [h8']
      omega
    exact hP0 (Nat.pow_right_injective (le_refl 2) h8)

-- The sets of multiples in the statement are infinite families of the prescribed sizes.
private lemma mem_finSubsets_of_dvd {d n : ℕ} {s : Finset ℕ} (hd : ∀ a ∈ s, d ∣ a) (hc : s.card = n) :
    s ∈ finSubsets (Set.range fun k : ℕ => d * k) n := by
  show (s : Set ℕ) ⊆ Set.range (fun k : ℕ => d * k) ∧ s.card = n
  refine ⟨fun a ha => ?_, hc⟩
  obtain ⟨c, hc'⟩ := hd a (Finset.mem_coe.mp ha)
  exact Set.mem_range.mpr ⟨c, hc'.symm⟩

/-- Halbeisen 4.S.product_mod7_example. The product `[H₁]^2 × [H₂]^3 × [H₃]^1` of the sets of multiples of
three, two and six is monochromatic for the colouring `π₁`: all its triples receive one colour. -/
theorem pi1Colouring_isMonochromaticProduct :
    IsMonochromaticProduct pi1Colouring productSizes productSets := by
  unfold IsMonochromaticProduct
  refine ⟨0, fun x hx => ?_⟩
  have h0 : x 0 ∈ finSubsets (Set.range fun k : ℕ => 3 * k) 2 := hx 0
  have h1 : x 1 ∈ finSubsets (Set.range fun k : ℕ => 2 * k) 3 := hx 1
  have h2 : x 2 ∈ finSubsets (Set.range fun k : ℕ => 6 * k) 1 := hx 2
  have hP0 : 3 ∣ ∏ a ∈ x 0, a :=
    dvd_prod_of_mem_finSubsets (fun a ha => dvd_of_mem_range_mul ha) h0 (by norm_num)
  have hP1 : 2 ∣ ∏ a ∈ x 1, a :=
    dvd_prod_of_mem_finSubsets (fun a ha => dvd_of_mem_range_mul ha) h1 (by norm_num)
  have hP2 : 6 ∣ ∏ a ∈ x 2, a :=
    dvd_prod_of_mem_finSubsets (fun a ha => dvd_of_mem_range_mul ha) h2 (by norm_num)
  unfold pi1Colouring
  rw [ite_eq_right (not_prime_of_pows hP0 hP1 hP2 (prod_ne_three_of_pair h0))]

/-- Halbeisen 4.S.product_mod7_example. The product `[H₁]^2 × [H₂]^3 × [H₃]^1` of the sets of multiples of three,
two and six is an infinite set: it has infinitely many triples of finite sets of the prescribed sizes. -/
theorem productSets_product_infinite :
    {x : Fin 3 → Finset ℕ | ∀ i, x i ∈ finSubsets (productSets i) (productSizes i)}.Infinite := by
  refine Set.infinite_of_injective_forall_mem
    (f := fun n : ℕ => (![{0, 3}, {0, 2, 4}, {6 * n}] : Fin 3 → Finset ℕ)) ?_ ?_
  · intro m n h
    have h2 : ({6 * m} : Finset ℕ) = {6 * n} := congrFun h 2
    have h6 : 6 * m = 6 * n := Finset.singleton_inj.mp h2
    omega
  · intro n
    have mem0 : ({0, 3} : Finset ℕ) ∈ finSubsets (Set.range fun k : ℕ => 3 * k) 2 :=
      mem_finSubsets_of_dvd (by decide) (by decide)
    have mem1 : ({0, 2, 4} : Finset ℕ) ∈ finSubsets (Set.range fun k : ℕ => 2 * k) 3 :=
      mem_finSubsets_of_dvd (by decide) (by decide)
    have mem2 : ({6 * n} : Finset ℕ) ∈ finSubsets (Set.range fun k : ℕ => 6 * k) 1 :=
      mem_finSubsets_of_dvd (by simp) (by simp)
    rw [Set.mem_ofPred_eq]
    intro i
    fin_cases i
    · exact mem0
    · exact mem1
    · exact mem2

end Halbeisen
