/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OddHigman
import Mathlib.Algebra.BigOperators.Intervals

/-!
# Cardinalities of the two Higman models with private leaves

Each of the 161 points gives three labels. The sum of the first 483 odd
numbers is the square of 483, and using two more copies per label adds 966.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

open Cardinal

namespace TopologyByExample

open PointedHigman (Base number finiteBase)
open FinitePoset.HigmanAspherical

attribute [local instance] finiteBase
local instance : Fintype Base := Fintype.ofFinite Base

private theorem base_card : Fintype.card Base = 483 := by
  rw [Fintype.card_congr (Cardinals.Unfloored.privateAddresses hopCode.Space),
    Fintype.card_prod, Fintype.card_option, Fintype.card_bool,
    Fintype.card_congr (FinitePoset.Code.equivFin (c := hopCode)), Fintype.card_fin,
    show hopCode.n = 161 by decide +kernel]

private theorem total : ∑ y : Base, PointedHigman.extra y = 232806 := by
  change ∑ y : Base, 2 * (number y).val = _
  rw [number.sum_comp (fun i ↦ 2 * i.val), base_card,
    Fin.sum_univ_eq_sum_range (fun i ↦ 2 * i), ← Finset.mul_sum, Finset.sum_range_id]
  rfl

private theorem copies_size (d : Base → ℕ) :
    #(PaintedCopies.Space d) = ((∑ y : Base, (d y + 1) : ℕ) : Cardinal) := by
  rw [PaintedCopies.Space, mk_fintype, Fintype.card_sigma]
  simp only [Fintype.card_fin]

/-- Odd multiplicities from 1 to 965. -/
public theorem PointedHigman.size : #PointedHigman.Space = 233289 := by
  rw [PointedHigman.Space, copies_size]
  simp only [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ,
    smul_eq_mul, total, base_card]
  norm_num

/-- Odd multiplicities from 3 to 967. -/
public theorem OddHigman.size : #OddHigman.Space = 234255 := by
  rw [OddHigman.Space, copies_size]
  simp only [OddHigman.extra, Finset.sum_add_distrib, Finset.sum_const,
    Finset.card_univ, smul_eq_mul, total, base_card]
  norm_num

end TopologyByExample
