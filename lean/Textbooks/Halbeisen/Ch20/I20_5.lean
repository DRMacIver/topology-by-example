/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20

/-!
# Halbeisen 20.5: a coherent sequence of injections of the countable ordinals

The statement asserts the existence of a sequence `⟨e_α : α < ω₁⟩` of functions, with `e α` a function from
`α` into `ω = ℕ` (the value of `e α ξ` matters only for `ξ < α < ω₁`), with three properties: each `e α`
is injective on `α`; for `α < β < ω₁` the functions `e α` and `e β` disagree at only finitely many points
of `α`; and the set of naturals missed by `e α` on `α` is infinite. This is the glossary's predicate
`IsLemma205Sequence`, the notion used by the later items on the tree `T_ω₁`.

The book's statement omits the infinite ordinals from the third clause: it is printed for `α ∈ ω`, where
it holds for every function because the image of a finite set is finite. The proof uses the clause at
infinite countable ordinals (at successors `γ + 1` and at the cofinal ordinals `γ_k` of a limit), and the
later construction of `T_ω₁` needs it there, so we assume the clause for every `α ∈ ω₁` (an erratum).
The repaired statement implies the literal one.

The sequence is a total function `Ordinal.{0} → Ordinal.{0} → ℕ`, as in the glossary's convention for
Chapter 20. The proof is not formalized in this file.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 20.5. There is a sequence `e` of functions on the ordinals below `ω₁` such that: each
`e α` is injective on `α`; for `α < β < ω₁`, the functions `e α` and `e β` agree on all but finitely
many points of `α`; and for each `α < ω₁`, infinitely many naturals are outside the image of `α`
under `e α`. The third clause is printed for `α ∈ ω` in the book (an erratum; see the module
docstring). -/
theorem exists_sequence_lemma_20_5 :
    ∃ e : Ordinal.{0} → Ordinal.{0} → ℕ,
      (∀ α < omegaOne, Set.InjOn (e α) (Set.Iio α)) ∧
      (∀ α β : Ordinal.{0}, α < β → β < omegaOne → {ξ | ξ < α ∧ e α ξ ≠ e β ξ}.Finite) ∧
      ∀ α < omegaOne, ((Set.univ : Set ℕ) \ e α '' Set.Iio α).Infinite := by
  sorry

/-- Halbeisen 20.5, in the glossary's terms: some sequence satisfies `IsLemma205Sequence`. -/
theorem exists_isLemma205Sequence : ∃ e : Ordinal.{0} → Ordinal.{0} → ℕ, IsLemma205Sequence e :=
  exists_sequence_lemma_20_5

end Halbeisen
