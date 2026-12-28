/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Twist

/-!
# Cartan formula in lower indexing

Apply the equivariant comparison to the tensor diagonal and the ordinary
higher diagonal of the product. On diagonal pairs the discrepancy is
a coboundary. The twists in the tensor diagonal disappear.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open scoped TensorProduct

variable {X : SSet.{0}}

namespace Cartan

/-- Compare the square after multiplication to the tensor diagonal. -/
def difference (i : ℕ) : Op quad := (aw.diagonal i).before + tensor i

theorem coherent : Op.Coherent difference := by
  apply Op.coherent_of_four
  · intro X a b c e
    rw [difference, Op.four_add_boundary, Op.four_before_boundary, boundary_start,
      tensor_start, zero_add]
  · intro i X a b c e
    rw [difference, Op.four_add_boundary, Op.four_before_boundary, boundary_step,
      tensor_step, difference, Op.four_add, Op.four_add, Op.four_before, Op.four_before]
    exact add_add_add_comm _ _ _ _

theorem difference_square (i : ℕ) (a b : Co X) :
    (difference i).four a b a b = cupI i (cup a b) (cup a b) +
      ∑ j : Fin (i + 1), cup (cupI j.val a a) (cupI (i - j.val) b b) := by
  rw [difference, Op.four_add, tensor, Op.sum_four]
  refine congrArg₂ (· + ·) rfl ?_
  exact Finset.sum_congr rfl fun j _ ↦ by rw [term_four, ev_twist_self]

theorem reduced (i : ℕ) : (difference i).Reduced := by
  intro X
  change (difference i).four (unitCo X) (unitCo X) (unitCo X) (unitCo X) = _
  rw [difference_square, unitCo_cup]
  have h0 : Pure 0 (unitCo X) := pure_part 0 _
  have hz {k : ℕ} (hk : 0 < k) : cupI k (unitCo X) (unitCo X) = 0 :=
    cupI_unstable h0 (nrm_unitCo X) hk
  cases i with
  | zero => simp [twice_zero]
  | succ i =>
    rw [hz (Nat.succ_pos _), zero_add]
    refine Finset.sum_eq_zero fun j _ ↦ ?_
    by_cases hj : j.val = 0
    · rw [hj, Nat.sub_zero, hz (Nat.succ_pos _), map_zero]
    · rw [hz (Nat.pos_of_ne_zero hj), map_zero, LinearMap.zero_apply]

theorem exact_difference {a b : Co X} (ha : d a = 0) (hb : d b = 0) (i : ℕ) :
    ∃ u, (difference i).four a b a b = d u := by
  have hz : pair.D (a ⊗ₜ[F] b) = 0 := by
    change d a ⊗ₜ[F] b + a ⊗ₜ[F] d b = _
    simp [ha, hb]
  exact Op.coherent_exact difference coherent reduced i _ hz

end Cartan

/-- Cartan product formula for lower-index squares. -/
theorem sq_mul (i : ℕ) (x y : H X) :
    sq i (x * y) = ∑ j : Fin (i + 1), sq j.val x * sq (i - j.val) y := by
  have h := cl_zero_of_exact (Cartan.exact_difference x.d_val y.d_val i)
  rw [Cartan.difference_square, map_add, map_sum] at h
  rw [H.mul_def, sq_cl _ (cycle_cup x.d_val y.d_val), eq_of_sum_zero h]
  refine Finset.sum_congr rfl fun j _ ↦ ?_
  rw [sq_def, sq_def, H.cl_mul (cycle_cupI_square _ x.d_val) (cycle_cupI_square _ y.d_val)]

end TopologyByExample.CellLike
