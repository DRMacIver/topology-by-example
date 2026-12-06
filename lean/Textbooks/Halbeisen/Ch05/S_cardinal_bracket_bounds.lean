/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.cardinal_bracket_bounds: bounds on the pair and finite-subset cardinals

The item records a chain of two inequalities for cardinals above two: the cardinal is at most its pair cardinal
`[𝔪]²`, and the pair cardinal is at most the finite-subset cardinal `fin(𝔪)`. Each inequality becomes one theorem
below, stated with the glossary operators `pairCard` and `finCard` (Chapter 5, `fin_cardinal_notation`), which are
defined through a representative of the cardinal. The hypothesis `2 < 𝔪` is the book's, and is kept in both
theorems. Nothing is added to the book's statement, and no degenerate case is excluded: the hypothesis is the book's
own. The book's remark that `ℵ₀ ≤ 𝔪²` implies `ℵ₀ ≤ 𝔪` in ZF, and the independence of the converse, belong to a
different item and are not formalized here.

The item is a one-line claim whose proof the book omits as obvious. The proofs below are complete: the first
inequality splits into the finite case, where the count of two-element subsets is a binomial coefficient, and the
infinite case, where a copy of the type is embedded in the two-element subsets; the second is an inclusion of
families.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- For a natural number above two, it is at most its number of two-element subsets. -/
private theorem le_choose_two_of_two_lt (n : ℕ) (h : 2 < n) : n ≤ n.choose 2 := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 3 := ⟨n - 3, by omega⟩
  have hrec : (k + 3).choose 2 = (k + 2) + (k + 2).choose 2 := by
    rw [show k + 3 = (k + 2) + 1 from rfl, Nat.choose_succ_succ, Nat.choose_one_right]
  have hpos : 0 < (k + 2).choose 2 := Nat.choose_pos (by omega)
  omega

/-- The two-element subsets of a type with more than two elements are at least as many as its
elements. For an infinite type a point `y` is sent to the pair of the two points `e (0, y)` and
`e (1, y)`, where `e` identifies the natural numbers times the type with the type. -/
private theorem le_finSubsets_two_of_two_lt (α : Type u) (h : 2 < Cardinal.mk α) :
    Cardinal.mk α ≤ Cardinal.mk (finSubsets (Set.univ : Set α) 2) := by
  classical
  rcases finite_or_infinite α with hf | hi
  · have := Fintype.ofFinite α
    have hcard : Cardinal.mk (finSubsets (Set.univ : Set α) 2) =
        (((Fintype.card α).choose 2 : ℕ) : Cardinal.{u}) := by
      rw [← Fintype.card_finset_len, ← Cardinal.mk_fintype]
      refine Cardinal.mk_congr (Equiv.subtypeEquivRight (fun x => ?_))
      simp [finSubsets]
    rw [hcard, Cardinal.mk_fintype α]
    rw [Cardinal.mk_fintype α] at h
    have h' : 2 < Fintype.card α := by exact_mod_cast h
    exact_mod_cast le_choose_two_of_two_lt _ h'
  · have := hi
    have hmk : Cardinal.mk (ℕ × α) = Cardinal.mk α := by
      rw [Cardinal.mk_prod, Cardinal.mk_nat, Cardinal.lift_aleph0, Cardinal.lift_uzero]
      exact Cardinal.aleph0_mul_mk_eq
    obtain ⟨e⟩ := Cardinal.eq.1 hmk
    have hne : ∀ y : α, e (0, y) ≠ e (1, y) := fun y hy => by
      have := e.injective hy
      exact absurd (congrArg Prod.fst this) (by norm_num)
    refine Cardinal.mk_le_of_injective (f := fun y : α =>
      (⟨{e (0, y), e (1, y)}, by simp [finSubsets, Finset.card_pair (hne y)]⟩ :
        ↥(finSubsets (Set.univ : Set α) 2))) ?_
    intro y y' hyy
    have h1 : ({e (0, y), e (1, y)} : Finset α) = {e (0, y'), e (1, y')} :=
      congrArg Subtype.val hyy
    have h2 : e (0, y) ∈ ({e (0, y'), e (1, y')} : Finset α) := by
      rw [← h1]
      simp
    simp only [Finset.mem_insert, Finset.mem_singleton] at h2
    rcases h2 with h2 | h2
    · exact congrArg Prod.snd (e.injective h2)
    · exact absurd (congrArg Prod.fst (e.injective h2)) (by norm_num)

/-- Halbeisen 5.S.cardinal_bracket_bounds. For a cardinal `𝔪` above two, `𝔪` is at most its pair
cardinal `[𝔪]²`. -/
theorem le_pairCard_of_two_lt {m : Cardinal.{u}} (hm : 2 < m) : m ≤ pairCard m := by
  have key := le_finSubsets_two_of_two_lt m.out (by rwa [Cardinal.mk_out])
  rw [Cardinal.mk_out] at key
  unfold pairCard
  exact key

/-- Halbeisen 5.S.cardinal_bracket_bounds. For a cardinal `𝔪` above two, its pair cardinal `[𝔪]²` is at
most its finite-subset cardinal `fin(𝔪)`. -/
theorem pairCard_le_finCard_of_two_lt {m : Cardinal.{u}} (hm : 2 < m) : pairCard m ≤ finCard m := by
  have _hm' := hm
  unfold pairCard finCard
  exact Cardinal.mk_le_of_injective (f := fun s : ↥(finSubsets (Set.univ : Set m.out) 2) =>
    (s : Finset m.out)) (fun s t h => Subtype.ext h)

end Halbeisen
