/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentNormality.Principles

/-!
# A set of countable ordinals which no function predicts

A relation `Q e m a i`, for countable ordinals `e`, `a`, `i` and natural numbers `m`, turns each
function `r` from `ω₁` to `ω₁` into a sequence of yes or no answers at each `e`: the `m`-th answer
is yes if `Q e m a (r a)` holds for some `a < e`. The function `r` predicts a set `A` at `e` if
almost all answers are yes when `e` belongs to `A`, and almost all answers are no when `e` does not
belong to `A`. The principle says that for each relation and each stationary set `E` there is a set
`A` such that no function predicts `A` at almost all members of `E`, that is, at all members of `E`
in some club.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CoherentNormality

open OrdinalCombinatorics

/-- **The unpredictability principle.** Let `Q` be a relation, and let `E` be a stationary set: for
each function `h` it has a member `e > 0` closed under `h`. Then there is a set `A` with the
following property. For all functions `r` and `h` some `e > 0` in `E` is closed under `h` and either
`e` belongs to `A` and there are infinitely many `m` for which no `a < e` satisfies `Q e m a (r a)`,
or `e` does not belong to `A` and there are infinitely many `m` for which some `a < e` satisfies
`Q e m a (r a)`. -/
@[expose] def UnpredictabilityPrinciple : Prop :=
  ∀ (E : Set OmegaOne) (Q : OmegaOne → ℕ → OmegaOne → OmegaOne → Prop),
    (∀ h : OmegaOne → OmegaOne, ∃ e ∈ E, (∃ b, b < e) ∧ ∀ b < e, h b < e) →
    ∃ A : Set OmegaOne, ∀ r h : OmegaOne → OmegaOne, ∃ e ∈ E, (∃ b, b < e) ∧ (∀ b < e, h b < e) ∧
      ((e ∈ A ∧ ∀ n : ℕ, ∃ m, n < m ∧ ¬ ∃ a < e, Q e m a (r a)) ∨
        (e ∉ A ∧ ∀ n : ℕ, ∃ m, n < m ∧ ∃ a < e, Q e m a (r a)))

end TopologyByExample.CoherentNormality
