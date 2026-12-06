/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.frege_cardinal_proper_class: the Frege–Russell cardinal of a non-empty set is a proper class

The item observes that the Frege–Russell object of a set `M`, the class of all sets equinumerous with `M`,
is a proper class whenever `M` is non-empty. The formal statement says that, for a non-empty pure set `M`,
the class `{B | B is equinumerous with M}` is not a set, in the glossary sense `IsSetClass`. The non-emptiness
hypothesis is the book's own; for the empty set the class is a set, as the book excludes. The statement is
about the universe `ZFSet.{u}` and adds no hypothesis. The remark is not a deferred part of the item, and its
justification is left to a later stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.frege_cardinal_proper_class. For every non-empty pure set `M`, the class of pure sets
equinumerous with `M` is not a set: no pure set has exactly those sets as its members. -/
theorem not_isSetClass_equinumerous_of_nonempty (M : ZFSet.{u}) (hM : M.Nonempty) :
    ¬ IsSetClass.{u} {B : ZFSet.{u} | ZFSet.Equinumerous B M} := by
  classical
  rintro ⟨x, hx⟩
  obtain ⟨m, hm⟩ := hM
  have hm' : m ∈ M := hm
  -- Membership in the set `x` is equinumerosity with `M`.
  have hmem : ∀ y : ZFSet.{u}, y ∈ x ↔ ZFSet.Equinumerous y M := by
    intro y
    have h : y ∈ (x : ZFClass.{u}) ↔ y ∈ {B : ZFSet.{u} | ZFSet.Equinumerous B M} := by rw [hx]
    exact h
  -- A fresh element `N = {x, M}` of rank above `x` and above `M`; it is not a member of `M`.
  obtain ⟨N, hN⟩ : ∃ N : ZFSet.{u}, N = ({x, M} : ZFSet.{u}) := ⟨_, rfl⟩
  have hNx : Order.succ (ZFSet.rank x) ≤ ZFSet.rank N := by
    rw [hN, ZFSet.rank_pair]
    exact le_max_left _ _
  have hNM' : Order.succ (ZFSet.rank M) ≤ ZFSet.rank N := by
    rw [hN, ZFSet.rank_pair]
    exact le_max_right _ _
  have hNM : N ∉ M := by
    intro h
    have h1 : ZFSet.rank N < ZFSet.rank M := ZFSet.rank_lt_of_mem h
    have h2 : ZFSet.rank M < ZFSet.rank N := lt_of_lt_of_le (Order.lt_succ _) hNM'
    exact lt_irrefl _ (h1.trans h2)
  have hmN : m ≠ N := fun h => hNM (h ▸ hm')
  -- `B` is `M` with `m` replaced by `N`: the sets `S` and `B = insert N S`.
  obtain ⟨S, hS⟩ : ∃ S : ZFSet.{u}, S = ZFSet.sep (fun y => y ≠ m) M := ⟨_, rfl⟩
  obtain ⟨B, hB⟩ : ∃ B : ZFSet.{u}, B = insert N S := ⟨_, rfl⟩
  have hBmem : ∀ a : ZFSet.{u}, a ∈ B ↔ Equiv.swap m N a ∈ M := by
    intro a
    rw [hB, hS, ZFSet.mem_insert_iff]
    simp only [ZFSet.mem_sep]
    by_cases h1 : a = m
    · rw [h1, Equiv.swap_apply_left]
      simp [hmN, hNM]
    · by_cases h2 : a = N
      · rw [h2, Equiv.swap_apply_right]
        simp [hm']
      · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]
        simp [h1, h2]
  have hBeq : ZFSet.Equinumerous B M := by
    unfold ZFSet.Equinumerous
    exact ⟨Equiv.subtypeEquiv (Equiv.swap m N) hBmem⟩
  -- Every member of `x` has rank below `rank x`, but `B` has rank above it.
  have hBx : B ∉ x := by
    intro hBx
    have h1 : ZFSet.rank B < ZFSet.rank x := ZFSet.rank_lt_of_mem hBx
    rw [hB, ZFSet.rank_insert] at h1
    have h3 : ZFSet.rank x < Order.succ (ZFSet.rank x) := Order.lt_succ _
    have h4 : ZFSet.rank N < Order.succ (ZFSet.rank N) := Order.lt_succ _
    have h5 : ZFSet.rank x < max (Order.succ (ZFSet.rank N)) (ZFSet.rank S) :=
      lt_of_lt_of_le ((h3.trans_le hNx).trans h4) (le_max_left _ _)
    exact lt_asymm h5 h1
  exact hBx ((hmem B).2 hBeq)

end Halbeisen
