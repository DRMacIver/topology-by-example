/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Columns

/-!
# Adjoining a unit vector to a frame

Take the tautological nonzero vector on the sphere of a frame
complement and normalize it in the Hermitian form. Inserting it as
the new first column preserves orthonormality and equivariance.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open Matrix

variable {G : Type} [Group G] {X Y Z : Base G}

namespace Columns

variable {χ : G →* Circle} {j n : ℕ} (C : Columns X χ j n)

/-- Squared Hermitian length of a coordinate vector. -/
def square (v : Vec n) := ∑ i, ‖v i‖ ^ 2

theorem square_pos {v : Vec n} (h : v ≠ 0) : 0 < square v := by
  obtain ⟨i,hi⟩ := Function.ne_iff.mp h
  exact Finset.sum_pos' (fun _ _ ↦ sq_nonneg _) ⟨i,Finset.mem_univ _,
    pow_pos (norm_pos_iff.mpr hi) _⟩

theorem continuous_square : Continuous (square (n := n)) :=
  continuous_finsetSum _ fun i _ ↦ (continuous_apply i).norm.pow 2

theorem dot_square (v : Vec n) : star v ⬝ᵥ v = (square v : ℂ) := by
  simp [dotProduct, square, Complex.conj_mul']

/-- Normalize with respect to the Hermitian form. -/
def unitVector (v : Vec n) := (Real.sqrt (square v) : ℂ)⁻¹ • v

theorem unitVector_norm {v : Vec n} (h : v ≠ 0) :
    star (unitVector v) ⬝ᵥ unitVector v = 1 := by
  have hp := square_pos h
  rw [unitVector, star_smul, smul_dotProduct, dotProduct_smul, dot_square]
  simp only [Complex.star_def, map_inv₀, Complex.conj_ofReal, smul_eq_mul, ← mul_assoc,
    ← sq, inv_pow, ← Complex.ofReal_pow, Real.sq_sqrt hp.le]
  exact inv_mul_cancel₀ (Complex.ofReal_ne_zero.mpr hp.ne')

theorem unitVector_scalar (v : Vec n) (z : Circle) :
    unitVector ((z : ℂ) • v) = (z : ℂ) • unitVector v := by
  have e : square ((z : ℂ) • v) = square v := by simp [square]
  rw [unitVector, unitVector, e, smul_comm]

theorem continuous_unitVector {Y : Type} [TopologicalSpace Y] {v : Y → Vec n}
    (hc : Continuous v) (hn : ∀ y, v y ≠ 0) : Continuous (fun y ↦ unitVector (v y)) := by
  refine (Complex.continuous_ofReal.comp (continuous_square.comp hc).sqrt).inv₀
    (fun y ↦ ?_) |>.smul hc
  exact Complex.ofReal_ne_zero.mpr (Real.sqrt_pos.mpr (square_pos (hn y))).ne'

/-- The tautological point of the complementary sphere. -/
def point (w : C.frame.S) : Vec n := w.val.val.2

theorem point_ne (w : C.frame.S) : C.point w ≠ 0 := by
  have h : ‖C.point w‖ = 1 := w.property
  exact norm_ne_zero_iff.mp (h.trans_ne one_ne_zero)

theorem orthogonal_next (w : C.frame.S) (i : Fin j) :
    star (C.u (C.frame.proj w) i) ⬝ᵥ unitVector (C.point w) = 0 := by
  have h : C.frame.p (C.frame.proj w) (C.point w) = 0 := w.val.property.1
  rw [unitVector, dotProduct_smul, C.perpendicular h, smul_zero]

/-- Prepend the normalized point of the sphere bundle as an extra column. -/
def next : Columns C.frame.S χ j.succ n where
  u w := Fin.cons (unitVector (C.point w)) (C.u (C.frame.proj w))
  cont k := by
    cases k using Fin.cases with
    | zero =>
      simp only [Fin.cons_zero]
      exact continuous_unitVector (continuous_subtypeVal.comp continuous_subtypeVal).snd C.point_ne
    | succ i =>
      simp only [Fin.cons_succ]
      exact (C.cont i).comp C.frame.proj.cont
  equiv g w k := by
    cases k using Fin.cases with
    | zero => exact unitVector_scalar (C.point w) (χ g)
    | succ i =>
      simp only [Fin.cons_succ]
      exact C.equiv g _ i
  gram w i k := by
    cases i using Fin.cases <;> cases k using Fin.cases
    · simpa only [Fin.cons_zero, ite_true] using unitVector_norm (C.point_ne w)
    · simp only [Fin.cons_zero, Fin.cons_succ, Ne.symm (Fin.succ_ne_zero _), ite_false]
      rw [star_dotProduct, C.orthogonal_next, star_zero]
    · simp only [Fin.cons_zero, Fin.cons_succ, Fin.succ_ne_zero, ite_false, C.orthogonal_next]
    · simp only [Fin.cons_succ, Fin.succ_inj, C.gram]

end Columns

end TopologyByExample.MaltsevCompact.K
