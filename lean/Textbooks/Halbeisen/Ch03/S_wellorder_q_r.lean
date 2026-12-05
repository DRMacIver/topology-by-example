/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.wellorder_q_r: the rationals and the reals are not easily well-ordered

The item is an illustration before the Well-Ordering Principle. The rationals and the reals are both
linearly ordered by their usual order, but that order is dense, so it is far from a well-ordering. The
rationals are countable, and a bijection with the natural numbers yields a well-ordering of the rationals.
The formal content is: the usual order on `ℚ` and on `ℝ` is a linear ordering of the whole set and is
dense; a bijection `ℚ → ℕ` exists and induces a well-ordering of `ℚ`; and neither the usual order on `ℚ`
nor the usual order on `ℝ` is a well-ordering. The orders are the glossary relations `IsLinearOrderingOn`
and `IsWellOrderingOn` on the whole set, with the relation given as the set of pairs `(q, p)` with
`q < p`, or with `f q < f p` in the bijection case. The item's remark that the book's other attempts to
well-order the reals fail is a heuristic about explicit constructions and is not formalized. The rationals
being countable is stated here directly, although the book proves it later as Fact 5.0; the statement is
the one the item makes, namely the existence of a bijection between `ℚ` and `ℕ`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Pulling a strict linear order back along an injective map gives a linear ordering of the whole
type. -/
private theorem isLinearOrderingOn_univ_comap {α β : Type} [LinearOrder β] (f : α → β)
    (hf : Function.Injective f) :
    IsLinearOrderingOn (Set.univ : Set α) {p : α × α | f p.1 < f p.2} := by
  refine ⟨fun x _ y _ => ?_, fun x _ => ?_, fun x _ y _ h1 h2 => ?_, fun x _ y _ z _ h1 h2 => ?_⟩
  · rcases lt_trichotomy (f x) (f y) with h | h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl (hf h))
    · exact Or.inr (Or.inr h)
  · exact lt_irrefl _
  · exact lt_asymm h1 h2
  · exact lt_trans h1 h2

/-- An injection of a type into `ℕ` pulls the order of `ℕ` back to a well-ordering of the whole type. -/
private theorem isWellOrderingOn_univ_comap_nat {α : Type} (f : α → ℕ) (hf : Function.Injective f) :
    IsWellOrderingOn (Set.univ : Set α) {p : α × α | f p.1 < f p.2} := by
  refine ⟨isLinearOrderingOn_univ_comap f hf, fun S _ hS => ?_⟩
  obtain ⟨x, hx⟩ := hS
  obtain ⟨_, ⟨y, hy, rfl⟩, hmin⟩ :=
    WellFounded.has_min wellFounded_lt (f '' S) ⟨f x, x, hx, rfl⟩
  refine ⟨y, hy, fun z hz hne => ?_⟩
  have h1 : f y ≤ f z := not_lt.1 (fun h => hmin (f z) ⟨z, hz, rfl⟩ h)
  exact lt_of_le_of_ne h1 (fun h => hne (hf h).symm)

/-- Halbeisen 3.S.wellorder_q_r. The usual order of the rationals is a linear ordering of `ℚ`. -/
theorem rat_lt_isLinearOrderingOn :
    IsLinearOrderingOn (Set.univ : Set ℚ) {p : ℚ × ℚ | p.1 < p.2} :=
  isLinearOrderingOn_univ_comap id Function.injective_id

/-- Halbeisen 3.S.wellorder_q_r. The usual order of the reals is a linear ordering of `ℝ`. -/
theorem real_lt_isLinearOrderingOn :
    IsLinearOrderingOn (Set.univ : Set ℝ) {p : ℝ × ℝ | p.1 < p.2} :=
  isLinearOrderingOn_univ_comap id Function.injective_id

/-- Halbeisen 3.S.wellorder_q_r. Between any two rationals with the first smaller than the second there
is a rational strictly between them. -/
theorem rat_lt_dense : ∀ x y : ℚ, x < y → ∃ z : ℚ, x < z ∧ z < y :=
  fun _ _ h => exists_between h

/-- Halbeisen 3.S.wellorder_q_r. Between any two reals with the first smaller than the second there is a
real strictly between them. -/
theorem real_lt_dense : ∀ x y : ℝ, x < y → ∃ z : ℝ, x < z ∧ z < y :=
  fun _ _ h => exists_between h

/-- Halbeisen 3.S.wellorder_q_r. The rationals are countable: there is a bijection between `ℚ` and `ℕ`,
the natural numbers standing for `ω`. -/
theorem rat_exists_bijection_nat : ∃ f : ℚ → ℕ, Function.Bijective f :=
  ⟨Denumerable.eqv ℚ, (Denumerable.eqv ℚ).bijective⟩

/-- Halbeisen 3.S.wellorder_q_r. Given any bijection `f` from `ℚ` to `ℕ`, the relation `q ≺ p` given by
`f q < f p` is a well-ordering of `ℚ`. -/
theorem rat_wellOrdering_of_bijection (f : ℚ → ℕ) (hf : Function.Bijective f) :
    IsWellOrderingOn (Set.univ : Set ℚ) {p : ℚ × ℚ | f p.1 < f p.2} :=
  isWellOrderingOn_univ_comap_nat f hf.1

/-- Halbeisen 3.S.wellorder_q_r. The usual order of the rationals is not a well-ordering of `ℚ`. -/
theorem rat_lt_not_wellOrdering :
    ¬ IsWellOrderingOn (Set.univ : Set ℚ) {p : ℚ × ℚ | p.1 < p.2} := by
  rintro ⟨-, hmin⟩
  obtain ⟨x₀, -, h⟩ := hmin Set.univ (Set.subset_univ _) ⟨0, Set.mem_univ _⟩
  have hlt : x₀ - 1 < x₀ := by linarith
  have := h (x₀ - 1) (Set.mem_univ _) hlt.ne
  have hc : x₀ < x₀ - 1 := this
  linarith

/-- Halbeisen 3.S.wellorder_q_r. The usual order of the reals is not a well-ordering of `ℝ`. -/
theorem real_lt_not_wellOrdering :
    ¬ IsWellOrderingOn (Set.univ : Set ℝ) {p : ℝ × ℝ | p.1 < p.2} := by
  rintro ⟨-, hmin⟩
  obtain ⟨x₀, -, h⟩ := hmin Set.univ (Set.subset_univ _) ⟨0, Set.mem_univ _⟩
  have hlt : x₀ - 1 < x₀ := by linarith
  have := h (x₀ - 1) (Set.mem_univ _) hlt.ne
  have hc : x₀ < x₀ - 1 := this
  linarith

end Halbeisen
