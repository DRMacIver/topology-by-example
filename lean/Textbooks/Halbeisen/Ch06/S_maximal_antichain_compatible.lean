/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen 6.S.maximal_antichain_compatible: every point outside a maximal antichain is compatible with it

The item is an unnumbered remark in the section on maximal antichains: if a set `A` is a maximal antichain of a
partially ordered set `P`, then every element of `P` outside `A` is compatible with some element of `A`. The
statement takes `P` to be the whole carrier `α` of a `PartialOrder`, `A` a set of elements of `α`, and uses the
glossary's forcing notions: `IsMaximalForcingAntichain` (an antichain in the forcing sense that no strictly larger
antichain contains) and `Compatible` (a common upper bound). No degenerate-case hypothesis is added.

The book's proof is omitted as obvious. The reason it holds is that a point outside `A` which is incompatible with
every member of `A` could be added to `A` to give a strictly larger antichain.

The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 6.S.maximal_antichain_compatible. If `A` is a maximal antichain of a partially ordered set,
then each point outside `A` is compatible with some point of `A`. -/
theorem maximal_antichain_compatible {α : Type u} [PartialOrder α] {A : Set α}
    (hA : Halbeisen.IsMaximalForcingAntichain (· ≤ ·) A) :
    ∀ p : α, p ∉ A → ∃ q ∈ A, Halbeisen.Compatible (· ≤ ·) p q := by
  intro p hp
  by_contra hne
  have hno : ∀ q ∈ A, ¬ Halbeisen.Compatible (· ≤ ·) p q := fun q hq h => hne ⟨q, hq, h⟩
  unfold Halbeisen.IsMaximalForcingAntichain at hA
  obtain ⟨hAanti, hmax⟩ := hA
  -- Adding `p` to `A` keeps an antichain, since `p` is incompatible with every member of `A`.
  have hB : Halbeisen.IsForcingAntichain (· ≤ ·) (insert p A) := by
    intro x hx y hy hxy
    rcases hx with rfl | hx <;> rcases hy with rfl | hy
    · exact absurd rfl hxy
    · exact hno y hy
    · intro h
      obtain ⟨r, h1, h2⟩ := h
      exact hno x hx ⟨r, h2, h1⟩
    · exact hAanti x hx y hy hxy
  -- Maximality forces `insert p A = A`, so `p ∈ A`, a contradiction.
  have hpA : insert p A = A := hmax (insert p A) hB (Set.subset_insert p A)
  have hpmem : p ∈ insert p A := Set.mem_insert p A
  rw [hpA] at hpmem
  exact hp hpmem

end Halbeisen
