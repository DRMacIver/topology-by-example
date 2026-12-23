/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Measure.Real
public import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Function.Floor
import Mathlib.MeasureTheory.Measure.Typeclasses.Probability

/-!
# A random threshold

Let `d m i`, for `i ≤ 2 ^ m`, be an increasing scale of events in a probability space, where `d m i`
has probability `i / 2 ^ m` and is independent of a family of events. If `g` is a function with
values in `[0, 1]` which is measurable for this family, then the event that the random point of the
scale lies below `g` has the conditional probability `g`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.Sampling

open MeasureTheory

/-- A dyadic number. -/
@[expose] noncomputable def dya (m i : ℕ) : ℝ := i / 2 ^ m

variable {X : Type*} {mp m0 : MeasurableSpace X} {μ : Measure X}

/-- An increasing scale of events with dyadic probabilities, independent of a `σ`-algebra. -/
structure IsScale {m0 : MeasurableSpace X} (μ : Measure[m0] X) (mp : MeasurableSpace X)
    (d : ℕ → ℕ → Set X) : Prop where
  /-- The events are measurable. -/
  meas : ∀ m i, MeasurableSet[m0] (d m i)
  /-- The events increase with the dyadic number. -/
  mono : ∀ m i m' i', dya m i ≤ dya m' i' → d m i ⊆ d m' i'
  /-- The events are independent of the `σ`-algebra and have the dyadic numbers as probabilities. -/
  indep : ∀ m i, i ≤ 2 ^ m → ∀ C, MeasurableSet[mp] C → μ.real (C ∩ d m i) = dya m i * μ.real C

variable [IsProbabilityMeasure μ] {d : ℕ → ℕ → Set X} {g : X → ℝ} {S C : Set X}

