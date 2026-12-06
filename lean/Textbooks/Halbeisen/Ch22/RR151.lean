/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen, Related Result 151: a combinatorial characterisation of cov(M)

This file records the claim of the Related Result that the covering number `cov(M)` of the meagre ideal is
the least cardinality of a family `F` of functions `ℕ → ℕ` with the following property: every function `g`
is avoided by some member `f` of `F`, in the sense that `f n ≠ g n` for all but finitely many `n`. The
covering number is the glossary's `covMeagre`, and the family is taken over the whole of `ℕ → ℕ`. The claim is
stated, not proved: the book attributes it to the literature. The Related Result's cross-reference to a
further characterisation of `cov(M)` is a pointer and is not stated here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen, Related Result 151. The covering number `cov(M)` is the least cardinality of a family
`F ⊆ ℕ → ℕ` such that every `g : ℕ → ℕ` is eventually avoided by some `f ∈ F`, meaning that `f n ≠ g n`
holds for all but finitely many `n`. The least cardinality is taken as an infimum over the cardinalities of
such families; such families exist (for instance the whole space `ℕ → ℕ`), so the infimum is not a junk
value. -/
def RelatedResult.covMeagre_eq_least_eventually_avoiding_family : Prop :=
  covMeagre = sInf {κ : Cardinal.{0} | ∃ F : Set (ℕ → ℕ),
    (∀ g : ℕ → ℕ, ∃ f ∈ F, ∀ᶠ n in Filter.cofinite, f n ≠ g n) ∧ Cardinal.mk F = κ}

end Halbeisen
