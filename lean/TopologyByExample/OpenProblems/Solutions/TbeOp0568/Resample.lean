/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0568.Coding
public import TopologyByExample.OpenProblems.Solutions.TbeOp0568.Hellinger
public import TopologyByExample.OpenProblems.Solutions.TbeOp0568.Translate

/-!
# Small changes on a single block

All binary translates of a fixed torus point give equivalent measures. A change of one
late block of bits is a small translation on the group of bit sequences. Averaging over
that group and over the torus converts this into the hypothesis needed for the finite
torus estimate. This argument uses the finite obstruction in R. Wang, *Comparisons of
benchmark equivalence relations*, §4, with a direct resampling argument in variation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.EncyclopediaAndHandbook
open MeasureTheory
open scoped BigOperators

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

/-- The probability Haar measure on the product of finite tori. -/
abbrev torusProb : Measure Torus := Measure.addHaarMeasure ⊤

instance : IsProbabilityMeasure torusProb :=
  ⟨Measure.addHaarMeasure_self (K₀ := (⊤ : PositiveCompacts Torus))⟩

private abbrev bitsProb : Measure BitSeq := Measure.addHaarMeasure ⊤

private instance : IsProbabilityMeasure bitsProb :=
  ⟨Measure.addHaarMeasure_self (K₀ := (⊤ : PositiveCompacts BitSeq))⟩

/-- A translation supported on one torus block. -/
def liftBlock (i : ℕ) : Block (width i) →+ Torus where
  toFun := Pi.single (M := fun j ↦ Block (width j)) i
  map_zero' := Pi.single_zero (M := fun j ↦ Block (width j)) i
  map_add' := Pi.single_add (f := fun j ↦ Block (width j)) i

private def bitDelta (i : ℕ) (u : Bits (width i)) : BitSeq := Pi.single i u

private theorem expect_eval (i : ℕ) (g : Bits (width i) → ℝ) :
    (∫ b : BitSeq, g (b i) ∂bitsProb) = 𝔼 u, g u := by
  have hc (u : Bits (width i)) : Continuous (fun b : BitSeq ↦ g (b i + u)) :=
    (continuous_of_discreteTopology (f := fun z ↦ g (z + u))).comp (continuous_apply i)
  have hi (u : Bits (width i)) : Integrable (fun b : BitSeq ↦ g (b i + u)) bitsProb :=
    (hc u).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have he (u : Bits (width i)) :
      (∫ b : BitSeq, g (b i + u) ∂bitsProb) = ∫ b : BitSeq, g (b i) ∂bitsProb := by
    simpa only [Pi.add_apply, bitDelta, Pi.single_eq_same] using
      integral_add_right_eq_self (μ := bitsProb) (fun b : BitSeq ↦ g (b i)) (bitDelta i u)
  have hv (b : BitSeq) : (𝔼 u, g (b i + u)) = 𝔼 u, g u :=
    Fintype.expect_equiv (Equiv.addLeft (b i)) _ _ fun _ ↦ rfl
  calc
    _ = 𝔼 u : Bits (width i), ∫ b : BitSeq, g (b i + u) ∂bitsProb := by
      simp only [he, Finset.expect_const Finset.univ_nonempty]
    _ = ∫ b : BitSeq, (𝔼 u, g (b i + u)) ∂bitsProb := by
      simp only [Finset.expect_eq_sum_div_card, integral_div]
      rw [integral_finsetSum _ fun u _ ↦ hi u]
    _ = _ := by simp [hv]

private theorem cont_steps : Continuous steps := by
  refine continuous_pi fun i ↦ ?_
  exact (continuous_of_discreteTopology (f := basic (m := width i))).comp (continuous_apply i)

private theorem steps_delta (b : BitSeq) (i : ℕ) (u : Bits (width i)) :
    steps (b + bitDelta i u) =
      steps b - liftBlock i (basic (b i)) + liftBlock i (basic (b i + u)) := by
  funext j
  by_cases h : j = i
  · subst j
    simp [steps, bitDelta, liftBlock]
  · simp [steps, bitDelta, liftBlock, Pi.single_eq_of_ne h]

variable (f : Torus → CantorProbMeasure)

private def gap (i : ℕ) (u v : Bits (width i)) : ℝ :=
  ∫ x, tv (f (x + liftBlock i (basic u))) (f (x + liftBlock i (basic v))) ∂torusProb

private def shiftGap (i : ℕ) (u : Bits (width i)) (x : Torus) (b : BitSeq) : ℝ :=
  tv (f (x + steps b)) (f (x + steps (b + bitDelta i u)))

private theorem reduce_gap (i : ℕ) (u : Bits (width i)) (b : BitSeq) :
    (∫ x, shiftGap f i u x b ∂torusProb) = gap f i (b i) (b i + u) := by
  unfold gap
  conv_rhs => rw [← integral_add_right_eq_self _ (steps b - liftBlock i (basic (b i)))]
  apply integral_congr_ae
  refine .of_forall fun x ↦ ?_
  dsimp only [shiftGap]
  rw [steps_delta b i u, add_assoc x, sub_add_cancel, add_assoc x]

