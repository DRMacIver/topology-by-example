/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Quaternion
public import Mathlib.Analysis.InnerProductSpace.ProdL2
import Mathlib.Topology.Algebra.Module.FiniteDimensionBilinear
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FinCases

/-!
# Real octonions and Cayley frames

Give a pair of quaternions the sum inner product and the Cayley–Dickson
multiplication. Three orthogonal imaginary units with the third perpendicular
to the product of the first two determine eight vectors in a prescribed order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped Quaternion InnerProductSpace

namespace TopologyByExample.CWOct

/-- The Euclidean space underlying the real octonions. -/
abbrev O := WithLp 2 (ℍ × ℍ)

theorem finrank : Module.finrank ℝ O = 8 := by
  rw [(WithLp.linearEquiv 2 ℝ (ℍ × ℍ)).finrank_eq, Module.finrank_prod,
    Quaternion.finrank_eq_four]

/-- The multiplicative unit. -/
def e : O := WithLp.toLp 2 (1, 0)

theorem norm_e : ‖e‖ = 1 := by rw [e, WithLp.norm_toLp_fst, norm_one]

/-- The Cayley–Dickson multiplication, with the second coordinate on the right. -/
def mul (x y : O) : O :=
  WithLp.toLp 2 (x.fst * y.fst - star y.snd * x.snd, y.snd * x.fst + x.snd * star y.fst)

theorem coord {x y : O} (h : x.fst = y.fst) (k : x.snd = y.snd) : x = y :=
  (WithLp.ofLp_injective 2) (Prod.ext h k)

theorem e_mul (x : O) : mul e x = x := by
  apply coord <;>
    simp only [mul, e, WithLp.toLp_fst, WithLp.toLp_snd, one_mul, mul_one, zero_mul,
      mul_zero, add_zero, sub_zero]

theorem mul_e (x : O) : mul x e = x := by
  apply coord <;>
    simp only [mul, e, WithLp.toLp_fst, WithLp.toLp_snd, star_zero, star_one, mul_one,
      zero_mul, zero_add, sub_zero]

theorem add_mul (x y z : O) : mul (x + y) z = mul x z + mul y z := by
  apply coord <;>
    simp only [mul, WithLp.toLp_fst, WithLp.toLp_snd, WithLp.add_fst, WithLp.add_snd,
      _root_.add_mul, _root_.mul_add] <;> abel

theorem mul_add (x y z : O) : mul x (y + z) = mul x y + mul x z := by
  apply coord <;>
    simp only [mul, WithLp.toLp_fst, WithLp.toLp_snd, WithLp.add_fst, WithLp.add_snd,
      star_add, _root_.add_mul, _root_.mul_add] <;> abel

/-- Multiplication as a real bilinear map. -/
def mulB : O →ₗ[ℝ] O →ₗ[ℝ] O := by
  refine LinearMap.mk₂ ℝ mul add_mul ?_ mul_add ?_ <;>
    intro c x y <;> apply coord <;>
    simp only [mul, WithLp.toLp_fst, WithLp.toLp_snd, WithLp.smul_fst, WithLp.smul_snd,
      Quaternion.star_smul, smul_mul_assoc, mul_smul_comm, smul_sub, smul_add]

theorem neg_mul (x y : O) : mul (-x) y = -mul x y := map_neg (mulB.flip y) x

theorem mul_neg (x y : O) : mul x (-y) = -mul x y := map_neg (mulB x) y

theorem continuous_mul : Continuous (fun p : O × O ↦ mul p.1 p.2) :=
  (mulB.toContinuousBilinearMap.continuous.comp continuous_fst).clm_apply continuous_snd

/-- A Cayley frame is an orthonormal imaginary triple whose third member
is perpendicular to the product of the first two. -/
structure Frame (i j k : O) : Prop where
  ei : ⟪e, i⟫_ℝ = 0
  ej : ⟪e, j⟫_ℝ = 0
  ek : ⟪e, k⟫_ℝ = 0
  ij : ⟪i, j⟫_ℝ = 0
  ik : ⟪i, k⟫_ℝ = 0
  jk : ⟪j, k⟫_ℝ = 0
  ijk : ⟪mul i j, k⟫_ℝ = 0
  ni : ‖i‖ = 1
  nj : ‖j‖ = 1
  nk : ‖k‖ = 1

/-- The ordered eight vectors determined by a triple. -/
def basisVec (i j k : O) : Fin 8 → O
  | 0 => e
  | 1 => i
  | 2 => j
  | 3 => mul i j
  | 4 => k
  | 5 => mul i k
  | 6 => mul j k
  | 7 => mul (mul i j) k

theorem continuous_basisVec (n : Fin 8) :
    Continuous (fun p : O × O × O ↦ basisVec p.1 p.2.1 p.2.2 n) := by
  have c : ∀ f g : O × O × O → O, Continuous f → Continuous g →
      Continuous (fun p ↦ mul (f p) (g p)) := fun _ _ h k ↦ continuous_mul.comp (h.prodMk k)
  fin_cases n <;> simp only [basisVec] <;>
    repeat' first | apply c | fun_prop

/-- First quaternion unit of the reference frame. -/
def refI : O := WithLp.toLp 2 (⟨0, 1, 0, 0⟩, 0)

/-- Second quaternion unit of the reference frame. -/
def refJ : O := WithLp.toLp 2 (⟨0, 0, 1, 0⟩, 0)

/-- The new imaginary unit in the Cayley–Dickson construction. -/
def refK : O := WithLp.toLp 2 (0, 1)

theorem refFrame : Frame refI refJ refK := by
  constructor <;>
    norm_num [refI, refJ, refK, e, mul, Quaternion.inner_def] <;>
    rw [norm_eq_sqrt_real_inner, Quaternion.inner_def] <;> norm_num

end TopologyByExample.CWOct
