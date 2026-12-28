/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.DyadicSplit

/-!
# Independence from independence modulo squares

A relation in the dyadic family separates into a sum of original
generators and the square of a sum in lower degree. Eliminate
the first part by independence modulo squares and proceed by
induction in the second.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

namespace Family

variable {X : SSet.{0}} {I : Type*} (U : Family X I)

/-- No nonempty sum of the generators is a square in the
dyadic span, and squaring is injective at zero on this span. -/
def IndependentModSquares : Prop :=
  ∀ ⦃n⦄ ⦃t⦄, U.At (n + n) t → ∀ y ∈ U.dyadic.span n,
    U.total t = y * y → t = ∅ ∧ y = 0

theorem independent_dyadic (hp : ∀ i, 0 < U.deg i) (hu : ∀ p, U.Independent p)
    (hm : U.IndependentModSquares) (p : ℕ) : U.dyadic.Independent p := by
  classical
  induction p using Nat.strong_induction_on with
  | ind p ih =>
    intro s hs he
    obtain ⟨t, u, hd, rfl⟩ := digit_split s
    have ht : U.At p t := fun i hi ↦ (U.base_deg i).symm.trans
      (hs _ (mem_union_left _ (mem_map_of_mem _ hi)))
    have huv (j : ℕ × I) (hj : j ∈ u) : U.dyadic.deg j + U.dyadic.deg j = p :=
      (U.next_deg j).symm.trans (hs _ (mem_union_right _ (mem_map_of_mem _ hj)))
    have e : U.total t = U.dyadic.total u * U.dyadic.total u := by
      rw [← sq_zero, ← U.next_total, ← map_total _ U.base_val t]
      apply eq_of_sum_zero
      rw [total] at he
      rwa [sum_union hd] at he
    by_cases h : u = ∅
    · rw [h, total_empty, zero_mul] at e
      rw [hu _ ht e, h, map_empty, map_empty, union_empty]
    obtain ⟨i, hi⟩ := ne_empty_iff_nonempty.mp h
    have ep := huv i hi
    have hu' : U.dyadic.At (U.dyadic.deg i) u := fun j hj ↦ by
      have := huv j hj
      omega
    rw [← ep] at ht
    obtain ⟨rfl, he'⟩ := hm ht _ ⟨u, hu', rfl⟩ e
    have hl := U.dyadic_pos hp i
    have hzero := ih _ (by omega : U.dyadic.deg i < p) hu' he'
    exact (h hzero).elim

end Family

end TopologyByExample.CellLike
