/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Basic
public import Mathlib.Tactic.FinCases

/-!
# A one-parameter extension by fractional linear transformations

On complex numbers the generator is u ↦ x + t u / (u - z). After clearing scalars,
its forward and backward matrices have rank one at t = 0. We track the last column of a
word as two polynomials up to rescaling, so the special value controls all but finitely
many parameters for each inequality required.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

open Matrix Polynomial

/-- The forward polynomial matrix. -/
def forward (x z t : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  !![x + t, -(x * z); 1, -z]

/-- A polynomial representative of the inverse. -/
def backward (x z t : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  !![z, -(z * x); 1, -(x + t)]

/-- The unit with the prescribed forward matrix. -/
def pair (x z t : ℂ) (h : z * t ≠ 0) : (Matrix (Fin 2) (Fin 2) ℂ)ˣ where
  val := forward x z t
  inv := (z * t)⁻¹ • backward x z t
  val_inv := by
    have hz := left_ne_zero_of_mul h
    have ht := right_ne_zero_of_mul h
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [forward, backward, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring
  inv_val := by
    have hz := left_ne_zero_of_mul h
    have ht := right_ne_zero_of_mul h
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [forward, backward, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

/-- A signed generator family, with the parameter allowed to be zero for convenience. -/
def gen (x z : Plane) (d : Label × Label) (t : ℂ) : Motion :=
  (fun i ↦ if h : z i * t ≠ 0 then pair (x i) (z i) t h else 1, d)

/-- Choose the forward or backward letter. -/
def letter (x z : Plane) (d : Label × Label) (s : Bool) (t : ℂ) : Motion :=
  if s then gen x z d t else (gen x z d t)⁻¹

theorem letter_cancel (x z : Plane) (d : Label × Label) (s : Bool) (t : ℂ) :
    letter x z d s t * letter x z d (!s) t = 1 := by
  cases s <;> simp [letter]

theorem pt_gen {x z : Plane} {d : Label × Label} {t : ℂ} (hz : ∀ i, z i ≠ 0)
    (ht : t ≠ 0) : pt (gen x z d t) = x := by
  funext i
  simp [pt, act, frac, num, den, gen, pair, forward, hz i, ht]

/-- The projective image at zero of the last column of a family of matrices.
It is represented by polynomials up to nonzero scalar multiples at nonzero parameters. -/
def Ray (a : ℂ → Motion) (i : Bool) (y : ℂ) : Prop :=
  ∃ p q : ℂ[X], q.eval 0 ≠ 0 ∧ p.eval 0 = y * q.eval 0 ∧
    ∀ t : ℂ, t ≠ 0 → ∃ r : ℂ, r ≠ 0 ∧
      p.eval t = num (a t) i 0 * r ∧ q.eval t = den (a t) i 0 * r

theorem Ray.const (g : Motion) (i : Bool) (h : den g i 0 ≠ 0) :
    Ray (fun _ ↦ g) i (frac g i 0) :=
  ⟨C (num g i 0), C (den g i 0), by simpa using h, by simp [frac, h],
    fun _ _ ↦ ⟨1, one_ne_zero, by simp, by simp⟩⟩

theorem Ray.old {a : ℂ → Motion} {i : Bool} {y : ℂ} (h : Ray a i y) (g : Motion)
    (hd : den g i y ≠ 0) : Ray (fun t ↦ g * a t) i (frac g i y) := by
  obtain ⟨p, q, hq, hp, hval⟩ := h
  let m := (g.1 i).val
  let p' := C (m 0 0) * p + C (m 0 1) * q
  let q' := C (m 1 0) * p + C (m 1 1) * q
  have hq' : q'.eval 0 = den g i y * q.eval 0 := by
    simp [q', den, hp, m]
    ring
  refine ⟨p', q', hq' ▸ ?_, ?_, ?_⟩
  · exact mul_ne_zero hd hq
  · rw [hq', frac, ← mul_assoc, div_mul_cancel₀ _ hd]
    simp [p', hp, num, m]
    ring
  · intro t ht
    obtain ⟨r, hr, hp', hq''⟩ := hval t ht
    refine ⟨r, hr, ?_, ?_⟩ <;>
      simp [p', q', hp', hq'', num, den, m, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

/-- The attracting coordinate of a letter. Its exceptional input is the attracting
coordinate of the opposite letter. -/
def target (x z : Plane) (s : Bool) : Plane := if s then x else z

theorem Ray.letter {a : ℂ → Motion} {i : Bool} {y : ℂ} (h : Ray a i y)
    {x z : Plane} (d : Label × Label) (s : Bool) (hz : z i ≠ 0)
    (hy : y ≠ target x z (!s) i) :
    Ray (fun t ↦ TbeOp2656.letter x z d s t * a t) i (target x z s i) := by
  obtain ⟨p, q, hq, hp, hval⟩ := h
  cases s
  · change y ≠ x i at hy
    refine ⟨C (z i) * p - C (z i * x i) * q, p - (C (x i) + X) * q, ?_, ?_, ?_⟩
    · simpa [hp, sub_mul] using mul_ne_zero (sub_ne_zero.mpr hy) hq
    · simp [target]
      ring
    · intro t ht
      obtain ⟨r, hr, hp', hq'⟩ := hval t ht
      refine ⟨z i * t * r, mul_ne_zero (mul_ne_zero hz ht) hr, ?_, ?_⟩ <;>
        simp [TbeOp2656.letter, gen, hz, ht, pair, backward, num, den, Matrix.mul_apply,
          Fin.sum_univ_two, hp', hq'] <;> field_simp <;> ring
  · change y ≠ z i at hy
    refine ⟨(C (x i) + X) * p - C (x i * z i) * q, p - C (z i) * q, ?_, ?_, ?_⟩
    · simpa [hp, sub_mul] using mul_ne_zero (sub_ne_zero.mpr hy) hq
    · simp [target]
      ring
    · intro t ht
      obtain ⟨r, hr, hp', hq'⟩ := hval t ht
      refine ⟨r, hr, ?_, ?_⟩ <;>
        simp [TbeOp2656.letter, gen, hz, ht, pair, forward, num, den, Matrix.mul_apply,
          Fin.sum_univ_two, hp', hq'] <;> ring

theorem Ray.avoid {a : ℂ → Motion} {i : Bool} {y b : ℂ} (h : Ray a i y) (hne : y ≠ b) :
    ∀ᶠ t in cofinite, den (a t) i 0 ≠ 0 ∧ frac (a t) i 0 ≠ b := by
  obtain ⟨p, q, hq, hp, hval⟩ := h
  have hd : (p - C b * q).eval 0 ≠ 0 := by
    simpa [hp, sub_mul] using mul_ne_zero (sub_ne_zero.mpr hne) hq
  filter_upwards [eventually_cofinite_ne 0, avoid_poly q hq, avoid_poly _ hd] with t ht hq' hp'
  obtain ⟨r, -, hrp, hrq⟩ := hval t ht
  have hden := left_ne_zero_of_mul (hrq ▸ hq' : den (a t) i 0 * r ≠ 0)
  refine ⟨hden, fun he ↦ hp' ?_⟩
  rw [eval_sub, eval_mul, eval_C, hrp, hrq, (div_eq_iff hden).mp he, mul_assoc, sub_self]

end TopologyByExample.OpenProblems.Solutions.TbeOp2656
