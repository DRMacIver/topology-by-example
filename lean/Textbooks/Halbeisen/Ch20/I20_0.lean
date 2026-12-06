/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20

/-!
# Halbeisen 20.0: separable linear orders satisfy the chain condition

The item asserts that every separable linearly ordered set satisfies the chain condition for linear
orders. Separability is the glossary's `IsSeparableLinOrder`: some countable set of elements has an
element strictly between any two elements of the order. The chain condition is `LinOrderCCC`: any
collection of mutually non-overlapping, non-empty open intervals is countable. The statement is for an arbitrary
linear order in any universe, with no added hypotheses. The proof assigns to each interval a point of the
countable set lying inside it; because the intervals never overlap, these assigned points cannot coincide.

Not formalized: none (the item has no deferred parts).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 20.0. Every separable linearly ordered set satisfies the chain condition for linear
orders: each family of pairwise disjoint, non-empty open intervals is countable. -/
theorem separable_linOrder_satisfies_ccc (P : Type u) [LinearOrder P]
    (hP : IsSeparableLinOrder P) : LinOrderCCC P := by
  unfold IsSeparableLinOrder at hP
  obtain ⟨C, hC, hdense⟩ := hP
  unfold LinOrderCCC
  intro F hF hdisj
  -- Every member of the family contains a point of the countable set `C`.
  have key : ∀ I ∈ F, ∃ c, c ∈ C ∧ c ∈ I := by
    intro I hI
    obtain ⟨⟨a, b, rfl⟩, ⟨x, hx⟩⟩ := hF I hI
    obtain ⟨c, hcC, hac, hcb⟩ := hdense a b (lt_trans hx.1 hx.2)
    exact ⟨c, hcC, hac, hcb⟩
  -- Choose, for each member of the family, a point of `C` inside it.
  choose g hgC hgI using fun I : F => key I.1 I.2
  have hC' : Countable C := hC.to_subtype
  -- Distinct members are disjoint, so their chosen points are distinct.
  have hinj : Function.Injective (fun I : F => (⟨g I, hgC I⟩ : C)) := by
    rintro ⟨I, hI⟩ ⟨J, hJ⟩ heq
    have hgeq : g ⟨I, hI⟩ = g ⟨J, hJ⟩ := congrArg Subtype.val heq
    by_contra hne
    have hdisjIJ : Disjoint I J := hdisj hI hJ (fun h => hne (Subtype.ext h))
    have hgI' : g ⟨I, hI⟩ ∈ J := by
      rw [hgeq]
      exact hgI ⟨J, hJ⟩
    exact Set.disjoint_left.1 hdisjIJ (hgI ⟨I, hI⟩) hgI'
  exact Set.countable_coe_iff.mp hinj.countable

end Halbeisen
