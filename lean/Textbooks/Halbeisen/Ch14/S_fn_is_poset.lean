/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.S.fn_is_poset: the finite partial functions form a partial order

This file states the exercise that the poset of finite partial functions `Fn(I, J)`, ordered by
inclusion, is a partially ordered set. The Lean order is the glossary's `FnPoset` order, which the
book identifies with inclusion of graphs. The glossary's `Preorder` instance supplies reflexivity and
transitivity, so the claim is stated as the conjunction of those two facts with antisymmetry, and the
antisymmetry clause carries the content. The book leaves the verification to the reader; the proof given here checks
reflexivity and transitivity from the preorder and proves antisymmetry directly, coordinate by
coordinate. No deferred part of the item is omitted, and no hypothesis is added: the
statement holds for arbitrary sets `I` and `J`, including empty ones.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u v

/-- Halbeisen 14.S.fn_is_poset. The finite partial functions from `I` to `J`, ordered by the book's
order `Fn(I, J)`, form a partially ordered set: the order is reflexive, transitive and antisymmetric. -/
theorem fnPoset_partialOrder (I : Type u) (J : Type v) :
    (∀ p : FnPoset I J, p ≤ p) ∧
      (∀ p q r : FnPoset I J, p ≤ q → q ≤ r → p ≤ r) ∧
      (∀ p q : FnPoset I J, p ≤ q → q ≤ p → p = q) := by
  refine ⟨fun p => le_refl p, fun p q r hpq hqr => le_trans hpq hqr, fun p q hpq hqp => ?_⟩
  apply Subtype.ext
  funext i
  by_cases hq : q.1 i = none
  · by_cases hi : p.1 i = none
    · rw [hi, hq]
    · exact (hpq i hi).symm
  · exact hqp i hq

end Halbeisen