variable (hf : ∀ s, Measurable fun x ↦ (f x).val s)
  (he : ∀ x b, EquivMeasure (f x) (f (x + steps b)))

include hf he in
private theorem delta_limit (u : ∀ i, Bits (width i)) :
    Tendsto (fun i ↦ 𝔼 v, gap f i v (v + u i)) atTop (𝓝 0) := by
  have hz : Tendsto (fun i ↦ bitDelta i (u i)) atTop (𝓝 0) := by
    refine tendsto_pi_nhds.mpr fun j ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop j] with i hi
    exact (Pi.single_eq_of_ne (M := fun j ↦ Bits (width j)) hi.ne (u i)).symm
  have hi (i) : Integrable (uncurry (shiftGap f i (u i))) (torusProb.prod bitsProb) := by
    let a : Torus × BitSeq → Torus := fun z ↦ z.1 + steps z.2
    let c : Torus × BitSeq → Torus := fun z ↦ z.1 + steps (z.2 + bitDelta i (u i))
    have ha : Continuous a := continuous_fst.add (cont_steps.comp continuous_snd)
    have hc : Continuous c :=
      continuous_fst.add (cont_steps.comp (continuous_snd.add continuous_const))
    exact Integrable.of_bound (measurable_tv (f := f ∘ a) (g := f ∘ c)
      (fun s ↦ (hf s).comp ha.measurable)
      (fun s ↦ (hf s).comp hc.measurable)).aestronglyMeasurable 2
      (.of_forall fun _ ↦ tv_norm_le _ _)
  have hlim (x) : Tendsto (fun i ↦ ∫ b, shiftGap f i (u i) x b ∂bitsProb) atTop (𝓝 0) := by
    refine tv_shift (P := bitsProb) (f := fun b ↦ f (x + steps b)) ?_ (f x) (he x) hz
    exact fun s ↦ (hf s).comp (continuous_const.add cont_steps).measurable
  have h : Tendsto (fun i ↦ ∫ x, ∫ b, shiftGap f i (u i) x b ∂bitsProb ∂torusProb)
      atTop (𝓝 0) := by
    rw [← integral_zero Torus ℝ (μ := torusProb)]
    refine tendsto_integral_of_dominated_convergence (fun _ ↦ 2)
      (fun i ↦ (hi i).integral_prod_left.1) (integrable_const _)
      (fun i ↦ .of_forall fun x ↦ ?_) (.of_forall hlim)
    refine (norm_integral_le_integral_norm _).trans ?_
    exact (integral_mono_of_nonneg (Eventually.of_forall fun _ ↦ norm_nonneg _)
      (integrable_const (2 : ℝ)) (Eventually.of_forall fun _ ↦ tv_norm_le _ _)).trans
      (by simp)
  refine h.congr' (.of_forall fun i ↦ ?_)
  dsimp only
  rw [integral_integral_swap (hi i), ← expect_eval i (fun v ↦ gap f i v (v + u i))]
  exact integral_congr_ae (.of_forall (reduce_gap f i (u i)))

include hf he in
private theorem gap_limit : Tendsto (fun i ↦ 𝔼 u, 𝔼 v, gap f i u v) atTop (𝓝 0) := by
  let g (i : ℕ) (u : Bits (width i)) := 𝔼 v, gap f i v (v + u)
  choose u _ hu using fun i ↦ Finset.exists_max_image Finset.univ (g i) Finset.univ_nonempty
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    (delta_limit f hf he u) ?_ ?_
  · intro i
    exact Finset.expect_nonneg fun _ _ ↦ Finset.expect_nonneg fun _ _ ↦
      integral_nonneg fun _ ↦ tv_nonneg _ _
  · intro i
    have heq (v : Bits (width i)) : (𝔼 w, gap f i v (v + w)) = 𝔼 w, gap f i v w :=
      Fintype.expect_equiv (Equiv.addLeft v) _ _ fun _ ↦ rfl
    change (𝔼 v, 𝔼 w, gap f i v w) ≤ g i (u i)
    simp_rw [← heq]
    rw [Finset.expect_comm]
    exact Finset.expect_le Finset.univ_nonempty (hu i)

include hf he in
/-- In each block choose a half-turn whose expected variation tends to zero. -/
theorem small_half_turns :
    ∃ j : ∀ i, Fin (width i ^ 2), Tendsto
      (fun i ↦ ∫ x, tv (f x) (f (x + liftBlock i (half (j i)))) ∂torusProb)
      atTop (𝓝 0) := by
  choose j hj using fun i ↦ tv_block_bound torusProb (width_even i) (liftBlock i) f hf
  refine ⟨j, ?_⟩
  have ht := (gap_limit f hf he).const_mul (10 : ℝ)
  rw [mul_zero] at ht
  have hs := (Real.continuous_sqrt.tendsto _).comp ht
  simp only [Real.sqrt_zero] at hs
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hs ?_ ?_
  · exact fun i ↦ integral_nonneg fun _ ↦ tv_nonneg _ _
  · intro i
    refine (Real.le_sqrt_of_sq_le (hj i))

end TopologyByExample.OpenProblems.Solutions.TbeOp0568
