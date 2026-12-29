/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.HighRank.Filters
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# Assigning fresh generators above each sequence

Take the initial ordinal of cardinality `2 ^ 𝔠`. Allocate disjoint sets of
that same size to all injective sequences. Since the ordinal has uncountable
cofinality, each sequence can choose a generator strictly above its support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.HighRank

open scoped Cardinal

/-- The initial ordinal of the desired rank. -/
abbrev Coord := (2 ^ 𝔠 : Cardinal.{0}).ord.ToType

/-- The free abelian group on these generators. -/
abbrev Word := Coord →₀ ℤ

/-- The codes for the required limits. -/
abbrev Code := {s : ℕ → Word // Injective s}

theorem coord_size : #Coord = 2 ^ 𝔠 := mk_ord_toType _

theorem coord_large : ℵ₀ ≤ #Coord :=
  (aleph0_le_continuum.trans (cantor _).le).trans_eq coord_size.symm

theorem code_bound : #Code ≤ #Coord := by
  have : Infinite Coord := aleph0_le_mk_iff.mp coord_large
  refine (mk_subtype_le _).trans ?_
  rw [mk_arrow, lift_id, lift_id, mk_finsupp_of_infinite, mk_int, max_eq_left coord_large,
    mk_nat, coord_size, ← power_mul, continuum_mul_aleph0]

theorem embed_codes : Nonempty (Code ↪ Set ℝ) := by
  apply (Cardinal.le_def _ _).mp
  rw [mk_set, mk_real, ← coord_size]
  exact code_bound

/-- A unique generator for each sequence, above every coordinate in the sequence. -/
theorem assign : ∃ e : Code ↪ Coord, ∀ c n i, i ∈ (c.val n).support → i < e c := by
  have hprod : #(Code × Coord) ≤ #Coord := by
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le coord_large code_bound le_rfl
  obtain ⟨f⟩ := (Cardinal.le_def _ _).mp hprod
  have hex (c : Code) : ∃ j, ∀ n i, i ∈ (c.val n).support → i < f (c, j) := by
    let S := ⋃ n, ((c.val n).support : Set Coord)
    have hS : S.Countable := countable_iUnion fun n ↦ (c.val n).support.finite_toSet.countable
    have hm : #S < Order.cof Coord := by
      unfold Coord
      rw [Ordinal.cof_toType]
      exact ((le_aleph0_iff_set_countable.mpr hS).trans aleph0_le_continuum).trans_lt
        (lt_cof_ord_power aleph0_le_continuum one_lt_two)
    obtain ⟨a, ha⟩ := not_isCofinal_iff.mp
      (show ¬ IsCofinal S from fun hs ↦ hm.not_ge (Order.cof_le hs))
    have h : ∃ j, a ≤ f (c, j) := by
      by_contra! h
      refine (mk_Iio_lt a (by simp)).not_ge (mk_le_of_injective
        (f := fun j ↦ (⟨_, h j⟩ : Iio a)) fun i j he ↦ ?_)
      exact congrArg Prod.snd (f.injective (congrArg Subtype.val he))
    obtain ⟨j, hj⟩ := h
    exact ⟨j, fun n i hi ↦ (ha i (mem_iUnion.mpr ⟨n, hi⟩)).trans_le hj⟩
  choose j hj using hex
  exact ⟨⟨fun c ↦ f (c, j c), fun _ _ h ↦ congrArg Prod.fst (f.injective h)⟩, hj⟩

end TopologyByExample.OpenProblems.Resolved.HighRank
