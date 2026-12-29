/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Periodic.Contraction
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.Analysis.Normed.Module.Normalize
import Mathlib.Tactic

/-!
# The cyclic action and the normalized map

The generator negates the first coordinate and multiplies the second
by a primitive cube root of unity. The product with a conjugate in the
middle intertwines this action. Normalizing in the maximum norm gives
a map on the boundary of the complex bidisc.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace Topology
open scoped ComplexConjugate

namespace TopologyByExample.OpenProblems.Resolved.Periodic

open Complex NormedSpace

/-- A primitive cube root of unity. -/
def root : ℂ := exp (2 * Real.pi * I / 3)

theorem prim : IsPrimitiveRoot root 3 := by
  simpa [root] using isPrimitiveRoot_exp 3 (by decide)

theorem norm_root : ‖root‖ = 1 := prim.norm'_eq_one (by decide)

theorem root_conj : root * conj root = 1 := by rw [Complex.mul_conj', norm_root]; simp

theorem conj_sq : (conj root) ^ 2 = root := by
  calc
    _ = root ^ 3 * (conj root) ^ 2 := by rw [prim.pow_eq_one, one_mul]
    _ = root * (root * conj root) ^ 2 := by ring
    _ = _ := by rw [root_conj]; ring

/-- The linear generator on the two complex coordinates. -/
def rotate (x : Pair) : Pair := (-x.1, root * x.2)

theorem norm_rotate (x : Pair) : ‖rotate x‖ = ‖x‖ := by
  simp [rotate, Prod.norm_def, norm_root]

private theorem product_rotate (x y z : Pair) :
    mul (mul (rotate x) (adj (rotate y))) (rotate z) = rotate (mul (mul x (adj y)) z) := by
  have e : mul (rotate x) (adj (rotate y)) =
      ((mul x (adj y)).1, -root * (mul x (adj y)).2) := by
    apply Prod.ext
    · simp only [mul, rotate, adj, map_neg, map_mul]
      linear_combination x.2 * conj y.2 * root_conj
    simp only [mul, rotate, adj, map_neg]
    ring
  rw [e]
  generalize mul x (adj y) = a
  apply Prod.ext
  · simp only [mul, rotate, map_mul]
    linear_combination a.2 * conj z.2 * root_conj
  simp only [mul, rotate, map_neg]
  ring

theorem triple_rotate (x : Pair) : triple (rotate x) = rotate (triple x) := by
  have ha : cube (rotate x) = rotate (cube x) := by
    simp [cube, rotate]
    ring
  have hb : square (rotate x) = rotate (square x) := by
    simp [square, rotate, mul_pow, conj_sq]
  unfold triple
  rw [ha, hb, product_rotate]

/-- The boundary of the complex bidisc. -/
abbrev Shell := ↥(Metric.sphere (0 : Pair) 1)

theorem shell_norm (x : Shell) : ‖x.val‖ = 1 := by
  simp

theorem shell_ne (x : Shell) : x.val ≠ 0 := norm_ne_zero_iff.mp ((shell_norm x).symm ▸ one_ne_zero)

/-- Rotation on the boundary. -/
def generator (x : Shell) : Shell :=
  ⟨rotate x.val, by simp [norm_rotate]⟩

theorem generator_continuous : Continuous generator := by unfold generator rotate; fun_prop

theorem generator_six (x : Shell) : generator^[6] x = x := by
  have hr : root ^ 6 = 1 := by rw [show 6 = 3 * 2 from rfl, pow_mul, prim.pow_eq_one, one_pow]
  apply Subtype.ext
  change rotate (rotate (rotate (rotate (rotate (rotate x.val))))) = x.val
  apply Prod.ext
  · simp [rotate]
  simp only [rotate]
  linear_combination x.val.2 * hr

theorem generator_free (x : Shell) : generator x ≠ x := by
  intro h
  have e : rotate x.val = x.val := congrArg Subtype.val h
  apply shell_ne x
  apply Prod.ext
  · have he : -x.val.1 = x.val.1 := congrArg Prod.fst e
    change x.val.1 = 0
    linear_combination -he / 2
  have he : root * x.val.2 = x.val.2 := congrArg Prod.snd e
  have hr : (root - 1) * x.val.2 = 0 := by rw [sub_mul, he, one_mul, sub_self]
  exact (mul_eq_zero.mp hr).resolve_left (sub_ne_zero.mpr (prim.ne_one (by decide)))

theorem normalize_rotate (x : Pair) : normalize (rotate x) = rotate (normalize x) := by
  rw [NormedSpace.normalize, NormedSpace.normalize, norm_rotate]
  simp [rotate, Complex.real_smul, mul_left_comm]

end TopologyByExample.OpenProblems.Resolved.Periodic
