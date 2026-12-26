/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.ScatteredDual
public import TopologyByExample.Theorems.BanachCK.PsiSplit
import TopologyByExample.Operators.OnePoint
import Mathlib.Analysis.Normed.Group.Tannery

/-!
# Atomic duality for functions vanishing at infinity

On a locally compact Hausdorff scattered space, the dual of `C₀(X, ℝ)`
is linearly isometric to `ℓ₁(X)`. Extend by zero to the compactification
and use cutoffs around finite sets to preserve the operator norm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology _root_.OnePoint
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {X : Type*} [TopologicalSpace X]

/-- Evaluation at a point as a bounded linear map. -/
def eval (x : X) : C₀(X, ℝ) →L[ℝ] ℝ :=
  LinearMap.mkContinuous { toFun f := f x, map_add' _ _ := rfl, map_smul' _ _ := rfl }
    1 fun f ↦ by rw [one_mul]; exact norm_apply_le f x

/-- Evaluation recovers the value at the point. -/
@[simp]
theorem eval_apply (x : X) (f : C₀(X, ℝ)) : eval x f = f x := rfl

variable [T2Space X]

/-- Isometrically extend functions by zero at infinity. -/
def extendOnePoint : C₀(X, ℝ) →ₗᵢ[ℝ] C(OnePoint X, ℝ) where
  toLinearMap := onePointEquiv.symm.toLinearMap.comp (LinearMap.inr ℝ ℝ _)
  norm_map' f := by
    change ‖addConstant 0 f‖ = ‖f‖
    refine le_antisymm ((ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦ ?_)
      ((norm_le (norm_nonneg _)).mpr fun x ↦ ?_)
    · induction x using OnePoint.rec with
      | infty => exact (norm_zero (E := ℝ)).le.trans (norm_nonneg _)
      | coe x =>
        change ‖(0 : ℝ) + f x‖ ≤ ‖f‖
        rw [zero_add]
        exact norm_apply_le f x
    · have h := (addConstant 0 f).norm_coe_le_norm x
      change ‖(0 : ℝ) + f x‖ ≤ _ at h
      rwa [zero_add] at h

/-- The extension agrees with the original function. -/
@[simp]
theorem extendOnePoint_coe (f : C₀(X, ℝ)) (x : X) : extendOnePoint f x = f x := zero_add _

/-- The extension is zero at infinity. -/
@[simp]
theorem extendOnePoint_infty (f : C₀(X, ℝ)) : extendOnePoint f ∞ = 0 := rfl

/-- A function with value zero at infinity is its own extension. -/
theorem extendOnePoint_removeConstant {f : C(OnePoint X, ℝ)} (hf : f ∞ = 0) :
    extendOnePoint (removeConstant f) = f := by
  refine ContinuousMap.ext fun x ↦ ?_
  induction x using OnePoint.rec with
  | infty => exact hf.symm
  | coe x =>
    rw [extendOnePoint_coe]
    change f x - f ∞ = f x
    rw [hf, sub_zero]

variable [WeaklyLocallyCompactSpace X]

/-- A sum of evaluations on `X` does not lose any norm on restricting to
the functions vanishing at infinity. -/
theorem norm_weightedEval_comp_extendOnePoint {w : X → ℝ} (hw : Summable fun x ↦ |w x|) :
    ‖(weightedEval ((↑) : X → OnePoint X) hw).comp extendOnePoint.toContinuousLinearMap‖ =
      ∑' x, |w x| := by
  let T := weightedEval ((↑) : X → OnePoint X) hw
  let S := T.comp extendOnePoint.toContinuousLinearMap
  rw [← norm_weightedEval ((↑) : X → OnePoint X) hw OnePoint.coe_injective]
  change ‖S‖ = ‖T‖
  refine le_antisymm (S.opNorm_le_bound (norm_nonneg _) fun f ↦
    (T.le_opNorm (extendOnePoint f)).trans_eq (by rw [extendOnePoint.norm_map])) ?_
  refine T.opNorm_le_bound (norm_nonneg _) fun f ↦ ?_
  choose g h₀ h₁ hI using fun F : Finset X ↦ exists_cutoff OnePoint.isOpen_range_coe
    (F.finite_toSet.image ((↑) : X → OnePoint X)).isCompact (image_subset_range _ _)
  have hfg (F : Finset X) : ‖f * g F‖ ≤ ‖f‖ := by
    refine (norm_mul_le _ _).trans (mul_le_of_le_one_right (norm_nonneg _) ?_)
    refine (ContinuousMap.norm_le _ zero_le_one).mpr fun x ↦ ?_
    rw [Real.norm_eq_abs, abs_of_nonneg (hI F x).1]
    exact (hI F x).2
  have ht : Tendsto (fun F ↦ T (f * g F)) atTop (𝓝 (T f)) := by
    simp only [T, weightedEval_apply]
    refine tendsto_tsum_of_dominated_convergence (hw.mul_right ‖f‖) (fun x ↦ ?_)
      (Eventually.of_forall fun F x ↦ ?_)
    · refine tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_ge_atTop ({x} : Finset X)] with F hF
      have hx := h₁ F x ⟨x, hF (Finset.mem_singleton_self _), rfl⟩
      simp [hx]
    rw [norm_mul, Real.norm_eq_abs]
    exact mul_le_mul_of_nonneg_left (((f * g F).norm_coe_le_norm _).trans (hfg F))
      (abs_nonneg _)
  refine le_of_tendsto ht.norm (Eventually.of_forall fun F ↦ ?_)
  have h := S.le_opNorm (removeConstant (f * g F))
  have he : extendOnePoint (removeConstant (f * g F)) = f * g F :=
    extendOnePoint_removeConstant (by rw [ContinuousMap.mul_apply,
      h₀ F ∞ OnePoint.infty_notMem_range_coe, mul_zero])
  change ‖T (extendOnePoint (removeConstant (f * g F)))‖ ≤ _ at h
  rw [he, ← extendOnePoint.norm_map (removeConstant (f * g F)), he] at h
  exact h.trans (mul_le_mul_of_nonneg_left (hfg F) (norm_nonneg _))

