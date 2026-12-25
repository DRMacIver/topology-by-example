/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SphChart
public import Mathlib.Analysis.CStarAlgebra.Matrix
public import Mathlib.Algebra.Lie.Killing
import Mathlib.LinearAlgebra.QuadraticForm.Basic
import Mathlib.LinearAlgebra.Trace
import Mathlib.Analysis.Calculus.Deriv.Star

/-!
# The Killing form of a compact group with trivial centre

Let `σ` be a faithful unitary representation of a group `K`. The differential `B` of `σ` along a
one-parameter subgroup satisfies `B* = -B`, so that the real part of the trace of `B* * C` is an
inner product on the Lie algebra for which all maps `ad X` are skew. Hence the trace of `ad X ^ 2`
is negative unless `ad X = 0`, and the Killing form is nondegenerate if the centre of the Lie
algebra is trivial.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology Module
open TopologyByExample.OpenProblems.Solutions.TbeOp0322
open TopologyByExample.OpenProblems.Resolved.LieGroups
open scoped Matrix.Norms.L2Operator

namespace TopologyByExample.OpenProblems.Resolved.SevenSphere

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

variable {K : Type} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [T2Space K]
  {L : EscapeLength K} {D : Flat.Control L} {ι : Type} [Fintype ι] [DecidableEq ι]
  {σ : K →* Matrix ι ι ℂ}

omit [IsTopologicalGroup K] [T2Space K] in
/-- The differentials of a unitary representation are skew-adjoint. -/
theorem star_diff (hσ : Continuous σ) (hu : ∀ x, star (σ x) = σ x⁻¹) (X : Lie D) :
    star (Lie.diff hσ X) = -Lie.diff hσ X := by
  have h1 := (Lie.hasDerivAt_rep hσ X).star
  have h2 : HasDerivAt (fun t : ℝ ↦ σ (X (-t))) (-Lie.diff hσ X) 0 := by
    have h3 : HasDerivAt (fun t ↦ σ (X t)) (Lie.diff hσ X) (-0) := by
      rw [neg_zero]
      exact Lie.hasDerivAt_rep hσ X
    have h5 := h3.scomp 0 (hasDerivAt_neg (0 : ℝ))
    rw [neg_smul, one_smul] at h5
    exact h5
  refine h1.unique (h2.congr_of_eventuallyEq (Eventually.of_forall fun t ↦ ?_))
  change star (σ (X t)) = σ (X (-t))
  rw [hu, OneParam.map_neg X]

/-- The inner product defined by the trace. -/
noncomputable def form (hσ : Continuous σ) : LinearMap.BilinForm ℝ (Lie D) :=
  LinearMap.mk₂ ℝ (fun X Y ↦ -(Matrix.trace (Lie.diff hσ X * Lie.diff hσ Y)).re)
    (fun X Y Z ↦ by rw [Lie.diff_add, add_mul, Matrix.trace_add, Complex.add_re, neg_add])
    (fun c X Y ↦ by
      rw [Lie.diff_smul, smul_mul_assoc, Matrix.trace_smul, Complex.smul_re, smul_neg])
    (fun X Y Z ↦ by rw [Lie.diff_add, mul_add, Matrix.trace_add, Complex.add_re, neg_add])
    (fun c X Y ↦ by
      rw [Lie.diff_smul, mul_smul_comm, Matrix.trace_smul, Complex.smul_re, smul_neg])

theorem form_apply (hσ : Continuous σ) (X Y : Lie D) :
    form hσ X Y = -(Matrix.trace (Lie.diff hσ X * Lie.diff hσ Y)).re := (rfl)

/-- The Killing form is nondegenerate if the centre is trivial. -/
theorem killingForm_nondegenerate (hσ : Continuous σ) (hi : Injective σ)
    (hu : ∀ x, star (σ x) = σ x⁻¹)
    (hc : ∀ X : Lie D, (∀ Y : Lie D, ⁅Y, X⁆ = 0) → X = 0) :
    (killingForm ℝ (Lie D)).Nondegenerate := by
  refine (LieModule.traceForm_isSymm ℝ (Lie D) (Lie D)).isRefl.nondegenerate_iff_separatingLeft.2
    fun X hX ↦ hc X fun Y ↦ ?_
  have h : LieAlgebra.ad ℝ (Lie D) X = 0 := by
    refine eq_zero_of_skew (q := form hσ) (fun Y Z ↦ ?_) (fun Y hY ↦ ?_) (fun Y Z ↦ ?_)
      (hX X).ge
    · rw [form_apply, form_apply, Matrix.trace_mul_comm]
    · have h1 : Lie.diff hσ Y ≠ 0 := fun h ↦ hY (diff_injective hσ hi (by
        rw [h]
        exact ((Lie.diffL (D := D) hσ).map_zero).symm))
      set B := Lie.diff hσ Y with hB
      have h2 : -(B * B) = star B * B := by rw [star_diff hσ hu Y, neg_mul]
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
    · rw [LieAlgebra.ad_apply, LieAlgebra.ad_apply, form_apply, form_apply, Lie.diff_bracket,
        Lie.diff_bracket, ← Complex.neg_re, ← Complex.neg_re, ← Complex.neg_re, ← Matrix.trace_neg]
      set A := Lie.diff hσ X
      set B := Lie.diff hσ Y
      set C := Lie.diff hσ Z
      have h1 : Matrix.trace (A * B * C) = Matrix.trace (B * C * A) := by
        rw [Matrix.mul_assoc, Matrix.trace_mul_comm]
      congr 1
      rw [sub_mul, mul_sub, Matrix.trace_neg, Matrix.trace_sub, Matrix.trace_sub, h1, neg_neg,
        ← Matrix.mul_assoc, ← Matrix.mul_assoc]
      ring
  have h1 : ⁅X, Y⁆ = 0 := LinearMap.congr_fun h Y
  rw [← lie_skew, h1, neg_zero]

end TopologyByExample.OpenProblems.Resolved.SevenSphere
