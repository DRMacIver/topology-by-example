/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

open scoped Ordinal

/-!
# Halbeisen 15.23: countable powers of cardinals of uncountable cofinality

The item has two parts, both about countable powers of cardinals. Part (a) says that a cardinal `κ`
of cofinality above ω, such that every cardinal below `κ` has countable power at most `κ`, satisfies
`κ^ω = κ`. Part (b) says that if `ω_{α+1} = 2^{ω_α}` for some ordinal `α`, then `ω_{α+1}^ω = ω_{α+1}`.
Cardinals are the `Cardinal.{0}` values of the glossary, `cf(κ)` is `Ordinal.cof κ.ord`, and `ω_α` is
`Cardinal.aleph α`, as in the glossary's standing notation.

The book writes `cf(κ) > ω` for a cardinal `κ`, where `cf` is defined only for infinite cardinals. The
statement therefore assumes `ℵ₀ ≤ κ`. This hypothesis follows from the cofinality condition, since the
cofinality of a finite ordinal is below `ℵ₀`, so it adds nothing. In part (b) the book's phrase "for some
ordinal `α`" is read as a universal statement: for every ordinal `α` with `ω_{α+1} = 2^{ω_α}`, the power
`ω_{α+1}^ω` equals `ω_{α+1}`. The existential reading "some `α` satisfies both the equation and the
conclusion" is weaker and is not the book's claim, since the book's proof uses only the equation.

Both parts are proved here along the book's argument. Part (a) writes the countable powers of `κ` as a
union over the initial segments of `κ`, each of which has cardinality below `κ`, and bounds the union by
`κ · κ = κ`. Part (b) uses the power rule `(2^λ)^ω = 2^(λ · ω)` and the absorption `λ · ω = λ`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

/-- Auxiliary form of 15.23(a) for a linear order of well-founded type: the countable power of the
cardinality of `α` equals that cardinality. Every countable sequence in `α` is bounded, because the
cofinality of `α` exceeds `ω`, so `α^ω` is covered by the sets of sequences below a fixed element of `α`. -/
private theorem pow_aleph0_eq_self_of_cof_gt {α : Type} [LinearOrder α] [WellFoundedLT α]
    (hα : Cardinal.ord (Cardinal.mk α) = typeLT α) (hcf : Cardinal.aleph0 < Order.cof α)
    (hpow : ∀ lam : Cardinal.{0}, lam < Cardinal.mk α → lam ^ Cardinal.aleph0 ≤ Cardinal.mk α) :
    Cardinal.mk α ^ Cardinal.aleph0 = Cardinal.mk α := by
  have hcof : Order.cof α ≤ Cardinal.mk α := Order.cof_le_cardinalMk α
  have hℵ : Cardinal.aleph0 ≤ Cardinal.mk α := hcf.le.trans hcof
  -- every sequence in `α` is bounded, since a cofinal range would have cardinality at most ω
  have hbdd : ∀ f : ℕ → α, ∃ a : α, ∀ n, f n < a := by
    intro f
    by_contra hne
    have hne' : ∀ a : α, ∃ n, a ≤ f n := fun a => by
      by_contra h
      exact hne ⟨a, fun n => not_le.1 (fun hn => h ⟨n, hn⟩)⟩
    have hcof' : IsCofinal (Set.range f) := fun a => by
      obtain ⟨n, hn⟩ := hne' a
      exact ⟨f n, ⟨n, rfl⟩, hn⟩
    have h1 := Order.cof_le hcof'
    have h2 : Cardinal.mk (Set.range f) ≤ Cardinal.aleph0 :=
      Cardinal.mk_range_le.trans (le_of_eq Cardinal.mk_nat)
    exact absurd (h1.trans h2) (not_le.2 hcf)
  have hcover : (Set.univ : Set (ℕ → α)) = ⋃ a : α, Set.pi Set.univ fun _ : ℕ => Set.Iio a := by
    ext f
    simp only [Set.mem_univ, Set.mem_iUnion, Set.mem_pi, Set.mem_Iio, true_implies, true_iff]
    exact hbdd f
  -- the sequences below a fixed `a` have cardinality at most `α^ω`, which is at most `κ`
  have hfib : ∀ a : α, Cardinal.mk (Set.pi Set.univ fun _ : ℕ => Set.Iio a) ≤ Cardinal.mk α := by
    intro a
    have hlt : Cardinal.mk (Set.Iio a) < Cardinal.mk α := Cardinal.mk_Iio_lt a hα
    have h1 : Cardinal.mk (Set.pi Set.univ fun _ : ℕ => Set.Iio a)
        = Cardinal.mk (Set.Iio a) ^ Cardinal.aleph0 := by
      rw [← Cardinal.mk_nat, Cardinal.power_def]
      exact Cardinal.mk_congr (Equiv.Set.univPi _)
    rw [h1]
    exact hpow _ hlt
  have hbound : Cardinal.mk (Set.univ : Set (ℕ → α)) ≤ Cardinal.mk α := by
    rw [hcover]
    refine (Cardinal.mk_iUnion_le _).trans ?_
    calc Cardinal.mk α * ⨆ a : α, Cardinal.mk (Set.pi Set.univ fun _ : ℕ => Set.Iio a)
        ≤ Cardinal.mk α * Cardinal.mk α := by
          gcongr
          exact ciSup_le' hfib
      _ = Cardinal.mk α := Cardinal.mul_eq_self hℵ
  have hsize : Cardinal.mk (Set.univ : Set (ℕ → α)) = Cardinal.mk α ^ Cardinal.aleph0 := by
    rw [Cardinal.mk_univ, ← Cardinal.mk_nat, Cardinal.power_def]
  apply le_antisymm
  · rw [← hsize]
    exact hbound
  · calc Cardinal.mk α = Cardinal.mk α ^ (1 : Cardinal.{0}) := (pow_one _).symm
      _ ≤ Cardinal.mk α ^ Cardinal.aleph0 :=
        Cardinal.power_le_power_left (Cardinal.aleph0_pos.trans_le hℵ).ne' Cardinal.one_le_aleph0

