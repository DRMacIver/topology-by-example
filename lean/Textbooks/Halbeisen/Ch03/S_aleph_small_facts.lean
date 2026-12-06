/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.aleph_small_facts: the first uncountable limit cardinal and the first uncountable cardinal

The item states two consequences of the definition of the alephs: the aleph with index `ω` is the least
uncountable limit cardinal, and the aleph with index `1` is the successor of `ℵ₀` and the least
uncountable cardinal. Both are stated at the level of Mathlib's cardinals, with the glossary's
`Halbeisen.IsLimitCardinal` for the book's limit cardinals (which include `0`). Since the book gives no
separate notion of an uncountable cardinal, a cardinal `μ` is taken to be uncountable when `ℵ₀ < μ`,
which is the same as `μ` not being the cardinality of a countable set. Each claim is stated as the
least element of the class of cardinals with the stated property, so that both membership and
minimality are part of the statement. No hypothesis is added, and nothing is left unformalized.

The proofs follow the reasoning of the item. An aleph with a finite index is a successor, so an
uncountable limit cardinal must have an infinite index, and the alephs are increasing in their index.
The aleph with index `1` is the successor of `ℵ₀`, and an uncountable cardinal is at least that successor.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- The aleph with index `ω` is not a successor cardinal. If `ℵ_ω = κ⁺`, then `κ` is either finite,
so that `κ⁺ ≤ ℵ₀ < ℵ_ω`, or `κ = ℵ_o` for some ordinal `o`, and then `ℵ_(o+1) = ℵ_ω` forces `o + 1 = ω`,
which is impossible because `ω` is a successor limit. -/
private theorem aleph_omega0_not_successor :
    ¬ IsSuccessorCardinal (Cardinal.aleph.{u} Ordinal.omega0) := by
  rintro ⟨κ, hκ⟩
  by_cases hfin : κ < Cardinal.aleph0
  · have h1 : Order.succ κ ≤ Cardinal.aleph0 := Order.succ_le_of_lt hfin
    have h2 : Cardinal.aleph0 < Cardinal.aleph.{u} Ordinal.omega0 := by
      rw [← Cardinal.aleph_zero]
      exact Cardinal.aleph_lt_aleph.2 Ordinal.omega0_pos
    rw [← hκ] at h1
    exact absurd h1 (not_le.2 h2)
  · obtain ⟨o, rfl⟩ := Cardinal.mem_range_aleph_iff.2 (not_lt.1 hfin)
    rw [Cardinal.succ_aleph] at hκ
    have hle1 : Ordinal.omega0 ≤ o + 1 := Cardinal.aleph_le_aleph.1 hκ.le
    have hle2 : o + 1 ≤ Ordinal.omega0 := Cardinal.aleph_le_aleph.1 hκ.ge
    have heq : Ordinal.omega0 = o + 1 := le_antisymm hle1 hle2
    have hlt : o < Ordinal.omega0 := by
      rw [heq]
      exact lt_add_one o
    have hsucc := Ordinal.isSuccLimit_omega0.succ_lt hlt
    rw [Order.succ_eq_add_one, ← heq] at hsucc
    exact lt_irrefl _ hsucc

/-- Halbeisen 3.S.aleph_small_facts. The aleph with index `ω` is the least uncountable limit cardinal:
it is a limit cardinal, it is uncountable, and every uncountable limit cardinal is at least it. -/
theorem aleph_omega_isLeast_uncountable_limit :
    IsLeast {μ : Cardinal.{u} | IsLimitCardinal μ ∧ Cardinal.aleph0 < μ}
      (Cardinal.aleph Ordinal.omega0) := by
  refine ⟨⟨aleph_omega0_not_successor, ?_⟩, ?_⟩
  · rw [← Cardinal.aleph_zero]
    exact Cardinal.aleph_lt_aleph.2 Ordinal.omega0_pos
  · rintro μ ⟨hlim, hgt⟩
    obtain ⟨o, rfl⟩ := Cardinal.mem_range_aleph_iff.2 hgt.le
    by_cases ho : o < Ordinal.omega0
    · obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.1 ho
      cases n with
      | zero => simp at hgt
      | succ k =>
        exfalso
        exact hlim ⟨Cardinal.aleph (k : Ordinal), by rw [Cardinal.succ_aleph, Nat.cast_succ]⟩
    · exact Cardinal.aleph_le_aleph.2 (not_lt.1 ho)

/-- Halbeisen 3.S.aleph_small_facts. The aleph with index `1` is the least uncountable cardinal: it is
uncountable, and every uncountable cardinal is at least it. -/
theorem aleph_one_isLeast_uncountable :
    IsLeast {μ : Cardinal.{u} | Cardinal.aleph0 < μ} (Cardinal.aleph 1) :=
  ⟨Cardinal.aleph0_lt_aleph_one, fun _ hμ => Cardinal.aleph_one_le_iff.2 hμ⟩

/-- Halbeisen 3.S.aleph_small_facts. The aleph with index `1` is the successor of `ℵ₀`, that is, `ω₁`
is `ω₀⁺`. -/
theorem aleph_one_eq_succ_aleph_zero :
    Cardinal.aleph 1 = Order.succ (Cardinal.aleph 0) := by
  rw [Cardinal.aleph_zero]
  exact Cardinal.succ_aleph0.symm

end Halbeisen
