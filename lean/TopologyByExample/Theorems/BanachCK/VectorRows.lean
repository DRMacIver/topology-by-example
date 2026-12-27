/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.ScatteredDual

/-!
# Point weights for functionals on vector-valued continuous functions

Fix a bounded functional L on the continuous functions from K to a real
normed space E. Each function f gives a scalar functional sending g to
L(g f). On a scattered compactum K the weight of this functional at x
depends only on f(x). This yields a bounded linear functional on E at
each point, and an absolutely convergent evaluation formula for L.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.BanachCK

variable {K E : Type*} [TopologicalSpace K] [CompactSpace K]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A fixed vector-valued continuous function multiplies scalar functions. -/
def multiplyBy (f : C(K, E)) : C(K, ℝ) →L[ℝ] C(K, E) :=
  LinearMap.mkContinuous
    { toFun := fun g ↦ g • f
      map_add' g h := add_smul g h f
      map_smul' c g := ContinuousMap.ext fun x ↦ mul_smul c (g x) (f x) }
    ‖f‖ fun g ↦ by
      refine (ContinuousMap.norm_le _ (mul_nonneg (norm_nonneg _) (norm_nonneg _))).mpr fun x ↦ ?_
      change ‖g x • f x‖ ≤ _
      rw [norm_smul, mul_comm]
      exact mul_le_mul (f.norm_coe_le_norm _) (g.norm_coe_le_norm _)
        (norm_nonneg _) (norm_nonneg _)

/-- Pointwise formula for multiplication. -/
@[simp]
theorem multiplyBy_apply (f : C(K, E)) (g : C(K, ℝ)) (x : K) :
    multiplyBy f g x = g x • f x := rfl

/-- Multiplication by f has operator norm at most the uniform norm of f. -/
theorem norm_multiplyBy_le (f : C(K, E)) : ‖multiplyBy f‖ ≤ ‖f‖ :=
  LinearMap.mkContinuous_norm_le _ (norm_nonneg _) _

variable (L : C(K, E) →L[ℝ] ℝ)

/-- The scalar functional associated with each multiplier. -/
def scalarize : C(K, E) →L[ℝ] (C(K, ℝ) →L[ℝ] ℝ) :=
  LinearMap.mkContinuous
    { toFun := fun f ↦ L.comp (multiplyBy f)
      map_add' f h := ContinuousLinearMap.ext fun g ↦ by
        change L (g • (f + h)) = L (g • f) + L (g • h)
        rw [smul_add, map_add]
      map_smul' c f := ContinuousLinearMap.ext fun g ↦ by
        change L (g • (c • f)) = c • L (g • f)
        rw [← map_smul]
        exact congrArg L (ContinuousMap.ext fun x ↦ smul_comm (g x) c (f x)) }
    ‖L‖ fun f ↦ (L.opNorm_comp_le (multiplyBy f)).trans
      (mul_le_mul_of_nonneg_left (norm_multiplyBy_le f) (norm_nonneg _))

/-- Applying the scalar functional. -/
theorem scalarize_apply (f : C(K, E)) (g : C(K, ℝ)) : scalarize L f g = L (g • f) := rfl

/-- Norm estimate for the scalar functional. -/
theorem norm_scalarize_le (f : C(K, E)) : ‖scalarize L f‖ ≤ ‖L‖ * ‖f‖ :=
  (L.opNorm_comp_le (multiplyBy f)).trans
    (mul_le_mul_of_nonneg_left (norm_multiplyBy_le f) (norm_nonneg _))

variable [T2Space K] [ScatteredSpace K]

/-- The weights of the scalar functional depend linearly on the multiplier. -/
def scalarWeights : C(K, E) →L[ℝ] lp (fun _ : K ↦ ℝ) 1 :=
  (dualEquivL1 K).toContinuousLinearEquiv.toContinuousLinearMap.comp (scalarize L)

/-- The functional on E at an individual point. -/
def vectorWeight (x : K) : E →L[ℝ] ℝ :=
  (lp.evalCLM ℝ (fun _ : K ↦ ℝ) 1 x).comp
    ((scalarWeights L).comp (ContinuousLinearMap.const ℝ K))

/-- Locality of a single weight. -/
theorem scalarWeights_congr {U : Set K} (hu : IsOpen U) {f g : C(K, E)}
    (hfg : EqOn f g U) {x : K} (hx : x ∈ U) : scalarWeights L f x = scalarWeights L g x := by
  have h (f : C(K, E)) : RepresentsOn (scalarize L f) U (scalarWeights L f) :=
    fun t _ ↦ dual_eq_tsum (scalarize L f) t
  refine (h f).eq ?_ hu hx
  intro t ht
  rw [← h g t ht, scalarize_apply, scalarize_apply]
  refine congrArg L (ContinuousMap.ext fun y ↦ ?_)
  by_cases hy : y ∈ U
  · rw [ContinuousMap.smul_apply', ContinuousMap.smul_apply', hfg hy]
  simp [ht y hy]

/-- If f vanishes at x, so does the weight of the corresponding scalar functional. -/
theorem scalarWeights_eq_zero {f : C(K, E)} {x : K} (h : f x = 0) :
    scalarWeights L f x = 0 := by
  apply norm_le_zero_iff.mp
  refine le_of_forall_pos_le_add fun ε hε ↦ ?_
  let δ := ε / (‖L‖ + 1)
  have hd : 0 < δ := by dsimp [δ]; positivity
  let U := {y : K | ‖f y‖ < δ}
  have hu : IsOpen U := isOpen_lt f.continuous.norm continuous_const
  have hxu : {x} ⊆ U := singleton_subset_iff.mpr (by simpa only [U, mem_ofPred_eq, h, norm_zero])
  obtain ⟨V, hv, hxv, hvu, hc⟩ :=
    exists_open_between_and_isCompact_closure isCompact_singleton hu hxu
  obtain ⟨g, h₀, h₁, hg⟩ := exists_cutoff hu hc hvu
  have he : EqOn f (g • f : C(K, E)) V := fun ⦃y⦄ hy ↦ by
    rw [ContinuousMap.smul_apply', h₁ y (subset_closure hy), one_smul]
  have hb : ‖g • f‖ ≤ δ := by
    refine (ContinuousMap.norm_le _ hd.le).mpr fun y ↦ ?_
    rw [ContinuousMap.smul_apply', norm_smul, Real.norm_eq_abs, abs_of_nonneg (hg y).1]
    by_cases hy : y ∈ U
    · exact (mul_le_of_le_one_left (norm_nonneg _) (hg y).2).trans (le_of_lt hy)
    rw [h₀ y hy, zero_mul]
    exact hd.le
  rw [zero_add, scalarWeights_congr L hv he (singleton_subset_iff.mp hxv)]
  refine (lp.norm_apply_le_norm one_ne_zero _ _).trans ?_
  change ‖dualEquivL1 K (scalarize L (g • f))‖ ≤ ε
  rw [LinearIsometryEquiv.norm_map]
  refine (norm_scalarize_le _ _).trans ((mul_le_mul (le_add_of_nonneg_right zero_le_one) hb
    (norm_nonneg _) (by positivity)).trans_eq ?_)
  exact mul_div_cancel₀ _ (by positivity)

/-- The pointwise weights are evaluations of the functionals on E. -/
theorem scalarWeights_apply (f : C(K, E)) (x : K) :
    scalarWeights L f x = vectorWeight L x (f x) := by
  have h := scalarWeights_eq_zero L (f := f - ContinuousMap.const K (f x)) (x := x)
    (sub_self (f x))
  rw [map_sub] at h
  exact sub_eq_zero.mp h

/-- The sum of absolute values at the given function is bounded by the product of norms. -/
theorem sum_abs_vectorWeight_le (f : C(K, E)) (s : Finset K) :
    ∑ x ∈ s, |vectorWeight L x (f x)| ≤ ‖L‖ * ‖f‖ := by
  simp_rw [← scalarWeights_apply]
  refine ((summable_abs_l1 (scalarWeights L f)).sum_le_tsum s
    (fun _ _ ↦ abs_nonneg _)).trans ?_
  exact (dual_norm_eq_tsum (scalarize L f)).ge.trans (norm_scalarize_le L f)

/-- Atomic expansion using the functionals on E. -/
theorem eq_tsum_vectorWeight (f : C(K, E)) : L f = ∑' x, vectorWeight L x (f x) := by
  have h := dual_eq_tsum (scalarize L f) 1
  rw [scalarize_apply, one_smul] at h
  exact h.trans (tsum_congr fun x ↦ (mul_one _).trans (scalarWeights_apply L f x))

end TopologyByExample.BanachCK
