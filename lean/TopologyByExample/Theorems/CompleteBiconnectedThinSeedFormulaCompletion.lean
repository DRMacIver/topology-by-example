/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedFormulaSeries
public import Mathlib.Topology.Semicontinuity.Basic

/-!
# Semicontinuous envelopes of the completed radial jumps

Assigning the lower and upper values at a radial center gives semicontinuous
envelopes. Uniformly summable series preserve these properties, making the
completed rows closed bands rather than requiring a sequential closure argument.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter

namespace TopologyByExample.Conj5ThinSeed

/-- The lower endpoint assigned to a radial singularity. -/
def completedLower (z p : ℝ × ℝ) : ℝ := if p = z then -1 else centeredKernel z p

/-- The upper endpoint assigned to a radial singularity. -/
def completedUpper (z p : ℝ × ℝ) : ℝ := if p = z then 1 else centeredKernel z p

/-- Lower completed kernels retain the uniform bound. -/
theorem abs_completedLower_le_one (z p : ℝ × ℝ) : |completedLower z p| ≤ 1 := by
  by_cases hp : p = z
  · simp [completedLower, hp]
  · simpa only [completedLower, ite_eq_right hp, centeredKernel] using
      abs_radialKernel_le_one (p.1 - z.1) (p.2 - z.2)

/-- Upper completed kernels retain the uniform bound. -/
theorem abs_completedUpper_le_one (z p : ℝ × ℝ) : |completedUpper z p| ≤ 1 := by
  by_cases hp : p = z
  · simp [completedUpper, hp]
  · simpa only [completedUpper, ite_eq_right hp, centeredKernel] using
      abs_radialKernel_le_one (p.1 - z.1) (p.2 - z.2)

/-- Away from the center, the lower completed kernel is continuous. -/
theorem continuousAt_completedLower {z p : ℝ × ℝ} (hp : p ≠ z) :
    ContinuousAt (completedLower z) p := by
  apply (continuousAt_centeredKernel hp).congr_of_eventuallyEq
  filter_upwards [isOpen_compl_singleton.mem_nhds hp] with q hq
  exact ite_eq_right (show q ≠ z from hq)

/-- Away from the center, the upper completed kernel is continuous. -/
theorem continuousAt_completedUpper {z p : ℝ × ℝ} (hp : p ≠ z) :
    ContinuousAt (completedUpper z) p := by
  apply (continuousAt_centeredKernel hp).congr_of_eventuallyEq
  filter_upwards [isOpen_compl_singleton.mem_nhds hp] with q hq
  exact ite_eq_right (show q ≠ z from hq)

/-- Filling a center by its lower endpoint gives a lower semicontinuous kernel. -/
theorem lowerSemicontinuous_completedLower (z : ℝ × ℝ) :
    LowerSemicontinuous (completedLower z) := by
  intro p
  by_cases hp : p = z
  · subst p
    intro y hy
    have hy' : y < -1 := by simpa [completedLower] using hy
    exact Eventually.of_forall fun q ↦ hy'.trans_le (abs_le.mp (abs_completedLower_le_one z q)).1
  · exact (continuousAt_completedLower hp).lowerSemicontinuousAt

/-- Filling a center by its upper endpoint gives an upper semicontinuous kernel. -/
theorem upperSemicontinuous_completedUpper (z : ℝ × ℝ) :
    UpperSemicontinuous (completedUpper z) := by
  intro p
  by_cases hp : p = z
  · subst p
    intro y hy
    have hy' : 1 < y := by simpa [completedUpper] using hy
    exact Eventually.of_forall fun q ↦ (abs_le.mp (abs_completedUpper_le_one z q)).2.trans_lt hy'
  · exact (continuousAt_completedUpper hp).upperSemicontinuousAt