/-- The event that the point of the scale lies below `g`, compared with the integral of `g`, up to
an error of `2 / 2 ^ m`. -/
private theorem threshold_le (hp : mp ≤ m0) (hd : IsScale μ mp d) (hg : Measurable[mp] g)
    (h0 : ∀ x, 0 ≤ g x) (h1 : ∀ x, g x ≤ 1) (hS : MeasurableSet S) (hC : MeasurableSet[mp] C)
    (h2 : ∀ᵐ x ∂μ, x ∈ C → ∀ m i, x ∈ d m i → dya m i < g x → x ∈ S)
    (h3 : ∀ᵐ x ∂μ, x ∈ C → x ∈ S → ∃ m i, x ∈ d m i ∧ dya m i ≤ g x) (m : ℕ) :
    |μ.real (C ∩ S) - ∫ x in C, g x ∂μ| ≤ 2 / 2 ^ m := by
  have hpos : (0 : ℝ) < 2 ^ m := by positivity
  let c (i : ℕ) : Set X := C ∩ {x | ⌊g x * 2 ^ m⌋₊ = i}
  have hcp (i : ℕ) : MeasurableSet[mp] (c i) := by
    have : Measurable[mp] fun x ↦ ⌊g x * 2 ^ m⌋₊ := Nat.measurable_floor.comp (hg.mul_const _)
    exact hC.inter (this (measurableSet_singleton i))
  have hcm (i : ℕ) : MeasurableSet (c i) := hp _ (hcp i)
  have hcd : Pairwise (Function.onFun Disjoint c) := fun i j hij ↦
    Set.disjoint_left.mpr fun x hx hx' ↦ hij (hx.2.symm.trans hx'.2)
  have hcU : C = ⋃ i ∈ Finset.range (2 ^ m + 1), c i := by
    ext x
    simp only [Set.mem_iUnion, Finset.mem_range, exists_prop, c, Set.mem_inter_iff, Set.mem_ofPred]
    refine ⟨fun h ↦ ⟨_, ?_, h, rfl⟩, fun ⟨_, _, h, _⟩ ↦ h⟩
    have : ⌊g x * 2 ^ m⌋₊ ≤ 2 ^ m := by
      refine Nat.floor_le_of_le ?_
      push_cast
      nlinarith [h1 x]
    omega
  have hgi : Integrable g μ := by
    refine Integrable.of_bound (hg.mono hp le_rfl).aestronglyMeasurable 1 (.of_forall fun x ↦ ?_)
    rw [Real.norm_eq_abs, abs_of_nonneg (h0 x)]
    exact h1 x
  have hfl {x : X} {i : ℕ} (hx : x ∈ c i) : dya m i ≤ g x ∧ g x < dya m (i + 1) := by
    have h : ⌊g x * 2 ^ m⌋₊ = i := hx.2
    rw [Nat.floor_eq_iff (by have := h0 x; positivity)] at h
    simp only [dya, div_le_iff₀ hpos, lt_div_iff₀ hpos]
    push_cast
    exact h
  have hstep (i : ℕ) (hi : i ≤ 2 ^ m) :
      |μ.real (c i ∩ S) - ∫ x in c i, g x ∂μ| ≤ 2 / 2 ^ m * μ.real (c i) := by
    have hdy : dya m (i + 1) = dya m i + 1 / 2 ^ m := by
      simp only [dya]
      push_cast
      ring
    have hm0 : 0 ≤ μ.real (c i) := measureReal_nonneg
    -- the integral
    have hI1 : dya m i * μ.real (c i) ≤ ∫ x in c i, g x ∂μ := by
      have := setIntegral_mono_on (μ := μ) (s := c i) (f := fun _ ↦ dya m i) (g := g)
        integrableOn_const hgi.integrableOn (hcm i) fun x hx ↦ (hfl hx).1
      simpa [mul_comm] using this
    have hI2 : ∫ x in c i, g x ∂μ ≤ dya m (i + 1) * μ.real (c i) := by
      have := setIntegral_mono_on (μ := μ) (s := c i) (f := g) (g := fun _ ↦ dya m (i + 1))
        hgi.integrableOn integrableOn_const (hcm i) fun x hx ↦ (hfl hx).2.le
      simpa [mul_comm] using this
    -- the event
    have hS1 : μ.real (c i ∩ S) ≤ dya m (i + 1) * μ.real (c i) := by
      rcases hi.eq_or_lt with rfl | hi
      · refine (measureReal_mono Set.inter_subset_left).trans (le_mul_of_one_le_left hm0 ?_)
        rw [dya, le_div_iff₀ hpos]
        push_cast
        linarith
      · rw [← hd.indep m (i + 1) hi _ (hcp i)]
        refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
        filter_upwards [h3] with x h3 ⟨hx, hxS⟩
        obtain ⟨m', i', hx', hle⟩ := h3 hx.1 hxS
        exact ⟨hx, hd.mono _ _ _ _ (hle.trans (hfl hx).2.le) hx'⟩
    have hS2 : (dya m i - 1 / 2 ^ m) * μ.real (c i) ≤ μ.real (c i ∩ S) := by
      rcases i with _ | i
      · refine le_trans (mul_nonpos_of_nonpos_of_nonneg ?_ hm0) measureReal_nonneg
        simp [dya]
      · have : dya m (i + 1) - 1 / 2 ^ m = dya m i := by
          simp only [dya]
          push_cast
          ring
        rw [this, ← hd.indep m i (by omega) _ (hcp _)]
        refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
        filter_upwards [h2] with x h2 ⟨hx, hxd⟩
        refine ⟨hx, h2 hx.1 m i hxd (lt_of_lt_of_le ?_ (hfl hx).1)⟩
        simp only [dya]
        gcongr
        exact Nat.lt_succ_self i
    have : 2 / 2 ^ m * μ.real (c i) = 2 * (1 / 2 ^ m * μ.real (c i)) := by ring
    have h5 : 0 ≤ 1 / 2 ^ m * μ.real (c i) := by positivity
    rw [hdy] at hI2 hS1
    rw [this, abs_le]
    constructor <;> nlinarith
  have e1 : μ.real (C ∩ S) = ∑ i ∈ Finset.range (2 ^ m + 1), μ.real (c i ∩ S) := by
    conv_lhs => rw [hcU, Set.iUnion₂_inter]
    exact measureReal_biUnion_finset (fun i _ j _ hij ↦
      (hcd hij).mono Set.inter_subset_left Set.inter_subset_left) fun i _ ↦ (hcm i).inter hS
  have e2 : ∫ x in C, g x ∂μ = ∑ i ∈ Finset.range (2 ^ m + 1), ∫ x in c i, g x ∂μ := by
    conv_lhs => rw [hcU]
    exact integral_biUnion_finset _ (fun i _ ↦ hcm i) (fun i _ j _ hij ↦ hcd hij)
      fun i _ ↦ hgi.integrableOn
  have e3 : ∑ i ∈ Finset.range (2 ^ m + 1), μ.real (c i) = μ.real C := by
    conv_rhs => rw [hcU]
    exact (measureReal_biUnion_finset (fun i _ j _ hij ↦ hcd hij) fun i _ ↦ hcm i).symm
  rw [e1, e2, ← Finset.sum_sub_distrib]
  calc _ ≤ ∑ i ∈ Finset.range (2 ^ m + 1), 2 / 2 ^ m * μ.real (c i) :=
        (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i hi ↦
          hstep i (Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)))
    _ = 2 / 2 ^ m * μ.real C := by rw [← Finset.mul_sum, e3]
    _ ≤ _ := mul_le_of_le_one_right (by positivity) measureReal_le_one

/-- **A random threshold.** Let `g` be measurable for a `σ`-algebra which is independent of a scale.
If an event contains the points at which the scale starts below `g`, and only points at which it
starts at `g` or below, then its probability inside an event of the `σ`-algebra is the integral of
`g`. -/
theorem IsScale.measureReal_inter (hp : mp ≤ m0) (hd : IsScale μ mp d) (hg : Measurable[mp] g)
    (h0 : ∀ x, 0 ≤ g x) (h1 : ∀ x, g x ≤ 1) (hS : MeasurableSet S) (hC : MeasurableSet[mp] C)
    (h2 : ∀ᵐ x ∂μ, x ∈ C → ∀ m i, x ∈ d m i → dya m i < g x → x ∈ S)
    (h3 : ∀ᵐ x ∂μ, x ∈ C → x ∈ S → ∃ m i, x ∈ d m i ∧ dya m i ≤ g x) :
    μ.real (C ∩ S) = ∫ x in C, g x ∂μ := by
  refine sub_eq_zero.mp (abs_nonpos_iff.mp (ge_of_tendsto' (x := Filter.atTop) ?_
    (threshold_le hp hd hg h0 h1 hS hC h2 h3)))
  have := (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num)
    (by norm_num)).const_mul 2
  simpa [div_eq_mul_inv] using this

end TopologyByExample.Forcing.Sampling
