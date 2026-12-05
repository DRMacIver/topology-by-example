/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedFormulaCompletion
public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedFormulaTangents

/-!
# Exact endpoints and limits at each completed jump

Removing one weight leaves a series continuous at that center. Splitting
off its single radial term identifies both endpoints of the completed jump
and transfers the oriented radial limits to the full height transformation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter

namespace TopologyByExample.Conj5ThinSeed

variable {ι : Type*}

/-- Erase one weight from a radial series. -/
def eraseWeight (a : ι → ℝ) (j i : ι) : ℝ := by
  classical
  exact if i = j then 0 else a i

/-- Erasing a weight preserves nonnegativity. -/
theorem eraseWeight_nonneg {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (j i : ι) :
    0 ≤ eraseWeight a j i := by
  classical
  by_cases hi : i = j <;> simp [eraseWeight, hi, ha]

/-- Erasing one nonnegative weight preserves summability. -/
theorem summable_eraseWeight {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) :
    Summable (eraseWeight a j) := by
  classical
  apply hs.of_norm_bounded
  intro i
  by_cases hi : i = j
  · simp [eraseWeight, hi, ha]
  · simp [eraseWeight, hi, Real.norm_eq_abs, abs_of_nonneg (ha i)]

/-- Split a single radial term off the full height transformation. -/
theorem heightTransform_split (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) (p : ℝ × ℝ) :
    heightTransform z a p = heightTransform z (eraseWeight a j) p +
      a j * centeredKernel (z j) p := by
  classical
  have hh := (summable_radial_terms z ha hs p).tsum_eq_add_tsum_ite j
  have he : (fun i ↦ eraseWeight a j i * centeredKernel (z i) p) =
      (fun i ↦ if i = j then 0 else a i * centeredKernel (z i) p) := by
    funext i
    simp only [eraseWeight, ite_mul, zero_mul]
  simp only [heightTransform, radialSeries, he]
  rw [hh]
  ring

/-- Erasing a center's own weight leaves its midpoint value unchanged. -/
theorem heightTransform_erase_center (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) :
    heightTransform z (eraseWeight a j) (z j) = heightTransform z a (z j) := by
  classical
  rw [heightTransform_split z ha hs j (z j)]
  simp only [centeredKernel, sub_self, radialKernel_zero_right, mul_zero, add_zero]

/-- The remaining series is continuous at a center when the centers are distinct. -/
theorem continuousAt_heightTransform_erase (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) :
    ContinuousAt (heightTransform z (eraseWeight a j)) (z j) := by
  classical
  apply continuousAt_heightTransform z (eraseWeight_nonneg ha j) (summable_eraseWeight ha hs j)
  intro i
  by_cases hi : i = j
  · exact Or.inl (by simp [eraseWeight, hi])
  · exact Or.inr (fun he ↦ hi (hz he).symm)

/-- The lower endpoint at a center is its midpoint minus the center's weight. -/
theorem lowerHeight_center (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) :
    lowerHeight z a (z j) = heightTransform z a (z j) - a j := by
  classical
  have hh := (summable_lower_terms z ha hs (z j)).tsum_eq_add_tsum_ite j
  have he : (fun i ↦ if i = j then 0 else a i * completedLower (z i) (z j)) =
      (fun i ↦ eraseWeight a j i * centeredKernel (z i) (z j)) := by
    funext i
    by_cases hi : i = j
    · simp [hi, eraseWeight]
    · have hne : z j ≠ z i := fun he ↦ hi (hz he).symm
      simp [hi, eraseWeight, completedLower, hne]
  unfold lowerHeight
  rw [hh, he]
  have hmid := heightTransform_erase_center z ha hs j
  simp only [heightTransform, radialSeries] at hmid
  simp [completedLower, heightTransform, radialSeries]
  linarith

/-- The upper endpoint at a center is its midpoint plus the center's weight. -/
theorem upperHeight_center (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) :
    upperHeight z a (z j) = heightTransform z a (z j) + a j := by
  classical
  have hh := (summable_upper_terms z ha hs (z j)).tsum_eq_add_tsum_ite j
  have he : (fun i ↦ if i = j then 0 else a i * completedUpper (z i) (z j)) =
      (fun i ↦ eraseWeight a j i * centeredKernel (z i) (z j)) := by
    funext i
    by_cases hi : i = j
    · simp [hi, eraseWeight]
    · have hne : z j ≠ z i := fun he ↦ hi (hz he).symm
      simp [hi, eraseWeight, completedUpper, hne]
  unfold upperHeight
  rw [hh, he]
  have hmid := heightTransform_erase_center z ha hs j
  simp only [heightTransform, radialSeries] at hmid
  simp [completedUpper, heightTransform, radialSeries]
  linarith

/-- An oriented radial limit gives the corresponding full completed endpoint limit. -/
theorem tendsto_heightTransform_of_radial {X : Type*} (l : Filter X)
    (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι)
    (v : X → ℝ × ℝ) (hv : Tendsto v l (𝓝 (z j))) {s : ℝ}
    (hk : Tendsto (fun x ↦ centeredKernel (z j) (v x)) l (𝓝 s)) :
    Tendsto (fun x ↦ heightTransform z a (v x)) l
      (𝓝 (heightTransform z a (z j) + a j * s)) := by
  classical
  have hr := (continuousAt_heightTransform_erase z hz ha hs j).tendsto.comp hv
  rw [heightTransform_erase_center z ha hs j] at hr
  convert hr.add (hk.const_mul (a j)) using 1
  funext x
  exact heightTransform_split z ha hs j (v x)

/-- Split one completed lower term from its envelope. -/
theorem lowerHeight_split (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) (p : ℝ × ℝ) :
    lowerHeight z a p = lowerHeight z (eraseWeight a j) p +
      a j * completedLower (z j) p := by
  classical
  have hh := (summable_lower_terms z ha hs p).tsum_eq_add_tsum_ite j
  have he : (fun i ↦ eraseWeight a j i * completedLower (z i) p) =
      (fun i ↦ if i = j then 0 else a i * completedLower (z i) p) := by
    funext i
    simp only [eraseWeight, ite_mul, zero_mul]
  simp only [lowerHeight, he]
  rw [hh]
  ring

/-- Erasing a jump leaves its lower envelope continuous at the center. -/
theorem continuousAt_lowerHeight_erase (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) :
    ContinuousAt (lowerHeight z (eraseWeight a j)) (z j) := by
  classical
  apply continuousAt_lowerHeight z (eraseWeight_nonneg ha j) (summable_eraseWeight ha hs j)
  intro i
  by_cases hi : i = j
  · exact Or.inl (by simp [eraseWeight, hi])
  · exact Or.inr (fun he ↦ hi (hz he).symm)

/-- The erased lower envelope equals the midpoint at the erased center. -/
theorem lowerHeight_erase_center (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) :
    lowerHeight z (eraseWeight a j) (z j) = heightTransform z a (z j) := by
  have h := lowerHeight_split z ha hs j (z j)
  rw [lowerHeight_center z hz ha hs j] at h
  simp [completedLower] at h
  linarith

/-- The lower envelope has the same punctured radial limit as the raw series. -/
theorem tendsto_lowerHeight_of_radial {X : Type*} (l : Filter X)
    (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι)
    (v : X → ℝ × ℝ) (hv : Tendsto v l (𝓝 (z j)))
    (hne : ∀ᶠ x in l, v x ≠ z j) {s : ℝ}
    (hk : Tendsto (fun x ↦ centeredKernel (z j) (v x)) l (𝓝 s)) :
    Tendsto (fun x ↦ lowerHeight z a (v x)) l
      (𝓝 (heightTransform z a (z j) + a j * s)) := by
  have hr := (continuousAt_lowerHeight_erase z hz ha hs j).tendsto.comp hv
  rw [lowerHeight_erase_center z hz ha hs j] at hr
  apply (hr.add (hk.const_mul (a j))).congr'
  filter_upwards [hne] with x hx
  rw [lowerHeight_split z ha hs j (v x), completedLower, ite_eq_right hx]
  rfl

/-- Split one completed upper term from its envelope. -/
theorem upperHeight_split (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) (p : ℝ × ℝ) :
    upperHeight z a p = upperHeight z (eraseWeight a j) p +
      a j * completedUpper (z j) p := by
  classical
  have hh := (summable_upper_terms z ha hs p).tsum_eq_add_tsum_ite j
  have he : (fun i ↦ eraseWeight a j i * completedUpper (z i) p) =
      (fun i ↦ if i = j then 0 else a i * completedUpper (z i) p) := by
    funext i
    simp only [eraseWeight, ite_mul, zero_mul]
  simp only [upperHeight, he]
  rw [hh]
  ring

/-- Erasing a jump leaves its upper envelope continuous at the center. -/
theorem continuousAt_upperHeight_erase (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) :
    ContinuousAt (upperHeight z (eraseWeight a j)) (z j) := by
  classical
  apply continuousAt_upperHeight z (eraseWeight_nonneg ha j) (summable_eraseWeight ha hs j)
  intro i
  by_cases hi : i = j
  · exact Or.inl (by simp [eraseWeight, hi])
  · exact Or.inr (fun he ↦ hi (hz he).symm)

/-- The erased upper envelope equals the midpoint at the erased center. -/
theorem upperHeight_erase_center (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) :
    upperHeight z (eraseWeight a j) (z j) = heightTransform z a (z j) := by
  have h := upperHeight_split z ha hs j (z j)
  rw [upperHeight_center z hz ha hs j] at h
  simp [completedUpper] at h
  linarith

/-- The upper envelope has the same punctured radial limit as the raw series. -/
theorem tendsto_upperHeight_of_radial {X : Type*} (l : Filter X)
    (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι)
    (v : X → ℝ × ℝ) (hv : Tendsto v l (𝓝 (z j)))
    (hne : ∀ᶠ x in l, v x ≠ z j) {s : ℝ}
    (hk : Tendsto (fun x ↦ centeredKernel (z j) (v x)) l (𝓝 s)) :
    Tendsto (fun x ↦ upperHeight z a (v x)) l
      (𝓝 (heightTransform z a (z j) + a j * s)) := by
  have hr := (continuousAt_upperHeight_erase z hz ha hs j).tendsto.comp hv
  rw [upperHeight_erase_center z hz ha hs j] at hr
  apply (hr.add (hk.const_mul (a j))).congr'
  filter_upwards [hne] with x hx
  rw [upperHeight_split z ha hs j (v x), completedUpper, ite_eq_right hx]
  rfl

end TopologyByExample.Conj5ThinSeed