/-- A uniformly summable real series of lower semicontinuous functions is lower semicontinuous. -/
theorem lowerSemicontinuous_tsum_real {ι X : Type*} [TopologicalSpace X]
    (f : ι → X → ℝ) (hf : ∀ j, LowerSemicontinuous (f j))
    {a : ι → ℝ} (ha : Summable a) (hbound : ∀ j x, ‖f j x‖ ≤ a j) :
    LowerSemicontinuous (fun x ↦ ∑' j, f j x) := by
  classical
  have hu := Metric.tendstoUniformly_iff.mp (tendstoUniformly_tsum ha hbound)
  intro x y hy
  let ε := ((∑' j, f j x) - y) / 3
  have hε : 0 < ε := by dsimp [ε]; linarith
  obtain ⟨s, hs⟩ := (hu ε hε).exists
  have hx := hs x
  rw [Real.dist_eq, abs_lt] at hx
  have hmid : y + ε < ∑ j ∈ s, f j x := by dsimp [ε] at *; linarith [hx.2]
  have he := lowerSemicontinuousAt_sum (a := s) (fun j _ ↦ hf j x) (y + ε) hmid
  filter_upwards [he] with z hz
  have hh := hs z
  rw [Real.dist_eq, abs_lt] at hh
  linarith [hh.1]

/-- A uniformly summable real series of upper semicontinuous functions is upper semicontinuous. -/
theorem upperSemicontinuous_tsum_real {ι X : Type*} [TopologicalSpace X]
    (f : ι → X → ℝ) (hf : ∀ j, UpperSemicontinuous (f j))
    {a : ι → ℝ} (ha : Summable a) (hbound : ∀ j x, ‖f j x‖ ≤ a j) :
    UpperSemicontinuous (fun x ↦ ∑' j, f j x) := by
  have hn := lowerSemicontinuous_tsum_real (fun j x ↦ -f j x) (fun j ↦ (hf j).neg)
    ha (fun j x ↦ by simpa only [norm_neg] using hbound j x)
  have he : (-(fun x ↦ ∑' j, -f j x)) = (fun x ↦ ∑' j, f j x) := by
    funext x
    change -(∑' j, -f j x) = ∑' j, f j x
    rw [tsum_neg, neg_neg]
  exact he ▸ hn.neg

variable {ι : Type*}

/-- The lower envelope of all completed radial jumps. -/
def lowerHeight (z : ι → ℝ × ℝ) (a : ι → ℝ) (p : ℝ × ℝ) : ℝ :=
  p.2 + ∑' j, a j * completedLower (z j) p

/-- The upper envelope of all completed radial jumps. -/
def upperHeight (z : ι → ℝ × ℝ) (a : ι → ℝ) (p : ℝ × ℝ) : ℝ :=
  p.2 + ∑' j, a j * completedUpper (z j) p

/-- The lower envelope is lower semicontinuous. -/
theorem lowerSemicontinuous_lowerHeight (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) : LowerSemicontinuous (lowerHeight z a) := by
  apply continuous_snd.lowerSemicontinuous.add
  refine lowerSemicontinuous_tsum_real _ ?_ hs ?_
  · intro j
    exact (continuous_const.mul continuous_id).comp_lowerSemicontinuous
      (lowerSemicontinuous_completedLower (z j)) (fun _ _ h ↦ mul_le_mul_of_nonneg_left h (ha j))
  · intro j p
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (ha j)]
    exact (mul_le_mul_of_nonneg_left (abs_completedLower_le_one (z j) p)
      (ha j)).trans_eq (mul_one _)

/-- The upper envelope is upper semicontinuous. -/
theorem upperSemicontinuous_upperHeight (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) : UpperSemicontinuous (upperHeight z a) := by
  apply continuous_snd.upperSemicontinuous.add
  refine upperSemicontinuous_tsum_real _ ?_ hs ?_
  · intro j
    exact (continuous_const.mul continuous_id).comp_upperSemicontinuous
      (upperSemicontinuous_completedUpper (z j)) (fun _ _ h ↦ mul_le_mul_of_nonneg_left h (ha j))
  · intro j p
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (ha j)]
    exact (mul_le_mul_of_nonneg_left (abs_completedUpper_le_one (z j) p)
      (ha j)).trans_eq (mul_one _)

/-- The completed lower series is absolutely summable. -/
theorem summable_lower_terms (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (p : ℝ × ℝ) :
    Summable (fun j ↦ a j * completedLower (z j) p) := by
  apply hs.of_norm_bounded
  intro j
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (ha j)]
  exact (mul_le_mul_of_nonneg_left (abs_completedLower_le_one (z j) p)
    (ha j)).trans_eq (mul_one _)

/-- The completed upper series is absolutely summable. -/
theorem summable_upper_terms (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (p : ℝ × ℝ) :
    Summable (fun j ↦ a j * completedUpper (z j) p) := by
  apply hs.of_norm_bounded
  intro j
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (ha j)]
  exact (mul_le_mul_of_nonneg_left (abs_completedUpper_le_one (z j) p)
    (ha j)).trans_eq (mul_one _)

/-- The lower envelope is below the upper envelope. -/
theorem lowerHeight_le_upperHeight (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (p : ℝ × ℝ) :
    lowerHeight z a p ≤ upperHeight z a p := by
  change p.2 + (∑' j, a j * completedLower (z j) p) ≤
    p.2 + (∑' j, a j * completedUpper (z j) p)
  apply add_le_add le_rfl
  apply Summable.tsum_le_tsum _ (summable_lower_terms z ha hs p) (summable_upper_terms z ha hs p)
  intro j
  apply mul_le_mul_of_nonneg_left _ (ha j)
  by_cases hp : p = z j <;> simp [completedLower, completedUpper, hp]

/-- The lower envelope moves height by at most the sum of the weights. -/
theorem lowerHeight_displacement (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (p : ℝ × ℝ) :
    |lowerHeight z a p - p.2| ≤ ∑' j, a j := by
  simp only [lowerHeight, add_sub_cancel_left]
  rw [← Real.norm_eq_abs]
  apply tsum_of_norm_bounded hs.hasSum
  intro j
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (ha j)]
  exact (mul_le_mul_of_nonneg_left (abs_completedLower_le_one (z j) p)
    (ha j)).trans_eq (mul_one _)

/-- The upper envelope moves height by at most the sum of the weights. -/
theorem upperHeight_displacement (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (p : ℝ × ℝ) :
    |upperHeight z a p - p.2| ≤ ∑' j, a j := by
  simp only [upperHeight, add_sub_cancel_left]
  rw [← Real.norm_eq_abs]
  apply tsum_of_norm_bounded hs.hasSum
  intro j
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (ha j)]
  exact (mul_le_mul_of_nonneg_left (abs_completedUpper_le_one (z j) p)
    (ha j)).trans_eq (mul_one _)

/-- Off the set of centers, the lower envelope equals the ordinary height transformation. -/
theorem lowerHeight_eq_of_ne (z : ι → ℝ × ℝ) (a : ι → ℝ) {p : ℝ × ℝ}
    (hp : ∀ j, p ≠ z j) : lowerHeight z a p = heightTransform z a p := by
  simp only [lowerHeight, heightTransform, radialSeries, completedLower, ite_eq_right (hp _)]

/-- Off the set of centers, the upper envelope equals the ordinary height transformation. -/
theorem upperHeight_eq_of_ne (z : ι → ℝ × ℝ) (a : ι → ℝ) {p : ℝ × ℝ}
    (hp : ∀ j, p ≠ z j) : upperHeight z a p = heightTransform z a p := by
  simp only [upperHeight, heightTransform, radialSeries, completedUpper, ite_eq_right (hp _)]

/-- Completed values at two strictly ordered input heights cannot cross. -/
theorem completedKernel_ordered (z : ℝ × ℝ) (x : ℝ) {t u : ℝ} (htu : t < u) :
    completedUpper z (x, t) ≤ completedLower z (x, u) := by
  by_cases ht : (x, t) = z
  · have hu : (x, u) ≠ z := by
      intro hu
      exact htu.ne ((congrArg Prod.snd ht).trans (congrArg Prod.snd hu).symm)
    rw [completedUpper, ite_eq_left ht, completedLower, ite_eq_right hu, centeredKernel]
    have hx : x - z.1 = 0 := sub_eq_zero.mpr (congrArg Prod.fst ht)
    have htu' : 0 < u - z.2 := sub_pos.mpr (by simpa only [← congrArg Prod.snd ht] using htu)
    rw [hx, radialKernel_zero_left_pos htu']
  · by_cases hu : (x, u) = z
    · rw [completedUpper, ite_eq_right ht, completedLower, ite_eq_left hu, centeredKernel]
      have hx : x - z.1 = 0 := sub_eq_zero.mpr (congrArg Prod.fst hu)
      have htu' : t - z.2 < 0 := sub_neg.mpr (by simpa only [← congrArg Prod.snd hu] using htu)
      rw [hx, radialKernel_zero_left_neg htu']
    · rw [completedUpper, ite_eq_right ht, completedLower, ite_eq_right hu]
      exact monotone_radialKernel (x - z.1) (sub_le_sub_right htu.le _)

/-- Completed vertical intervals at distinct input heights are strictly separated. -/
theorem upperHeight_lt_lowerHeight (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (x : ℝ) {t u : ℝ} (htu : t < u) :
    upperHeight z a (x, t) < lowerHeight z a (x, u) := by
  apply add_lt_add_of_lt_of_le htu
  exact Summable.tsum_le_tsum
    (fun j ↦ mul_le_mul_of_nonneg_left (completedKernel_ordered (z j) x htu) (ha j))
    (summable_upper_terms z ha hs (x, t)) (summable_lower_terms z ha hs (x, u))

/-- A uniformly summable series is continuous at a point where all its summands are continuous. -/
theorem continuousAt_tsum_real {I X : Type*} [TopologicalSpace X]
    (f : I → X → ℝ) {x : X} (hf : ∀ j, ContinuousAt (f j) x)
    {a : I → ℝ} (ha : Summable a) (hbound : ∀ j y, ‖f j y‖ ≤ a j) :
    ContinuousAt (fun y ↦ ∑' j, f j y) x := by
  classical
  apply (tendstoUniformly_tsum ha hbound).tendsto_of_eventually_tendsto
    (L := fun s : Finset I ↦ ∑ j ∈ s, f j x)
  · filter_upwards with s
    have hc : ContinuousAt (fun y ↦ ∑ j ∈ s, f j y) x := by fun_prop
    exact hc
  · exact (ha.of_norm_bounded fun j ↦ hbound j x).hasSum

/-- The lower envelope is continuous away from its nonzero-weight centers. -/
theorem continuousAt_lowerHeight (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) {p : ℝ × ℝ}
    (hp : ∀ j, a j = 0 ∨ p ≠ z j) : ContinuousAt (lowerHeight z a) p := by
  apply continuous_snd.continuousAt.add
  refine continuousAt_tsum_real _ ?_ hs ?_
  · intro j
    rcases hp j with hj | hj
    · simp only [hj, zero_mul]
      exact continuousAt_const
    · exact continuousAt_const.mul (continuousAt_completedLower hj)
  · intro j q
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (ha j)]
    exact (mul_le_mul_of_nonneg_left (abs_completedLower_le_one (z j) q)
      (ha j)).trans_eq (mul_one _)

/-- The upper envelope is continuous away from its nonzero-weight centers. -/
theorem continuousAt_upperHeight (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) {p : ℝ × ℝ}
    (hp : ∀ j, a j = 0 ∨ p ≠ z j) : ContinuousAt (upperHeight z a) p := by
  apply continuous_snd.continuousAt.add
  refine continuousAt_tsum_real _ ?_ hs ?_
  · intro j
    rcases hp j with hj | hj
    · simp only [hj, zero_mul]
      exact continuousAt_const
    · exact continuousAt_const.mul (continuousAt_completedUpper hj)
  · intro j q
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (ha j)]
    exact (mul_le_mul_of_nonneg_left (abs_completedUpper_le_one (z j) q)
      (ha j)).trans_eq (mul_one _)

end TopologyByExample.Conj5ThinSeed
