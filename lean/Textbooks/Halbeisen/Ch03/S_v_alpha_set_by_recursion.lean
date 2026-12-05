/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.v_alpha_set_by_recursion: the stages of the cumulative hierarchy by recursion

The item applies the transfinite recursion theorem to the class function `F` of the cumulative hierarchy,
which is the glossary's `cumulativeStep`. It makes three claims. First, there is a class function `G` on
the ordinals that satisfies the recursion `G α = F (G|α)` at every ordinal `α`, and it is unique on the
ordinals. Second, every class function with this recursion sends each ordinal `α` to the stage `V_α`,
which is the glossary's `vLevel α`. Third, each stage `V_α` is a set. The first claim is the transfinite
recursion theorem (item 3.7) for `cumulativeStep`, and it is stated here without its proof. The restriction
`G|α` is the glossary's `ZFSet.graph α G`. The stage `V_α` is indexed by an ordinal, so each claim about it
carries the hypothesis that `α` is an ordinal. The class of ordinals is quantified through the predicate
`IsOrdinal`. Each claim is a claim about pure sets, so it is stated on `ZFSet.{u}`. The third claim is a
set-level statement: the class of members of `V_α` is a set. The book derives it from the Axiom Schema of
Replacement, but in the glossary's `ZFSet` it holds by construction, so no separate hypothesis is needed.

The identification of the recursion's solution with the stages is stated for every class function
satisfying the recursion on the ordinals. By the uniqueness claim this covers the book's `G`.

Nothing in this item is left unformalized: the item has no deferred part.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.v_alpha_set_by_recursion. There is a class function `G` on the ordinals satisfying
the recursion `G α = F (G|α)` with `F` the cumulative hierarchy step, and any class function with the same
recursion agrees with `G` on the ordinals. -/
theorem cumulative_recursion_exists_unique :
    ∃ G : ZFSet.{u} → ZFSet.{u},
      (∀ α : ZFSet.{u}, α.IsOrdinal → G α = cumulativeStep (ZFSet.graph α G)) ∧
        ∀ G' : ZFSet.{u} → ZFSet.{u},
          (∀ α : ZFSet.{u}, α.IsOrdinal → G' α = cumulativeStep (ZFSet.graph α G')) →
            ∀ α : ZFSet.{u}, α.IsOrdinal → G' α = G α := by
  sorry

/-- Halbeisen 3.S.v_alpha_set_by_recursion. Every class function `G` satisfying the recursion
`G α = F (G|α)` at the ordinals sends each ordinal `α` to the stage `V_α`. -/
theorem recursion_value_eq_vLevel (G : ZFSet.{u} → ZFSet.{u})
    (hG : ∀ α : ZFSet.{u}, α.IsOrdinal → G α = cumulativeStep (ZFSet.graph α G))
    (α : ZFSet.{u}) (hα : α.IsOrdinal) : G α = vLevel α := by
  sorry

/-- Halbeisen 3.S.v_alpha_set_by_recursion. For each ordinal `α`, the stage `V_α` is a set: the class of
its members is the coercion of a set. -/
theorem vLevel_isSetClass (α : ZFSet.{u}) (hα : α.IsOrdinal) :
    IsSetClass.{u} {x : ZFSet.{u} | x ∈ vLevel α} := by
  sorry

end Halbeisen
