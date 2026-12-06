/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.dedekind_finite_note: D-finite and transfinite sets

This note relates Dedekind's notion of an infinite set to the chapter's notions of a D-finite set and
a transfinite set. Dedekind calls a set infinite when it is similar (in bijection) to a proper subset of
itself, and finite otherwise. The note states that these match the chapter's transfinite and D-finite
sets. Both correspondences are stated: a set is Dedekind-infinite exactly when it is transfinite, and
it is not Dedekind-infinite exactly when it is D-finite.

The local notion `IsDedekindInfiniteSet` is Dedekind's definition, written with the glossary's
`IsTransfiniteSet` and `IsDFiniteSet` on the other side. Under the ambient choice of Lean the D-finite
side reduces to finiteness (see the glossary's `isDFiniteSet_iff`); the statement is still the book's
claim, and it is not a claim that a D-finite set can be infinite.

Not formalized, as deferred parts of the item: Dedekind's footnote on the history of his definition
(class NO_FORMAL_CONTENT), and the pointer to Fraenkel for historical background (class
NO_FORMAL_CONTENT).

Degenerate-case hypotheses: none are needed; both statements hold for every set as written.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF

/-- Halbeisen 5.S.dedekind_finite_note (local). Dedekind's notion: a set `A` is infinite in the sense
of Dedekind when some proper subset `B ⊂ A` is similar to `A`, that is, there is a bijection between
them. -/
def IsDedekindInfiniteSet {α : Type u} (A : Set α) : Prop :=
  ∃ B : Set α, B ⊂ A ∧ Nonempty (↥A ≃ ↥B)

/-- Halbeisen 5.S.dedekind_finite_note. A set is similar to a proper subset of itself exactly when it
is transfinite, that is, Dedekind-infinite sets are the transfinite sets. variant: `IsDedekindInfiniteSet`
is local to this file; `IsTransfiniteSet` is the glossary's notion. -/
theorem dedekind_infinite_iff_transfinite {α : Type u} (A : Set α) :
    IsDedekindInfiniteSet A ↔ IsTransfiniteSet A := by
  classical
  rw [isTransfiniteSet_iff_not_finite]
  constructor
  · -- A proper subset of a finite set has strictly fewer elements, so it cannot be similar to it.
    rintro ⟨B, hBA, ⟨e⟩⟩ hfin
    have hcard := Set.ncard_lt_ncard hBA hfin
    rw [← Nat.card_coe_set_eq, ← Nat.card_coe_set_eq, Nat.card_congr e] at hcard
    exact lt_irrefl _ hcard
  · -- An infinite set loses one point to become a proper subset of the same cardinality.
    intro hinf
    have hinf' : A.Infinite := hinf
    obtain ⟨a, ha⟩ : A.Nonempty := hinf'.nonempty
    have hBinf : (A \ {a}).Infinite := hinf'.sdiff (Set.finite_singleton a)
    refine ⟨A \ {a}, ⟨Set.sdiff_subset, fun h => (h ha).2 rfl⟩, ?_⟩
    have hIns : insert a (A \ {a}) = A := by
      rw [Set.insert_sdiff_singleton, Set.insert_eq_of_mem ha]
    have hna : a ∉ A \ {a} := fun h => h.2 rfl
    have hinfB : Infinite (↥(A \ {a} : Set α)) := Set.infinite_coe_iff.2 hBinf
    have hmk : Cardinal.mk A = Cardinal.mk (↥(A \ {a} : Set α)) := by
      have h1 : Cardinal.mk A = Cardinal.mk (↥(insert a (A \ {a}) : Set α)) := by rw [hIns]
      rw [h1]
      have h2 : Cardinal.mk (↥(insert a (A \ {a}) : Set α)) =
          Cardinal.mk (Option (↥(A \ {a} : Set α))) :=
        Cardinal.mk_congr ((Equiv.Set.insert hna).trans (Equiv.optionEquivSumPUnit _).symm)
      rw [h2, Cardinal.mk_option]
      exact Cardinal.add_one_eq (Cardinal.aleph0_le_mk _)
    exact Cardinal.eq.1 hmk

/-- Halbeisen 5.S.dedekind_finite_note. A set is not similar to a proper subset of itself exactly when
it is D-finite, so Dedekind's finite sets are the D-finite sets. variant: `IsDedekindInfiniteSet` is
local to this file; `IsDFiniteSet` is the glossary's notion. -/
theorem dedekind_finite_iff_isDFiniteSet {α : Type u} (A : Set α) :
    ¬ IsDedekindInfiniteSet A ↔ IsDFiniteSet A := by
  rw [dedekind_infinite_iff_transfinite]
  exact Iff.rfl

end Halbeisen
