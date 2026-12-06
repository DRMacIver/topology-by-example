/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch27

/-!
# Halbeisen 27.4: fronts inside countably many open dense sets

Given countably many open dense sets `D n` of Laver conditions and a condition `p₀`, there is a condition `q`
with `p₀ ≤⁰ q` (the order `zeroLE`, which keeps the stem) such that for every `n` the nodes `t` of `q` whose
condition `q_t` (the glossary's `LaverCondition.ptCond`) lies in `D n` contain a front of `q` (`IsFront`).
The Lean statement uses the glossary's `LaverCondition`, its order, `IsOpenDense` and `IsFront`; the
book's sets `D n ⊆ L` are indexed by `ℕ`, and the claim is stated with the book's quantifiers. The
proof, which the book carries out by induction on `ω` using its Fact 27.3, is not formalized here.

This item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 27.4. If `D n` is an open dense set of Laver conditions for each `n`, and `p₀` is a Laver
condition, then there is `q` with `p₀ ≤⁰ q` such that for every `n` some front of `q` consists of nodes
`t` of `q` with `q_t ∈ D n`. -/
theorem exists_zeroLE_front_in_open_dense_sets (D : ℕ → Set LaverCondition)
    (hD : ∀ n, IsOpenDense (D n)) (p₀ : LaverCondition) :
    ∃ q : LaverCondition, zeroLE p₀ q ∧
      ∀ n, ∃ F : Set (List ℕ), IsFront q F ∧
        F ⊆ {t : List ℕ | t ∈ q ∧ q.ptCond t ∈ D n} := by
  sorry

end Halbeisen
