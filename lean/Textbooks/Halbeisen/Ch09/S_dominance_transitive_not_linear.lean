/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.dominance_transitive_not_linear: eventual domination is transitive but not linear

This item remarks that eventual domination on functions from `ω` to `ω` is transitive but is not a linear
ordering, and leaves the witnesses to the reader. The Lean states the transitivity as a theorem about
`EventuallyLT`, and states the failure of linearity twice: once as the existence of two distinct functions that are
comparable in neither direction (the content the exercise asks for), and once as the negation of
`IsLinearOrderingOn` on the whole of `ℕ → ℕ`. The glossary's `IsLinearOrderingOn` includes transitivity, so the
second statement fails because of the trichotomy clause, not transitivity. The witnesses are the functions that
are the identity on the even numbers and vanish on the odd ones, and the reverse; the first is never eventually
below the second, nor the second below the first, because each has infinitely many values exceeding the other.
Nothing in this item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 9.S.dominance_transitive_not_linear. Eventual domination of functions from `ω` to `ω` is
transitive: if `f` is eventually below `g` and `g` is eventually below `h`, then `f` is eventually below `h`. -/
theorem eventuallyLT_trans (f g h : ℕ → ℕ) (hfg : EventuallyLT f g) (hgh : EventuallyLT g h) :
    EventuallyLT f h := by
  obtain ⟨n₀, hn₀⟩ := hfg
  obtain ⟨n₁, hn₁⟩ := hgh
  refine ⟨max n₀ n₁, fun k hk => ?_⟩
  exact lt_trans (hn₀ k (le_of_max_le_left hk)) (hn₁ k (le_of_max_le_right hk))

/-- The pair witnessing incomparability: `f` is the identity on the even numbers and `0` on the odd ones,
and `g` is the reverse. -/
private def incompF : ℕ → ℕ := fun k => if Even k then k else 0

/-- The second member of the incomparable pair. -/
private def incompG : ℕ → ℕ := fun k => if Even k then 0 else k

/-- Halbeisen 9.S.dominance_transitive_not_linear. Eventual domination on functions from `ω` to `ω` is not
total: there are two distinct functions such that neither is eventually below the other. -/
theorem exists_not_eventuallyLT_incomparable :
    ∃ f g : ℕ → ℕ, f ≠ g ∧ ¬ EventuallyLT f g ∧ ¬ EventuallyLT g f := by
  refine ⟨incompF, incompG, ?_, ?_, ?_⟩
  · intro h
    have h1 := congrFun h 1
    simp [incompF, incompG] at h1
  · rintro ⟨n₀, hn₀⟩
    have hk : Even (2 * n₀) := ⟨n₀, by ring⟩
    have := hn₀ (2 * n₀) (by omega)
    simp [incompF, incompG, hk] at this
  · rintro ⟨n₀, hn₀⟩
    have hk : ¬ Even (2 * n₀ + 1) := by
      rw [Nat.not_even_iff_odd]
      exact ⟨n₀, rfl⟩
    have := hn₀ (2 * n₀ + 1) (by omega)
    simp [incompF, incompG, hk] at this

/-- Halbeisen 9.S.dominance_transitive_not_linear. Eventual domination on functions from `ω` to `ω` is not a
linear ordering of that set, in the sense of `IsLinearOrderingOn`. -/
theorem not_isLinearOrderingOn_eventuallyLT :
    ¬ IsLinearOrderingOn (Set.univ : Set (ℕ → ℕ)) {p : (ℕ → ℕ) × (ℕ → ℕ) | EventuallyLT p.1 p.2} := by
  intro h
  obtain ⟨htri, -, -, -⟩ := h
  obtain ⟨f, g, hne, hfg, hgf⟩ := exists_not_eventuallyLT_incomparable
  rcases htri f (Set.mem_univ f) g (Set.mem_univ g) with h1 | h1 | h1
  · exact hfg h1
  · exact hne h1
  · exact hgf h1

end Halbeisen