namespace Halbeisen

/-- Halbeisen 15.23(a). If `κ` is a cardinal of cofinality above `ω` and every cardinal `λ < κ`
satisfies `λ^ω ≤ κ`, then `κ^ω = κ`. -/
theorem cardinal_pow_aleph0_eq_self_of_cof_gt_aleph0 (κ : Cardinal.{0})
    (hκ : Cardinal.aleph0 ≤ κ) (hcf : Cardinal.aleph0 < Ordinal.cof κ.ord)
    (hpow : ∀ lam : Cardinal.{0}, lam < κ → lam ^ Cardinal.aleph0 ≤ κ) :
    κ ^ Cardinal.aleph0 = κ := by
  -- `ℵ₀ ≤ κ` already follows from `hcf`, so the argument below does not use `hκ`.
  have _ := hκ
  obtain ⟨_, _, hα⟩ := Cardinal.exists_ord_eq_type_lt κ.out
  rw [Cardinal.mk_out] at hα
  have hcf' : Cardinal.aleph0 < Order.cof κ.out := by
    rw [hα, Ordinal.cof_type] at hcf
    exact hcf
  have key := pow_aleph0_eq_self_of_cof_gt (α := κ.out) (by rw [Cardinal.mk_out]; exact hα) hcf'
    (by rw [Cardinal.mk_out]; exact hpow)
  rw [Cardinal.mk_out] at key
  exact key

/-- Halbeisen 15.23(b). For every ordinal `α` with `ω_{α+1} = 2^{ω_α}`, the countable power of
`ω_{α+1}` equals `ω_{α+1}`. -/
theorem aleph_succ_pow_aleph0_eq_aleph_succ (α : Ordinal.{0})
    (h : Cardinal.aleph (α + 1) = (2 : Cardinal.{0}) ^ Cardinal.aleph α) :
    Cardinal.aleph (α + 1) ^ Cardinal.aleph0 = Cardinal.aleph (α + 1) := by
  rw [h, ← Cardinal.power_mul, mul_comm, Cardinal.mul_eq_right (Cardinal.aleph0_le_aleph α)
    (Cardinal.aleph0_le_aleph α) Cardinal.aleph0_ne_zero]

end Halbeisen
