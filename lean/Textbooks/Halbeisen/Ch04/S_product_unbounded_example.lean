/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.product_unbounded_example: a 2-colouring of pairs of singletons with no infinite monochromatic product

The item defines a 2-colouring of `[ω]^1 × [ω]^1`, which gives colour `1` to a pair of singletons `({x}, {y})`
exactly when `x < y`. It states two facts about it: for any two infinite sets `H₁, H₂ ⊆ ω` the product
`[H₁]^1 × [H₂]^1` is not monochromatic, and there are arbitrarily large finite sets `M₁, M₂ ⊆ ω` for which the
product `[M₁]^1 × [M₂]^1` is monochromatic. The colouring is formalized as `productOrderColouring`, a total
function on pairs of finite sets of naturals (`(Fin 2 → Finset ℕ) → Fin 2`), and monochromatic products are the
glossary notion `IsMonochromaticProduct`. The colouring is a `LOCAL DEF`: it is used only by this item.
Its values on pairs of singletons are the book's colouring; on other pairs it extends the rule in the obvious
way (colour `1` when the whole first set lies below the second), and no statement uses those values.

Both claims are proved. The item's remark that the two facts are easy to
see is motivation and is not formalized. No claim of the item is deferred, and no degenerate-case hypothesis is
added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 4.S.product_unbounded_example. The 2-colouring `π₂` of `[ω]^1 × [ω]^1`: a pair `(s₀, s₁)` of
finite sets gets colour `1` when every element of `s₀` is smaller than every element of `s₁`, and colour `0`
otherwise. On singletons `({x}, {y})` this is the book's rule, colour `1` exactly when `x < y`. -/
def productOrderColouring (x : Fin 2 → Finset ℕ) : Fin 2 :=
  if ∀ a ∈ x 0, ∀ b ∈ x 1, a < b then 1 else 0

/-- A singleton `{a}` is a `1`-element subset of any set containing `a`. -/
private lemma singleton_mem_finSubsets {S : Set ℕ} {a : ℕ} (h : a ∈ S) : ({a} : Finset ℕ) ∈ finSubsets S 1 := by
  simp [finSubsets, h]

/-- The colour of a pair of singletons `({a}, {b})` with `a < b` is `1`. -/
private lemma productOrderColouring_singletons_of_lt {a b : ℕ} (h : a < b) :
    productOrderColouring ![{a}, {b}] = 1 := by
  have hall : ∀ a' ∈ (![{a}, {b}] : Fin 2 → Finset ℕ) 0, ∀ b' ∈ (![{a}, {b}] : Fin 2 → Finset ℕ) 1,
      a' < b' := by
    intro a' ha' b' hb'
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Finset.mem_singleton] at ha' hb'
    subst ha' hb'
    exact h
  unfold productOrderColouring
  split_ifs with hc
  · rfl
  · exact absurd hall hc

/-- The colour of a pair of singletons `({a}, {b})` with `b ≤ a` is `0`. -/
private lemma productOrderColouring_singletons_of_le {a b : ℕ} (h : b ≤ a) :
    productOrderColouring ![{a}, {b}] = 0 := by
  unfold productOrderColouring
  split_ifs with hall
  · exact absurd (hall a (by simp) b (by simp)) (not_lt.2 h)
  · rfl

/-- Halbeisen 4.S.product_unbounded_example. For any two infinite sets `H₁, H₂ ⊆ ω`, the product
`[H₁]^1 × [H₂]^1` is not monochromatic for the colouring `π₂`. -/
theorem not_isMonochromaticProduct_of_infinite (H₁ H₂ : Set ℕ) (h₁ : H₁.Infinite) (h₂ : H₂.Infinite) :
    ¬ IsMonochromaticProduct productOrderColouring ![1, 1] ![H₁, H₂] := by
  unfold IsMonochromaticProduct
  rintro ⟨c, hc⟩
  have key : ∀ a ∈ H₁, ∀ b ∈ H₂, productOrderColouring ![{a}, {b}] = c := by
    intro a ha b hb
    apply hc
    rw [Fin.forall_fin_two]
    exact ⟨singleton_mem_finSubsets ha, singleton_mem_finSubsets hb⟩
  obtain ⟨a₀, ha₀⟩ := h₁.nonempty
  obtain ⟨b₀, hb₀⟩ := h₂.nonempty
  obtain ⟨b₁, hb₁, hlt₁⟩ := h₂.exists_gt a₀
  obtain ⟨a₁, ha₁, hlt₂⟩ := h₁.exists_gt b₀
  have e₁ := key a₀ ha₀ b₁ hb₁
  have e₀ := key a₁ ha₁ b₀ hb₀
  rw [productOrderColouring_singletons_of_lt hlt₁] at e₁
  rw [productOrderColouring_singletons_of_le hlt₂.le] at e₀
  exact absurd (e₁.trans e₀.symm) (by decide)

/-- Halbeisen 4.S.product_unbounded_example. For every `n ∈ ω` there are finite sets `M₁, M₂ ⊆ ω`, each with at
least `n` elements, such that the product `[M₁]^1 × [M₂]^1` is monochromatic for the colouring `π₂`. -/
theorem exists_finite_isMonochromaticProduct (n : ℕ) :
    ∃ M₁ M₂ : Set ℕ, M₁.Finite ∧ M₂.Finite ∧ n ≤ M₁.ncard ∧ n ≤ M₂.ncard ∧
      IsMonochromaticProduct productOrderColouring ![1, 1] ![M₁, M₂] := by
  refine ⟨(Finset.range n : Set ℕ), (Finset.Ico n (2 * n) : Set ℕ), (Finset.range n).finite_toSet,
    (Finset.Ico n (2 * n)).finite_toSet, ?_, ?_, ?_⟩
  · rw [Set.ncard_coe_finset, Finset.card_range]
  · rw [Set.ncard_coe_finset, Nat.card_Ico]
    omega
  · unfold IsMonochromaticProduct
    refine ⟨1, fun x hx => ?_⟩
    have h0 := Finset.mem_powersetCard.1
      ((mem_finSubsets_coe (Finset.range n) 1 (x 0)).1 (hx 0))
    have h1 := Finset.mem_powersetCard.1
      ((mem_finSubsets_coe (Finset.Ico n (2 * n)) 1 (x 1)).1 (hx 1))
    have hall : ∀ a ∈ x 0, ∀ b ∈ x 1, a < b := by
      intro a ha b hb
      have ha' := Finset.mem_range.1 (h0.1 ha)
      have hb' := Finset.mem_Ico.1 (h1.1 hb)
      omega
    unfold productOrderColouring
    split_ifs with hc
    · rfl
    · exact absurd hall hc

end Halbeisen
