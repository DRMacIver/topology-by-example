/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.CircleProducts
public import Mathlib.Algebra.Polynomial.Splits
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Degree.Lemmas

/-!
# Leading coefficients and polynomial lemniscates

A monic polynomial has modulus at least one somewhere on the unit
lemniscate of any nonconstant monic polynomial. Evaluating each
polynomial on the roots of the other exchanges the two products.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Polynomial

namespace TopologyByExample

variable {F P : ℂ[X]}

/-- The two products formed by evaluating monic polynomials
on each other's roots have equal modulus. -/
theorem norm_prod_eval_roots_comm (hf : F.Monic) (hp : P.Monic) :
    ‖(P.roots.map F.eval).prod‖ = ‖(F.roots.map P.eval).prod‖ := by
  rw [← map_sub_sprod_roots_eq_prod_map_eval _ F hf (IsAlgClosed.splits F),
    map_sub_roots_sprod_eq_prod_map_eval _ P hp (IsAlgClosed.splits P)]
  simp only [norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul]

/-- A monic polynomial on the unit lemniscate of a monic
nonconstant polynomial must have modulus at least one somewhere. -/
theorem exists_one_le_norm_eval_of_monic (hf : F.Monic) (hd : F.natDegree ≠ 0)
    (hp : P.Monic) : ∃ z : ℂ, ‖F.eval z‖ = 1 ∧ 1 ≤ ‖P.eval z‖ := by
  obtain ⟨w, hw, h⟩ := exists_norm_prod_sub_ge_one (P.roots.map F.eval)
  have hm : (F - C w).Monic := hf.sub_of_left
    (degree_lt_degree (by rw [natDegree_C]; exact Nat.pos_of_ne_zero hd))
  have he : 1 ≤ ‖((F - C w).roots.map P.eval).prod‖ := by
    rw [← norm_prod_eval_roots_comm hm hp]
    simpa only [Multiset.map_map, Function.comp_def, eval_sub, eval_C] using h
  have hn := (IsAlgClosed.splits (F - C w)).roots_ne_zero
    (by rw [natDegree_sub_C]; exact hd)
  obtain ⟨z, hz, hpz⟩ := exists_one_le_norm_of_one_le_norm_prod hn he
  have hF := (isRoot_of_mem_roots hz).eq_zero
  rw [eval_sub, eval_C, sub_eq_zero] at hF
  exact ⟨z, hF ▸ hw, hpz⟩

/-- An upper bound on a monic unit lemniscate controls the leading
coefficient of every nonzero test polynomial. -/
theorem exists_leadingCoeff_le_norm_eval (hf : F.Monic) (hd : F.natDegree ≠ 0)
    (hp : P ≠ 0) : ∃ z : ℂ, ‖F.eval z‖ = 1 ∧ ‖P.leadingCoeff‖ ≤ ‖P.eval z‖ := by
  obtain ⟨z, hz, h⟩ := exists_one_le_norm_eval_of_monic hf hd (monic_mul_leadingCoeff_inv hp)
  rw [eval_mul, eval_C, norm_mul, norm_inv, ← div_eq_mul_inv,
    one_le_div (norm_pos_iff.mpr (leadingCoeff_ne_zero.mpr hp))] at h
  exact ⟨z, hz, h⟩

end TopologyByExample
