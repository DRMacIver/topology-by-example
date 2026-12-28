/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.InnerProductSpace.ProdL2
public import Mathlib.Analysis.InnerProductSpace.OfNorm
import Mathlib.Tactic.Module

/-!
# Complexification of real Hilbert spaces

The real Hilbert sum of two copies of a real Hilbert space carries a natural
complex action. The two cross terms in the squared norm cancel, so the
action is compatible with the norm. The parallelogram law gives the complex
inner product for the same norm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Banach

/-- The complexification of a real Hilbert space, with the Hilbert sum norm. -/
def HilbertComplexification (E : Type*) := WithLp 2 (E × E)

namespace HilbertComplexification

variable {E : Type*}

/-- A complex vector from its real and imaginary parts. -/
def mk (x y : E) : HilbertComplexification E := WithLp.toLp 2 (x, y)

/-- The real part of a vector. -/
def re (z : HilbertComplexification E) : E := WithLp.fst z

/-- The imaginary part of a vector. -/
def im (z : HilbertComplexification E) : E := WithLp.snd z

/-- Projection onto the real coordinate of a constructed vector. -/
@[simp] theorem re_mk (x y : E) : (mk x y).re = x := rfl
/-- Projection onto the imaginary coordinate of a constructed vector. -/
@[simp] theorem im_mk (x y : E) : (mk x y).im = y := rfl
/-- A vector is recovered from its coordinates. -/
@[simp] theorem mk_re_im (z : HilbertComplexification E) : mk z.re z.im = z := rfl

/-- Two vectors are equal when both coordinates agree. -/
@[ext]
theorem ext {z w : HilbertComplexification E} (hr : z.re = w.re) (hi : z.im = w.im) : z = w :=
  (mk_re_im z).symm.trans ((congrArg₂ mk hr hi).trans (mk_re_im w))

variable [NormedAddCommGroup E]

instance : NormedAddCommGroup (HilbertComplexification E) :=
  inferInstanceAs (NormedAddCommGroup (WithLp 2 (E × E)))

instance [CompleteSpace E] : CompleteSpace (HilbertComplexification E) :=
  inferInstanceAs (CompleteSpace (WithLp 2 (E × E)))

/-- Real parts add. -/
@[simp] theorem re_add (z w : HilbertComplexification E) : (z + w).re = z.re + w.re := rfl
/-- Imaginary parts add. -/
@[simp] theorem im_add (z w : HilbertComplexification E) : (z + w).im = z.im + w.im := rfl
/-- Real part of the zero vector. -/
@[simp] theorem re_zero : (0 : HilbertComplexification E).re = 0 := rfl
/-- Imaginary part of the zero vector. -/
@[simp] theorem im_zero : (0 : HilbertComplexification E).im = 0 := rfl

/-- The square of the norm is the sum of the squares of the two real norms. -/
theorem norm_sq (z : HilbertComplexification E) : ‖z‖ ^ 2 = ‖z.re‖ ^ 2 + ‖z.im‖ ^ 2 :=
  WithLp.prod_norm_sq_eq_of_L2 z

/-- The real part is continuous. -/
@[fun_prop]
theorem continuous_re : Continuous (re (E := E)) := WithLp.continuous_fst ..

/-- The imaginary part is continuous. -/
@[fun_prop]
theorem continuous_im : Continuous (im (E := E)) := WithLp.continuous_snd ..

/-- Continuous components give a continuous map into the complexification. -/
@[fun_prop]
theorem continuous_mk {X : Type*} [TopologicalSpace X] {f g : X → E}
    (hf : Continuous f) (hg : Continuous g) : Continuous fun x ↦ mk (f x) (g x) :=
  (WithLp.prod_continuous_toLp ..).comp (hf.prodMk hg)

variable [InnerProductSpace ℝ E]

instance : SMul ℂ (HilbertComplexification E) where
  smul c z := mk (c.re • z.re - c.im • z.im) (c.im • z.re + c.re • z.im)

/-- Real part of a complex scalar multiple. -/
theorem re_smul (c : ℂ) (z : HilbertComplexification E) :
    (c • z).re = c.re • z.re - c.im • z.im := rfl

/-- Imaginary part of a complex scalar multiple. -/
theorem im_smul (c : ℂ) (z : HilbertComplexification E) :
    (c • z).im = c.im • z.re + c.re • z.im := rfl

instance : Module ℂ (HilbertComplexification E) where
  one_smul z := by ext <;> simp [re_smul, im_smul]
  mul_smul c d z := by
    ext <;> simp only [re_smul, im_smul, Complex.mul_re, Complex.mul_im] <;> module
  smul_zero c := by ext <;> simp [re_smul, im_smul]
  smul_add c z w := by ext <;> simp only [re_smul, im_smul, re_add, im_add] <;> module
  add_smul c d z := by
    ext <;> simp only [re_smul, im_smul, Complex.add_re, Complex.add_im, re_add, im_add] <;> module
  zero_smul z := by ext <;> simp [re_smul, im_smul]

instance : NormedSpace ℂ (HilbertComplexification E) where
  norm_smul_le c z := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [norm_sq, re_smul, im_smul, norm_sub_sq_real, norm_add_sq_real, mul_pow, norm_sq,
      Complex.sq_norm, Complex.normSq_apply]
    simp only [real_inner_smul_left, real_inner_smul_right, norm_smul, Real.norm_eq_abs,
      mul_pow, sq_abs]
    exact le_of_eq (by ring)

instance : InnerProductSpace ℂ (HilbertComplexification E) :=
  InnerProductSpace.ofNorm ℂ (E := HilbertComplexification E)
    (fun z w ↦ parallelogram_law_with_norm_mul ℝ (E := WithLp 2 (E × E)) z w)

end HilbertComplexification
end TopologyByExample.Banach
