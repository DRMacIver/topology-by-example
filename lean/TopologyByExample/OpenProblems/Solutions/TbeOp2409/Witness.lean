/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.InnerProductSpace.l2Space
public import Mathlib.Analysis.Convex.Strict.Extreme
public import Mathlib.Analysis.InnerProductSpace.Dual
public import Mathlib.Analysis.Normed.Operator.Prod
public import Mathlib.Analysis.InnerProductSpace.Convex
public import TopologyByExample.OpenProblems.Opit2Ch38To55

/-!
# A reflexive space whose isometries do not act transitively on the sphere

Let `W = ℝ × ℓ²` with the maximum norm. We prove that `W` is a separable reflexive real
Banach space, and that the distance to the set `E` of extreme points of its closed unit ball
is a function on `W` invariant under every surjective linear isometry which is not weakly
sequentially continuous along the unit sphere: the points `(1, bₙ)`, for the standard Hilbert
basis `bₙ` of `ℓ²`, lie in `E` and converge weakly to `(1, 0)`, whose distance to `E` is at
least `1`.

The extreme points of the unit ball of `W` are the pairs `(±1, y)` with `‖y‖ = 1`, by the
description of the extreme points of a product and of the unit ball of a strictly convex
space. Linear isometries preserve the unit ball, hence its extreme points, hence the distance
to them.

