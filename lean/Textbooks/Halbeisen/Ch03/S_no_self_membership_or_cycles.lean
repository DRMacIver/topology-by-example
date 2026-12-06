/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.no_self_membership_or_cycles: no set is a member of itself, and there are no membership cycles

This item states two consequences of the Axiom of Foundation for sets. The first says that no set is a member of
itself. The second says that no finite cycle of memberships exists: there is no list of sets in which each member
belongs to the next and the last belongs to the first. The formalization states the two claims as separate
theorems about pure sets `ZFSet.{u}`. The cycle claim is stated for every length `n`; the case `n = 0` is the
self-membership claim, so the two theorems overlap there, and that is intended. The Axiom of Foundation is not
taken as a hypothesis, because it holds in `ZFSet` and both claims are unconditional. The book's remark that the
second claim is proved by considering a suitable finite set, and the remark that an infinite descending
sequence can be excluded under the Axiom of Choice, are comments and not claims, so they are not formalized.
Nothing from the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.no_self_membership_or_cycles. No pure set is a member of itself. -/
theorem no_self_membership (x : ZFSet.{u}) : x ∉ x := by
  intro h
  -- A minimal element of the singleton `{x}` for membership must be `x` itself, and it has
  -- no member in `{x}`, yet `x ∈ x` says it does.
  obtain ⟨m, hm, hmin⟩ := ZFSet.mem_wf.has_min {x} (Set.singleton_nonempty x)
  rw [Set.mem_singleton_iff] at hm
  exact hmin x (Set.mem_singleton x) (by rw [hm]; exact h)

/-- Halbeisen 3.S.no_self_membership_or_cycles. For every natural number `n` and every list
`x₀, …, xₙ` of pure sets, it is not the case that each `xᵢ` is a member of `xᵢ₊₁` for `i < n`
while `xₙ` is a member of `x₀`. -/
theorem no_membership_cycle (n : ℕ) (f : Fin (n + 1) → ZFSet.{u}) :
    ¬ ((∀ i : Fin n, f i.castSucc ∈ f i.succ) ∧ f (Fin.last n) ∈ f 0) := by
  rintro ⟨h, hlast⟩
  -- Take a membership-minimal element `f j` among the values of `f`. Its predecessor in the
  -- cycle is a value of `f` that is a member of `f j`, which is impossible.
  obtain ⟨m, ⟨j, rfl⟩, hmin⟩ := ZFSet.mem_wf.has_min (Set.range f) ⟨f 0, 0, rfl⟩
  rcases Fin.eq_zero_or_eq_succ j with rfl | ⟨k, rfl⟩
  · exact hmin (f (Fin.last n)) ⟨_, rfl⟩ hlast
  · exact hmin (f k.castSucc) ⟨_, rfl⟩ (h k)

end Halbeisen