/-- The canonical isometric embedding of absolutely summable weights
into the dual of the functions vanishing at infinity. -/
def atomicEmbedding (X : Type*) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    lp (fun _ : X ↦ ℝ) 1 →ₗᵢ[ℝ] (C₀(X, ℝ) →L[ℝ] ℝ) where
  toFun w := (weightedEval ((↑) : X → OnePoint X) (summable_abs_l1 w)).comp
    extendOnePoint.toContinuousLinearMap
  map_add' w v := by
    refine ContinuousLinearMap.ext fun f ↦ ?_
    have hs := summable_weighted_eval ((↑) : X → OnePoint X) (summable_abs_l1 w)
      (extendOnePoint f)
    have ht := summable_weighted_eval ((↑) : X → OnePoint X) (summable_abs_l1 v)
      (extendOnePoint f)
    refine Eq.trans ?_ (hs.tsum_add ht)
    exact tsum_congr fun x ↦ add_mul (w x) (v x) _
  map_smul' c w := by
    refine ContinuousLinearMap.ext fun f ↦ ?_
    change (∑' i, (c * w i) * extendOnePoint f i) = c * ∑' i, w i * extendOnePoint f i
    rw [← tsum_mul_left]
    exact tsum_congr fun i ↦ mul_assoc _ _ _
  norm_map' w := by
    refine (norm_weightedEval_comp_extendOnePoint (summable_abs_l1 w)).trans ?_
    simpa [Real.norm_eq_abs] using (lp.norm_eq_tsum_rpow (by simp) w).symm

/-- Evaluation of an atomic functional on the original domain. -/
@[simp]
theorem atomicEmbedding_apply (w : lp (fun _ : X ↦ ℝ) 1) (f : C₀(X, ℝ)) :
    atomicEmbedding X w f = ∑' x, w x * f x := by
  change (∑' i, w i * extendOnePoint f i) = _
  simp

variable (X) [ScatteredSpace X]

/-- All functionals on the functions vanishing at infinity of a scattered
locally compact Hausdorff space are atomic. -/
theorem surjective_atomicEmbedding : Function.Surjective (atomicEmbedding X) := by
  intro L
  let q : C(OnePoint X, ℝ) →L[ℝ] C₀(X, ℝ) :=
    (ContinuousLinearMap.snd ℝ ℝ _).comp onePointEquiv.toContinuousLinearMap
  let w := BanachCK.dualEquivL1 (OnePoint X) (L.comp q)
  let v := fun x : X ↦ w x
  have hs : Summable fun x ↦ |v x| := (summable_abs_l1 w).comp_injective OnePoint.coe_injective
  have hm : Memℓp v 1 := by
    rw [memℓp_gen_iff (by simp)]
    simpa [Real.norm_eq_abs] using hs
  refine ⟨⟨v, hm⟩, ContinuousLinearMap.ext fun f ↦ ?_⟩
  have hq : q (extendOnePoint f) = f := by
    refine ZeroAtInftyContinuousMap.ext fun x ↦ ?_
    change extendOnePoint f x - extendOnePoint f ∞ = f x
    simp
  have he := BanachCK.dual_eq_tsum (L.comp q) (extendOnePoint f)
  rw [ContinuousLinearMap.comp_apply, hq] at he
  have hsub : Function.support (fun x ↦ w x * extendOnePoint f x) ⊆
      range ((↑) : X → OnePoint X) := by
    intro x hx
    induction x using OnePoint.rec with
    | coe x => exact ⟨x, rfl⟩
    | infty => exact (hx (mul_eq_zero_of_right _ (extendOnePoint_infty f))).elim
  rw [he, atomicEmbedding_apply]
  refine Eq.trans ?_ (OnePoint.coe_injective.tsum_eq hsub)
  exact tsum_congr fun x ↦ congrArg (v x * ·) (extendOnePoint_coe f x).symm

/-- The dual of `C₀(X, ℝ)` is isometric to `ℓ₁(X)` for scattered locally
compact Hausdorff spaces. -/
def dualEquivL1 : (C₀(X, ℝ) →L[ℝ] ℝ) ≃ₗᵢ[ℝ] lp (fun _ : X ↦ ℝ) 1 :=
  (LinearIsometryEquiv.ofSurjective (atomicEmbedding X) (surjective_atomicEmbedding X)).symm

variable {X}

/-- Evaluate a functional from its weights. -/
theorem dual_eq_tsum (L : C₀(X, ℝ) →L[ℝ] ℝ) (f : C₀(X, ℝ)) :
    L f = ∑' x, dualEquivL1 X L x * f x := by
  rw [← atomicEmbedding_apply]
  exact (DFunLike.congr_fun ((dualEquivL1 X).symm_apply_apply L) f).symm

/-- Only countably many weights of a bounded functional can be nonzero. -/
theorem countable_support_dual (L : C₀(X, ℝ) →L[ℝ] ℝ) :
    {x : X | dualEquivL1 X L x ≠ 0}.Countable :=
  (summable_abs_l1 (dualEquivL1 X L)).countable_support.mono
    fun _ hx ↦ abs_ne_zero.mpr hx

end TopologyByExample.BanachCK.C0