These are elementary facts, collected here for the counterexample to Megrelishvili's question
(`TopologyByExample.OpenProblems.Solutions.TbeOp2409`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function Metric Set TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2409

/-- The real Hilbert space `ℓ²(ℕ, ℝ)`. -/
abbrev L2 : Type := lp (fun _ : ℕ => ℝ) 2

/-- The witness space `ℝ × ℓ²`, with the maximum norm. -/
abbrev W : Type := ℝ × L2

/-- The standard Hilbert basis of `ℓ²`. -/
noncomputable def stdBasis : HilbertBasis ℕ ℝ L2 := default

/-- `ℓ²` is separable: its standard Hilbert basis is countable with dense span. -/
instance : SeparableSpace L2 := by
  have h := ((Set.countable_range stdBasis).isSeparable.span (R := ℝ)).closure
  rw [← Submodule.topologicalClosure_coe, stdBasis.dense_span] at h
  exact isSeparable_univ_iff.1 (by simpa using h)

/-- `ℓ²` is nontrivial. -/
instance : Nontrivial L2 := nontrivial_of_ne _ _ (stdBasis.orthonormal.ne_zero 0)

/-- The witness space is separable. -/
theorem separableSpace_W : SeparableSpace W := inferInstance

/-- Riesz representation for `ℓ²`, as an equality of functionals. -/
theorem eq_innerSL_toDual_symm (ψ : L2 →L[ℝ] ℝ) :
    ψ = innerSL ℝ ((InnerProductSpace.toDual ℝ L2).symm ψ) := by
  ext w
  simp [InnerProductSpace.toDual_symm_apply]

/-- The decomposition of a functional on `W` along the two factors. -/
theorem functional_apply (φ : W →L[ℝ] ℝ) (s : ℝ) (y : L2) :
    φ (s, y) = s * φ (1, 0) + φ (0, y) := by
  have : ((s, y) : W) = s • ((1 : ℝ), (0 : L2)) + ((0 : ℝ), y) := by simp
  rw [this, map_add, map_smul, smul_eq_mul]

/-- The functional `w ↦ Φ (⟪w, ·⟫ ∘ snd)` on `ℓ²` attached to an element `Φ` of the bidual. -/
noncomputable def sndDual (Φ : (W →L[ℝ] ℝ) →L[ℝ] ℝ) : L2 →L[ℝ] ℝ :=
  LinearMap.mkContinuous
    { toFun := fun w => Φ ((innerSL ℝ w).comp (ContinuousLinearMap.snd ℝ ℝ L2))
      map_add' := fun w w' => by simp [ContinuousLinearMap.add_comp]
      map_smul' := fun c w => by simp [ContinuousLinearMap.smul_comp] }
    ‖Φ‖ fun w => by
      refine (Φ.le_opNorm _).trans (mul_le_mul_of_nonneg_left ?_ (norm_nonneg _))
      refine (ContinuousLinearMap.opNorm_comp_le _ _).trans ?_
      rw [innerSL_apply_norm]
      exact mul_le_of_le_one_right (norm_nonneg _) (ContinuousLinearMap.norm_snd_le ℝ ℝ L2)

/-- `W` is a reflexive real Banach space. -/
theorem isReflexiveBanach_W : IsReflexiveBanach W := by
  refine ⟨inferInstance, fun Φ => ?_⟩
  refine ⟨(Φ (ContinuousLinearMap.fst ℝ ℝ L2),
    (InnerProductSpace.toDual ℝ L2).symm (sndDual Φ)), fun φ => ?_⟩
  set ψ : L2 →L[ℝ] ℝ := φ.comp (ContinuousLinearMap.inr ℝ ℝ L2)
  set z := (InnerProductSpace.toDual ℝ L2).symm ψ
  set y := (InnerProductSpace.toDual ℝ L2).symm (sndDual Φ)
  have hz : ∀ w : L2, φ (0, w) = inner ℝ z w := fun w => by
    rw [InnerProductSpace.toDual_symm_apply]
    rfl
  have hφ : φ = φ (1, 0) • ContinuousLinearMap.fst ℝ ℝ L2 +
      (innerSL ℝ z).comp (ContinuousLinearMap.snd ℝ ℝ L2) := by
    refine ContinuousLinearMap.ext fun p => ?_
    rw [← Prod.mk.eta (p := p), functional_apply, hz]
    simp [mul_comm]
  have hΦ : Φ ((innerSL ℝ z).comp (ContinuousLinearMap.snd ℝ ℝ L2)) = φ (0, y) := by
    change sndDual Φ z = _
    rw [hz, ← InnerProductSpace.toDual_symm_apply, real_inner_comm]
  calc Φ φ = φ (1, 0) * Φ (ContinuousLinearMap.fst ℝ ℝ L2) + φ (0, y) := by
        conv_lhs => rw [hφ]
        rw [map_add, map_smul, smul_eq_mul, hΦ]
    _ = φ (Φ (ContinuousLinearMap.fst ℝ ℝ L2), y) := by
        rw [functional_apply φ (Φ (ContinuousLinearMap.fst ℝ ℝ L2)) y, mul_comm]

/-- The set of extreme points of the closed unit ball of `W`. -/
noncomputable def extremeSet : Set W := extremePoints ℝ (closedBall (0 : W) 1)

/-- The extreme points of the unit ball of `W` are the pairs `(±1, y)` with `‖y‖ = 1`. -/
theorem extremeSet_eq : extremeSet = sphere (0 : ℝ) 1 ×ˢ sphere (0 : L2) 1 := by
  rw [extremeSet, ← Prod.mk_zero_zero, ← closedBall_prod_same, extremePoints_prod,
    StrictConvexSpace.extremePoints_closedBall_eq_sphere,
    StrictConvexSpace.extremePoints_closedBall_eq_sphere]

/-- The distance to the extreme points of the unit ball. -/
noncomputable def distExt (v : W) : ℝ := infDist v extremeSet

/-- Linear isometries preserve the distance to the extreme points of the unit ball. -/
theorem distExt_map (T : W ≃ₗᵢ[ℝ] W) (v : W) : distExt (T v) = distExt v := by
  have hB : T '' closedBall (0 : W) 1 = closedBall 0 1 := by
    rw [T.image_closedBall, map_zero]
  have hE : T '' extremeSet = extremeSet := by
    rw [extremeSet, image_extremePoints, hB]
  rw [distExt, ← hE, infDist_image T.isometry, distExt]

/-- The points `(1, bₙ)` are extreme points of the unit ball. -/
theorem mem_extremeSet_one_basis (n : ℕ) : ((1 : ℝ), stdBasis n) ∈ extremeSet := by
  rw [extremeSet_eq]
  exact ⟨by simp, by simp [stdBasis.orthonormal.1 n]⟩

/-- The distance to the extreme points vanishes at `(1, bₙ)`. -/
theorem distExt_one_basis (n : ℕ) : distExt (1, stdBasis n) = 0 :=
  infDist_zero_of_mem (mem_extremeSet_one_basis n)

/-- The point `(1, 0)` has distance at least `1` from the extreme points. -/
theorem one_le_distExt_one_zero : 1 ≤ distExt (1, 0) := by
  refine (le_infDist ⟨_, mem_extremeSet_one_basis 0⟩).2 fun p hp => ?_
  rw [extremeSet_eq] at hp
  rw [Prod.dist_eq]
  refine le_trans (le_of_eq ?_) (le_max_right _ _)
  simpa [dist_comm] using hp.2.symm

/-- The points `(1, bₙ)` lie on the unit sphere. -/
theorem norm_one_basis (n : ℕ) : ‖((1 : ℝ), stdBasis n)‖ = 1 := by
  simp [Prod.norm_def, stdBasis.orthonormal.1 n]

/-- The point `(1, 0)` lies on the unit sphere. -/
theorem norm_one_zero : ‖((1 : ℝ), (0 : L2))‖ = 1 := by
  simp [Prod.norm_def]

/-- The coefficients of a vector in the standard basis tend to zero. -/
theorem tendsto_inner_basis (z : L2) :
    Tendsto (fun n => inner ℝ (stdBasis n) z) atTop (𝓝 0) := by
  have h := (stdBasis.summable_norm_inner_sq z).tendsto_atTop_zero
  have h' := h.sqrt
  simp only [Real.sqrt_zero, Real.sqrt_sq (norm_nonneg _)] at h'
  exact tendsto_zero_iff_norm_tendsto_zero.2 h'

/-- The points `(1, bₙ)` converge weakly to `(1, 0)`. -/
theorem tendsto_functional_one_basis (φ : W →L[ℝ] ℝ) :
    Tendsto (fun n => φ (1, stdBasis n)) atTop (𝓝 (φ (1, 0))) := by
  set ψ : L2 →L[ℝ] ℝ := φ.comp (ContinuousLinearMap.inr ℝ ℝ L2)
  have hψ : ∀ y : L2, φ (0, y) = inner ℝ y ((InnerProductSpace.toDual ℝ L2).symm ψ) := by
    intro y
    rw [real_inner_comm, InnerProductSpace.toDual_symm_apply]
    rfl
  have key : Tendsto (fun n => φ (1, 0) + φ (0, stdBasis n)) atTop (𝓝 (φ (1, 0) + 0)) := by
    refine tendsto_const_nhds.add ?_
    simp_rw [hψ]
    exact tendsto_inner_basis _
  rw [add_zero] at key
  refine key.congr fun n => ?_
  rw [functional_apply φ 1 (stdBasis n), one_mul]

end TopologyByExample.OpenProblems.Solutions.TbeOp2409
