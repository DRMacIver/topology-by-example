/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.omega_construction: the smallest inductive set containing the empty set

The item constructs the smallest inductive set containing the empty set, and says that this set is the
least non-empty limit ordinal. The set is Mathlib's `ZFSet.omega`, the named object `ω` of the glossary
(`IsInductive` and `IsLimitOrdinal` are the glossary's notions). The formal content is the list of
properties that the item asserts of `ω`: it contains `∅`, it is inductive, it is contained in every
inductive set containing `∅`, it is a non-empty limit ordinal that is least among the non-empty limit
ordinals, and it is the union of its own members. Each non-empty member of `ω` is a successor ordinal,
which the item's proof draws as a consequence. The "least" comparison is read in the ordering of
ordinals by membership, which the book uses; for ordinals this agrees with the inclusion ordering. The
book's separation-and-minimality argument for the existence of `ω` is not reproduced; the proofs below
work with Mathlib's definition of `ω` directly, through the natural numbers as von Neumann ordinals.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- The set of the natural numbers `natSet n` lies in every inductive set that contains the empty set:
induction on `n`, starting from `∅` and closing under successors. -/
private theorem natSet_mem_of_inductive {I : ZFSet.{u}} (hI0 : ∅ ∈ I) (hI : ZFSet.IsInductive I)
    (n : ℕ) : natSet.{u} n ∈ I := by
  induction n with
  | zero => rw [natSet_zero]; exact hI0
  | succ n ih => rw [natSet_succ]; exact hI _ ih

/-- Each natural number, as a set, is an ordinal. -/
private theorem natSet_isOrdinal (k : ℕ) : (natSet.{u} k).IsOrdinal :=
  ZFSet.isOrdinal_toZFSet (k : Ordinal.{u})

/-- Halbeisen 3.S.omega_construction. The empty set is a member of `ω`. -/
theorem empty_mem_omega : ∅ ∈ ZFSet.omega.{u} := by
  exact ZFSet.omega_zero

/-- Halbeisen 3.S.omega_construction. The set `ω` is inductive. -/
theorem omega_isInductive : ZFSet.IsInductive ZFSet.omega.{u} := by
  intro y hy
  rw [ZFSet.succ_eq_insert]
  exact ZFSet.omega_succ hy

/-- Halbeisen 3.S.omega_construction. The set `ω` is the smallest inductive set containing the empty
set: every inductive set that contains the empty set includes `ω`. -/
theorem omega_subset_of_inductive (I : ZFSet.{u}) (hI0 : ∅ ∈ I) (hI : ZFSet.IsInductive I) :
    ZFSet.omega.{u} ⊆ I := by
  intro x hx
  obtain ⟨n, rfl⟩ := mem_omega_iff.1 hx
  exact natSet_mem_of_inductive hI0 hI n

/-- Halbeisen 3.S.omega_construction. The set `ω` is a limit ordinal in the book's sense. -/
theorem omega_isLimitOrdinal : IsLimitOrdinal ZFSet.omega.{u} := by
  rw [isLimitOrdinal_iff, omega_eq, Ordinal.rank_toZFSet]
  exact ⟨ZFSet.isOrdinal_toZFSet _, Ordinal.isSuccLimit_omega0.2⟩

/-- Halbeisen 3.S.omega_construction. The set `ω` is non-empty. -/
theorem omega_ne_empty : ZFSet.omega.{u} ≠ ∅ := by
  intro h
  have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega.{u} := empty_mem_omega
  rw [h] at h0
  exact ZFSet.notMem_empty _ h0

/-- Halbeisen 3.S.omega_construction. The union of the members of `ω` is `ω` itself. -/
theorem omega_sUnion_eq_self : ZFSet.sUnion ZFSet.omega.{u} = ZFSet.omega.{u} := by
  ext x
  constructor
  · intro hx
    obtain ⟨v, hv, hxv⟩ := ZFSet.mem_sUnion.1 hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.1 hv
    have hmem : x ∈ ZFSet.omega.sep (fun k => k ∈ natSet.{u} n) := by
      rw [← natSet_eq_sep]
      exact hxv
    exact (ZFSet.mem_sep.1 hmem).1
  · intro hx
    refine ZFSet.mem_sUnion.2 ⟨ZFSet.succ x, ?_, ?_⟩
    · rw [ZFSet.succ_eq_insert]
      exact ZFSet.omega_succ hx
    · rw [ZFSet.succ_eq_insert]
      exact ZFSet.mem_insert _ _

/-- Halbeisen 3.S.omega_construction. Among the non-empty limit ordinals, `ω` is the least: every
non-empty limit ordinal `α` equals `ω` or has `ω` as a member. -/
theorem omega_le_of_nonempty_limit (α : ZFSet.{u}) (hα : IsLimitOrdinal α) (hne : α ≠ ∅) :
    ZFSet.omega.{u} = α ∨ ZFSet.omega.{u} ∈ α := by
  obtain ⟨hord, hprelim⟩ := (isLimitOrdinal_iff α).1 hα
  have hαb : α = α.rank.toZFSet := hord.toZFSet_rank_eq.symm
  rw [omega_eq]
  generalize α.rank = b at hαb hprelim
  subst hαb
  rcases lt_or_ge b Ordinal.omega0 with hb | hb
  · obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.1 hb
    cases n with
    | zero => exact absurd (by rw [Nat.cast_zero, Ordinal.toZFSet_zero]) hne
    | succ m =>
      exfalso
      exact (Order.isSuccPrelimit_iff_succ_ne.1 hprelim (m : Ordinal.{u}))
        (by rw [Order.succ_eq_add_one, Nat.cast_succ])
  · rcases hb.eq_or_lt with h | h
    · left
      rw [h]
    · right
      exact Ordinal.toZFSet_mem_toZFSet_iff.2 h

/-- Halbeisen 3.S.omega_construction. Each member of `ω` other than the empty set is a successor
ordinal. -/
theorem isSuccessorOrdinal_of_mem_omega_ne_empty (α : ZFSet.{u}) (hα : α ∈ ZFSet.omega.{u})
    (hne : α ≠ ∅) : IsSuccessorOrdinal α := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.1 hα
  cases n with
  | zero => exact absurd natSet_zero hne
  | succ m =>
    exact ⟨natSet_isOrdinal (m + 1), natSet.{u} m, natSet_isOrdinal m, natSet_succ m⟩

end Halbeisen
