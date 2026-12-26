/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.Normed.Operator.Basic
public import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.TietzeExtension
import Mathlib.Tactic.Linarith

/-!
# Atomic functionals on spaces of continuous functions

For a compact Hausdorff space `K`, evaluation with absolutely summable
weights gives an isometric embedding of `ℓ₁(K)` in the dual of `C(K, ℝ)`.
For the lower norm bound, interpolate the signs on any finite set by a
continuous function taking values in the interval `[-1, 1]`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.BanachCK

variable {I K : Type*} [TopologicalSpace K] [CompactSpace K]

/-- Extend a function from a closed subspace without increasing its norm. -/
theorem exists_extension_norm_le [T2Space K] {A : Set K} [CompactSpace A]
    (ha : IsClosed A) (f : C(A, ℝ)) :
    ∃ g : C(K, ℝ), ‖g‖ ≤ ‖f‖ ∧ g.restrict A = f := by
  have h (x : A) : f x ∈ Icc (-‖f‖) ‖f‖ := ⟨f.neg_norm_le_apply x, f.apply_le_norm x⟩
  obtain ⟨g, hg, he⟩ := f.exists_restrict_eq_forall_mem_of_closed h
    (nonempty_Icc.mpr (neg_le_self (norm_nonneg _))) ha
  exact ⟨g, (ContinuousMap.norm_le _ (norm_nonneg _)).mpr
    (fun x ↦ by rw [Real.norm_eq_abs]; exact abs_le.mpr (hg x)), he⟩

/-- Interpolate the signs of a weight function on a finite set. -/
theorem exists_interpolate_signs [T2Space K] {e : I → K} (he : Function.Injective e)
    (w : I → ℝ) (s : Finset I) :
    ∃ f : C(K, ℝ), ‖f‖ ≤ 1 ∧ ∀ i ∈ s, w i * f (e i) = |w i| := by
  let _ : TopologicalSpace ↥s := ⊥
  have : DiscreteTopology ↥s := ⟨rfl⟩
  let g : C(↥s, ℝ) := ⟨fun i ↦ if w i < 0 then -1 else 1, continuous_of_discreteTopology⟩
  have hg (i : s) : g i ∈ Icc (-1) 1 := by
    change (if w i < 0 then (-1 : ℝ) else 1) ∈ Icc (-1) 1
    split <;> simp
  have hc : Continuous (e ∘ (Subtype.val : ↥s → I)) := continuous_of_discreteTopology
  obtain ⟨f, hf, hfg⟩ := g.exists_extension_forall_mem_of_isClosedEmbedding hg
    (nonempty_Icc.mpr (by norm_num)) (hc.isClosedEmbedding (he.comp Subtype.val_injective))
  refine ⟨f, (ContinuousMap.norm_le f zero_le_one).mpr
    (fun x ↦ by rw [Real.norm_eq_abs]; exact abs_le.mpr (hf x)), fun i hi ↦ ?_⟩
  have h : f (e i) = if w i < 0 then -1 else 1 := congrFun hfg ⟨i, hi⟩
  rw [h]
  split
  · next h' => rw [mul_neg_one, abs_of_neg h']
  · next h' => rw [mul_one, abs_of_nonneg (not_lt.mp h')]

section

variable (e : I → K) {w : I → ℝ} (hw : Summable fun i ↦ |w i|)

include hw in
/-- Absolute convergence of evaluation against summable weights. -/
theorem summable_weighted_eval (f : C(K, ℝ)) :
    Summable (fun i ↦ w i * f (e i)) := by
  refine Summable.of_norm_bounded (hw.mul_right ‖f‖) fun i ↦ ?_
  rw [norm_mul, Real.norm_eq_abs]
  exact mul_le_mul_of_nonneg_left (f.norm_coe_le_norm _) (abs_nonneg _)

