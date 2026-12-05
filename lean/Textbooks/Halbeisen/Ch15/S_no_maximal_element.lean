/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen 15.S.no_maximal_element: a forcing notion has no maximal condition

The remark notes that the forcing-notion property implies that a forcing notion has no maximal element: every
condition `p` admits a condition `q` strictly stronger than it. The statement is about an arbitrary forcing
notion `P`, in the glossary sense `Halbeisen.IsForcingNotion P` (a preorder with a smallest element in which
every condition has two incompatible extensions). The forcing-notion property is restored explicitly as the
hypothesis, since the claim is a consequence of it; the book's "p < q" is Mathlib's strict order on a preorder,
and the formula is stated with the book's quantifiers. The item is stated for an arbitrary preorder in
universe `u`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u

/-- Halbeisen 15.S.no_maximal_element. In a forcing notion, every condition is strictly weaker than some
other condition, so there is no maximal condition. -/
theorem forcing_notion_no_maximal_element {P : Type u} [Preorder P] (hP : IsForcingNotion P) :
    ∀ p : P, ∃ q : P, p < q := by
  intro p
  -- Take two incompatible extensions `q₁`, `q₂` of `p`. If `p` is strictly below `q₁`, then `q₁`
  -- is the required condition. Otherwise `q₁ ≤ p`, so `q₁ ≤ q₂`, and then `q₁` and `q₂` have the
  -- common extension `q₂`, which contradicts their incompatibility.
  obtain ⟨q₁, q₂, h₁, h₂, hinc⟩ := hP.2 p
  by_cases h : p < q₁
  · exact ⟨q₁, h⟩
  · have hq : q₁ ≤ p := by
      by_contra hc
      exact h (lt_of_le_not_ge h₁ hc)
    exact absurd ⟨q₂, hq.trans h₂, le_rfl⟩ hinc

end Halbeisen
