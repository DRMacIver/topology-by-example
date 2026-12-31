/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.CStarAlgebra.Matrix
public import Mathlib.Algebra.Lie.Killing
import Mathlib.LinearAlgebra.QuadraticForm.Basic
import Mathlib.LinearAlgebra.Trace

/-!
# The Killing form of a Lie algebra of skew-Hermitian matrices

In a faithful representation with `B* = -B`, the real part of the trace of `B* * C` is an
inner product on the Lie algebra for which all maps `ad X` are skew. Hence the trace of `ad X ^ 2`
is negative unless `ad X = 0`, and the Killing form is nondegenerate if the centre of the Lie
algebra is trivial.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Codex (OpenAI's AI model) adapted it under the direction of David R. MacIver.
-/

public section

open Set Function Filter Topology Module

namespace TopologyByExample.SevenSphere

section Skew

variable {V : Type*} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V]

/-- A map that is skew for an inner product and whose square has nonnegative trace is zero. -/
theorem eq_zero_of_skew {q : LinearMap.BilinForm ℝ V} (hs : ∀ x y, q x y = q y x)
    (hp : ∀ x, x ≠ 0 → 0 < q x x) {T : V →ₗ[ℝ] V} (hT : ∀ x y, q (T x) y = -q x (T y))
    (h0 : 0 ≤ LinearMap.trace ℝ V (T ∘ₗ T)) : T = 0 := by
  classical
  obtain ⟨b, hb⟩ := LinearMap.BilinForm.exists_orthogonal_basis (B := q) ⟨fun x y ↦ hs x y⟩
  have hpos (i) : 0 < q (b i) (b i) := hp _ (b.ne_zero i)
  have hrep (v : V) (i) : b.repr v i = q (b i) v / q (b i) (b i) := by
    rw [eq_div_iff (hpos i).ne']
    conv_rhs => rw [← b.sum_repr v]
    rw [map_sum, Finset.sum_eq_single i, map_smul, smul_eq_mul]
    · intro j _ hj
      rw [map_smul, smul_eq_mul]
      have h : q (b i) (b j) = 0 := hb hj.symm
      rw [h, mul_zero]
    · exact fun h ↦ absurd (Finset.mem_univ i) h
  have hnn (x : V) : 0 ≤ q x x := by
    by_cases hx : x = 0
    · rw [hx, map_zero]
    · exact (hp x hx).le
  have htr : LinearMap.trace ℝ V (T ∘ₗ T) = -∑ i, q (T (b i)) (T (b i)) / q (b i) (b i) := by
    rw [LinearMap.trace_eq_matrix_trace ℝ b, Matrix.trace, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    rw [Matrix.diag_apply, LinearMap.toMatrix_apply, hrep, LinearMap.comp_apply, ← neg_div,
      hT, neg_neg]
  have hterm (i) : 0 ≤ q (T (b i)) (T (b i)) / q (b i) (b i) := div_nonneg (hnn _) (hpos i).le
  have hsum : ∑ i, q (T (b i)) (T (b i)) / q (b i) (b i) = 0 :=
    le_antisymm (by linarith) (Finset.sum_nonneg fun i _ ↦ hterm i)
  refine b.ext fun i ↦ ?_
  have h := (Finset.sum_eq_zero_iff_of_nonneg fun i _ ↦ hterm i).1 hsum i (Finset.mem_univ i)
  by_contra hne
  exact (div_pos (hp _ hne) (hpos i)).ne' h

end Skew

variable {L : Type*} [LieRing L] [LieAlgebra ℝ L]
    {ι : Type} [Fintype ι] (D : L →ₗ[ℝ] Matrix ι ι ℂ)

/-- The inner product defined by the trace. -/
noncomputable def form : LinearMap.BilinForm ℝ L :=
  LinearMap.mk₂ ℝ (fun X Y ↦ -(Matrix.trace (D X * D Y)).re)
    (fun X Y Z ↦ by rw [map_add, add_mul, Matrix.trace_add, Complex.add_re, neg_add])
    (fun c X Y ↦ by
      rw [map_smul, smul_mul_assoc, Matrix.trace_smul, Complex.smul_re, smul_neg])
    (fun X Y Z ↦ by rw [map_add, mul_add, Matrix.trace_add, Complex.add_re, neg_add])
    (fun c X Y ↦ by
      rw [map_smul, mul_smul_comm, Matrix.trace_smul, Complex.smul_re, smul_neg])

theorem form_apply (X Y : L) :
    form D X Y = -(Matrix.trace (D X * D Y)).re := (rfl)

/-- The Killing form is nondegenerate if the centre is trivial. -/
theorem killingForm_nondegenerate [FiniteDimensional ℝ L] (hi : Injective D)
    (hu : ∀ x, star (D x) = -D x)
    (hbracket : ∀ x y, D ⁅x, y⁆ = D x * D y - D y * D x)
    (hc : ∀ X : L, (∀ Y : L, ⁅Y, X⁆ = 0) → X = 0) :
    (killingForm ℝ L).Nondegenerate := by
  classical
  refine (LieModule.traceForm_isSymm ℝ L L).isRefl.nondegenerate_iff_separatingLeft.2
    fun X hX ↦ hc X fun Y ↦ ?_
  have h : LieAlgebra.ad ℝ L X = 0 := by
    refine eq_zero_of_skew (q := form D) (fun Y Z ↦ ?_) (fun Y hY ↦ ?_) (fun Y Z ↦ ?_)
      (hX X).ge
    · rw [form_apply, form_apply, Matrix.trace_mul_comm]
    · have h1 : D Y ≠ 0 := fun h ↦ hY (hi (h.trans D.map_zero.symm))
      set B := D Y
      have h2 : -(B * B) = star B * B := by rw [show star B = -B from hu Y, neg_mul]
      rw [form_apply, ← Complex.neg_re, ← Matrix.trace_neg, h2]
      have h3 : (Matrix.trace (star B * B)).re = ∑ i, ∑ j, Complex.normSq (B j i) := by
        rw [Matrix.trace, Complex.re_sum]
        refine Finset.sum_congr rfl fun i _ ↦ ?_
        rw [Matrix.diag_apply, Matrix.mul_apply, Complex.re_sum]
        refine Finset.sum_congr rfl fun j _ ↦ ?_
        rw [Matrix.star_apply, Complex.star_def, ← Complex.normSq_eq_conj_mul_self,
          Complex.ofReal_re]
      rw [h3]
      by_contra! hle
      have hnn (i) : 0 ≤ ∑ j, Complex.normSq (B j i) :=
        Finset.sum_nonneg fun j _ ↦ Complex.normSq_nonneg _
      have h4 := le_antisymm hle (Finset.sum_nonneg fun i _ ↦ hnn i)
      refine h1 (Matrix.ext fun j i ↦ ?_)
      have h5 := (Finset.sum_eq_zero_iff_of_nonneg fun i _ ↦ hnn i).1 h4 i (Finset.mem_univ i)
      exact Complex.normSq_eq_zero.1 ((Finset.sum_eq_zero_iff_of_nonneg
        fun j _ ↦ Complex.normSq_nonneg _).1 h5 j (Finset.mem_univ j))
    · rw [LieAlgebra.ad_apply, LieAlgebra.ad_apply, form_apply, form_apply, hbracket,
        hbracket, ← Complex.neg_re, ← Complex.neg_re, ← Complex.neg_re, ← Matrix.trace_neg]
      set A := D X
      set B := D Y
      set C := D Z
      have h1 : Matrix.trace (A * B * C) = Matrix.trace (B * C * A) := by
        rw [Matrix.mul_assoc, Matrix.trace_mul_comm]
      congr 1
      rw [sub_mul, mul_sub, Matrix.trace_neg, Matrix.trace_sub, Matrix.trace_sub, h1, neg_neg,
        ← Matrix.mul_assoc, ← Matrix.mul_assoc]
      ring
  have h1 : ⁅X, Y⁆ = 0 := LinearMap.congr_fun h Y
  rw [← lie_skew, h1, neg_zero]

end TopologyByExample.SevenSphere