/-- Evaluation with absolutely summable weights, on any indexed family of points. -/
def weightedEval : C(K, ℝ) →L[ℝ] ℝ :=
  LinearMap.mkContinuous
    { toFun f := ∑' i, w i * f (e i)
      map_add' f g := by
        rw [← (summable_weighted_eval e hw f).tsum_add (summable_weighted_eval e hw g)]
        exact tsum_congr fun i ↦ mul_add _ _ _
      map_smul' c f := by
        rw [RingHom.id_apply, smul_eq_mul, ← tsum_mul_left]
        exact tsum_congr fun i ↦ mul_left_comm _ _ _ } (∑' i, |w i|)
    fun f ↦ by
      have h := hw.mul_right ‖f‖
      have hle (i) : ‖w i * f (e i)‖ ≤ |w i| * ‖f‖ := by
        rw [norm_mul, Real.norm_eq_abs]
        exact mul_le_mul_of_nonneg_left (f.norm_coe_le_norm _) (abs_nonneg _)
      have hs := h.of_nonneg_of_le (fun _ ↦ norm_nonneg _) hle
      exact (norm_tsum_le_tsum_norm hs).trans ((hs.tsum_le_tsum hle h).trans_eq tsum_mul_right)

/-- Formula for evaluation on a continuous function. -/
@[simp]
theorem weightedEval_apply (f : C(K, ℝ)) : weightedEval e hw f = ∑' i, w i * f (e i) := rfl

/-- The total absolute mass bounds the norm. -/
theorem norm_weightedEval_le : ‖weightedEval e hw‖ ≤ ∑' i, |w i| :=
  LinearMap.mkContinuous_norm_le _ (tsum_nonneg fun _ ↦ abs_nonneg _) _

variable [T2Space K]

/-- For distinct points the norm equals the total absolute mass. -/
theorem norm_weightedEval (he : Function.Injective e) :
    ‖weightedEval e hw‖ = ∑' i, |w i| := by
  refine le_antisymm (norm_weightedEval_le e hw) ?_
  have hbound (s : Finset I) :
      2 * ∑ i ∈ s, |w i| ≤ (∑' i, |w i|) + ‖weightedEval e hw‖ := by
    obtain ⟨f, hf, hsign⟩ := exists_interpolate_signs he w s
    let u (i : I) := |w i| + w i * f (e i)
    have hu (i) : 0 ≤ u i := by
      have h : |w i * f (e i)| ≤ |w i| := by
        rw [abs_mul]
        refine mul_le_of_le_one_right (abs_nonneg _) ?_
        rw [← Real.norm_eq_abs]
        exact (f.norm_coe_le_norm _).trans hf
      exact neg_le_iff_add_nonneg'.mp (abs_le.mp h).1
    have hs : Summable u := hw.add (summable_weighted_eval e hw f)
    have hle := hs.sum_le_tsum s (fun i _ ↦ hu i)
    have hsum : ∑ i ∈ s, u i = 2 * ∑ i ∈ s, |w i| := by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun i hi ↦ by unfold u; rw [hsign i hi, two_mul]
    rw [hsum] at hle
    refine hle.trans ?_
    unfold u
    rw [hw.tsum_add (summable_weighted_eval e hw f), ← weightedEval_apply e hw]
    exact add_le_add le_rfl ((le_abs_self _).trans (by
      rw [← Real.norm_eq_abs]
      exact ((weightedEval e hw).le_opNorm f).trans
        (mul_le_of_le_one_right (norm_nonneg _) hf)))
  have h := le_of_tendsto (hw.hasSum.const_mul 2) (Eventually.of_forall hbound)
  linarith

end

/-- Absolute summability of the coordinates of an element of `ℓ₁`. -/
theorem summable_abs_l1 (w : lp (fun _ : I ↦ ℝ) 1) : Summable fun i ↦ |w i| := by
  simpa [Real.norm_eq_abs] using (lp.memℓp w).summable (by simp)

/-- `ℓ₁(K)` embeds linearly and isometrically in the dual of `C(K, ℝ)`. -/
def atomicEmbedding (K : Type*) [TopologicalSpace K] [CompactSpace K] [T2Space K] :
    lp (fun _ : K ↦ ℝ) 1 →ₗᵢ[ℝ] (C(K, ℝ) →L[ℝ] ℝ) where
  toFun w := weightedEval id (summable_abs_l1 w)
  map_add' w v := by
    refine ContinuousLinearMap.ext fun f ↦ ?_
    change (∑' i, (w i + v i) * f i) = (∑' i, w i * f i) + ∑' i, v i * f i
    refine Eq.trans ?_ ((summable_weighted_eval id (summable_abs_l1 w) f).tsum_add
      (summable_weighted_eval id (summable_abs_l1 v) f))
    exact tsum_congr fun i ↦ add_mul _ _ _
  map_smul' c w := by
    refine ContinuousLinearMap.ext fun f ↦ ?_
    change (∑' i, (c * w i) * f i) = c * ∑' i, w i * f i
    rw [← tsum_mul_left]
    exact tsum_congr fun i ↦ mul_assoc _ _ _
  norm_map' w := by
    refine (norm_weightedEval id (summable_abs_l1 w) Function.injective_id).trans ?_
    simpa [Real.norm_eq_abs] using (lp.norm_eq_tsum_rpow (by simp) w).symm

/-- Evaluation formula for the canonical isometric embedding. -/
@[simp]
theorem atomicEmbedding_apply [T2Space K] (w : lp (fun _ : K ↦ ℝ) 1) (f : C(K, ℝ)) :
    atomicEmbedding K w f = ∑' x, w x * f x := rfl

/-- A functional with summable weights on a subset belongs to the image
of the atomic embedding, by extending the weights by zero. -/
theorem exists_atomicEmbedding_eq_weightedEval [T2Space K] {e : I → K}
    (he : Function.Injective e) {w : I → ℝ} (hw : Summable fun i ↦ |w i|) :
    ∃ v, atomicEmbedding K v = weightedEval e hw := by
  let g := Function.extend e w 0
  have hg (x : K) (hx : x ∉ range e) : g x = 0 := Function.extend_apply' w (0 : K → ℝ) x hx
  have hs : Summable fun x ↦ |g x| := by
    refine (he.summable_iff fun x hx ↦ by rw [hg x hx, abs_zero]).mp ?_
    simpa only [Function.comp_def, g, he.extend_apply]
  have hmem : Memℓp g 1 := by
    rw [memℓp_gen_iff (by simp)]
    simpa [Real.norm_eq_abs] using hs
  refine ⟨⟨g, hmem⟩, ContinuousLinearMap.ext fun f ↦ ?_⟩
  change (∑' x, g x * f x) = ∑' i, w i * f (e i)
  have hsub : Function.support (fun x ↦ g x * f x) ⊆ range e :=
    fun x hx ↦ by_contra fun h ↦ hx ((congrArg (· * f x) (hg x h)).trans (zero_mul _))
  rw [← he.tsum_eq hsub]
  exact tsum_congr fun i ↦ by rw [show g (e i) = w i from he.extend_apply _ _ _]

end TopologyByExample.BanachCK
