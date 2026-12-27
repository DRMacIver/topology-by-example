/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.TreeShift
public import Mathlib.Analysis.InnerProductSpace.ProdL2
import Mathlib.Tactic.Abel

/-!
# Linear shears along edges of the tree of words

On the orthogonal sum of two copies of the vertex space, combine the
diagonal shift with an off-diagonal term supported on the edge through
the root. Opposite signs at the endpoints make each generator involutive.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open WithLp

namespace TopologyByExample.Banach.TreeShears

/-- Two copies of the vertex space, with the Hilbert sum norm. -/
abbrev K := WithLp 2 (H × H)

theorem eq_of_fst_snd {a b : K} (h : a.fst = b.fst) (k : a.snd = b.snd) : a = b :=
  (WithLp.ext_iff 2).mpr (Prod.ext h k)

/-- The first coordinate of a shear. -/
def step (i : ℕ) (x y : H) : H :=
  shift i x + y [] • e [] - y [i] • e [i]

theorem step_step (i : ℕ) (x y : H) :
    step i (step i x y) (shift i y) = x := by
  simp only [step, map_sub, map_add, map_smul, shift_shift, shift_e,
    shift_apply, turn_singleton, show turn i [] = [i] from rfl]
  abel

/-- The generator associated to the edge from the root to [i]. -/
def shear (i : ℕ) : K ≃ₗ[ℝ] K where
  toFun z := toLp 2 (step i z.fst z.snd, shift i z.snd)
  invFun z := toLp 2 (step i z.fst z.snd, shift i z.snd)
  left_inv z := eq_of_fst_snd (step_step i z.fst z.snd) (shift_shift i z.snd)
  right_inv z := eq_of_fst_snd (step_step i z.fst z.snd) (shift_shift i z.snd)
  map_add' z w := by
    apply eq_of_fst_snd
    · simp only [toLp_fst, add_fst, add_snd, step, map_add, lp.coeFn_add, Pi.add_apply, add_smul]
      abel
    · simp
  map_smul' a z := by
    apply eq_of_fst_snd
    · simp only [toLp_fst, smul_fst, smul_snd, step, map_smul, lp.coeFn_smul, Pi.smul_apply,
        smul_eq_mul, mul_smul, smul_add, smul_sub, RingHom.id_apply]
    · simp

theorem shear_fst (i : ℕ) (z : K) : (shear i z).fst = step i z.fst z.snd := rfl

theorem shear_snd (i : ℕ) (z : K) : (shear i z).snd = shift i z.snd := rfl

theorem shear_inv (i : ℕ) : (shear i)⁻¹ = shear i := rfl

theorem shear_mul_self (i : ℕ) : shear i * shear i = 1 := by
  exact inv_mul_cancel (shear i)

end TopologyByExample.Banach.TreeShears
