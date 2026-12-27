/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Elementary

/-!
# Cauchy products for graded calculations

For the Cartan identity on sequences we need the sum over
four natural numbers with fixed total to be invariant under
interchanging the middle two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

namespace Cauchy

/-- Two pairs with specified partial sums. -/
abbrev Term := Σ _ : ℕ × ℕ, (ℕ × ℕ) × (ℕ × ℕ)

/-- Two successive decompositions of a natural number. -/
def terms (n : ℕ) : Finset Term :=
  (antidiagonal n).sigma fun z ↦ antidiagonal z.1 ×ˢ antidiagonal z.2

/-- Interchange the two decompositions. -/
def flip (t : Term) : Term :=
  ⟨(t.2.1.1 + t.2.2.1, t.2.1.2 + t.2.2.2),
    ((t.2.1.1, t.2.2.1), (t.2.1.2, t.2.2.2))⟩

theorem flip_mem {n : ℕ} {t : Term} (ht : t ∈ terms n) : flip t ∈ terms n := by
  simp only [terms, mem_sigma, mem_product, mem_antidiagonal, flip] at *
  exact ⟨by omega, trivial, trivial⟩

theorem flip_flip {n : ℕ} {t : Term} (ht : t ∈ terms n) : flip (flip t) = t := by
  obtain ⟨⟨a, b⟩, ⟨i, j⟩, ⟨k, l⟩⟩ := t
  simp only [terms, mem_sigma, mem_product, mem_antidiagonal] at ht
  obtain ⟨_, rfl, rfl⟩ := ht
  rfl

theorem sum_terms {M : Type*} [AddCommMonoid M] (n : ℕ) (f : ℕ × ℕ → ℕ × ℕ → M) :
    ∑ t ∈ terms n, f t.2.1 t.2.2 =
      ∑ z ∈ antidiagonal n, ∑ a ∈ antidiagonal z.1, ∑ b ∈ antidiagonal z.2, f a b := by
  simp only [terms, sum_sigma, sum_product]

theorem interchange {M : Type*} [AddCommMonoid M] (n : ℕ) (f : ℕ × ℕ → ℕ × ℕ → M) :
    ∑ z ∈ antidiagonal n, ∑ a ∈ antidiagonal z.1, ∑ b ∈ antidiagonal z.2, f a b =
      ∑ z ∈ antidiagonal n, ∑ a ∈ antidiagonal z.1, ∑ b ∈ antidiagonal z.2,
        f (a.1, b.1) (a.2, b.2) := by
  rw [← sum_terms n f, ← sum_terms n (fun a b ↦ f (a.1, b.1) (a.2, b.2))]
  refine sum_bij (fun t _ ↦ flip t) (fun _ ↦ flip_mem) ?_ ?_ (fun _ _ ↦ rfl)
  · intro t ht u hu e
    exact (flip_flip ht).symm.trans ((congrArg flip e).trans (flip_flip hu))
  · exact fun t ht ↦ ⟨flip t, flip_mem ht, flip_flip ht⟩

variable {X : SSet.{0}}

/-- Convolution in total degree. -/
def prod (v w : ℕ → H X) (n : ℕ) : H X := ∑ z ∈ antidiagonal n, v z.1 * w z.2

/-- One homogeneous summand. -/
def term (p : ℕ) (x : H X) (n : ℕ) : H X := if p = n then x else 0

theorem prod_term (p q : ℕ) (x y : H X) :
    prod (term p x) (term q y) = term (p + q) (x * y) := by
  funext n
  rw [prod, term]
  split
  · next h =>
    rw [sum_eq_single_of_mem (p, q) (mem_antidiagonal.mpr h)]
    · simp [term]
    · intro z _ he
      by_cases hp : p = z.1
      · have hq : q ≠ z.2 := fun hq ↦ he (Prod.ext hp.symm hq.symm)
        simp [term, hq]
      · simp [term, hp]
  · next h =>
    apply sum_eq_zero
    intro z hz
    rw [mem_antidiagonal] at hz
    by_cases hp : p = z.1
    · have hq : q ≠ z.2 := by omega
      simp [term, hq]
    · simp [term, hp]

end Cauchy

end TopologyByExample.CellLike
