/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch13

/-!
# Halbeisen 13.S.gx_is_group_exercise: the extended structure G[X] satisfies the group axioms

This file states the claim, left to the reader in the chapter, that the extended structure `G[X]` on
the set `ℚ⁺[X]` is a model of the axioms of group theory, with the operation `*` of `G[X]` and the
unit `plain 1` as the constant `e`. The glossary of the chapter deliberately gives `G[X]` no `Group`
instance, so the claim is stated directly as `IsGTModel (· * ·) (1 : PosRatX)`. Nothing in the
statement depends on a degenerate case, and no hypothesis is added.

The chapter's statement that `G[X]` also satisfies the sentence `1X * 1X = 2` and therefore the
sentence `∃x (x · x = 2)` is a separate claim, not part of this item.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 13.S.gx_is_group_exercise. The extended structure `G[X]`, with its operation `*` and
the unit `plain 1` interpreting the constant `e`, is a model of the three axioms of group theory. -/
theorem posRatX_isGTModel_mul : IsGTModel (· * ·) (1 : PosRatX) := by
  refine ⟨?_, ?_, ?_⟩
  · -- Associativity: a case split on the eight placements of plain and marked elements; each case
    -- is an identity of rationals.
    intro x y z
    rcases x with p | p <;> rcases y with q | q <;> rcases z with r | r <;>
      simp only [PosRatX.plain_mul_plain, PosRatX.plain_mul_marked, PosRatX.marked_mul_plain, PosRatX.marked_mul_marked,
        PosRatX.plain.injEq, PosRatX.marked.injEq, PosRat.ext_iff, PosRat.val_mul,
        PosRat.two_val] <;>
      ring
  · -- The unit is a left unit: multiplying by plain 1 leaves the element unchanged.
    show ∀ x : PosRatX, (1 : PosRatX) * x = x
    intro x
    rcases x with q | q
    · rw [PosRatX.one_def, PosRatX.plain_mul_plain]
      exact congrArg PosRatX.plain (one_mul q)
    · rw [PosRatX.one_def, PosRatX.plain_mul_marked]
      exact congrArg PosRatX.marked (one_mul q)
  · -- Every element has a left inverse: `p⁻¹` for plain `p`, and `(1/2 · p⁻¹)X` for `pX`, whose
    -- product with `pX` is the plain element `2 · (1/2 · p⁻¹) · p = 1`.
    show ∀ x : PosRatX, ∃ y : PosRatX, y * x = 1
    intro x
    rcases x with p | p
    · refine ⟨PosRatX.plain p⁻¹, ?_⟩
      rw [PosRatX.one_def, PosRatX.plain_mul_plain]
      exact congrArg PosRatX.plain (inv_mul_cancel p)
    · refine ⟨PosRatX.marked (PosRat.half * p⁻¹), ?_⟩
      rw [PosRatX.one_def, PosRatX.marked_mul_marked]
      congr 1
      apply PosRat.ext
      have hp : p.val ≠ 0 := p.pos.ne'
      simp only [PosRat.val_mul, PosRat.val_one, PosRat.two_val, PosRat.half_val, PosRat.val_inv]
      field_simp

end Halbeisen
