/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0568.TV
public import TopologyByExample.OpenProblems.Solutions.TbeOp0568.Variation
public import Mathlib.MeasureTheory.Function.ContinuousMapDense
public import Mathlib.MeasureTheory.Measure.Haar.Unique
public import Mathlib.MeasureTheory.Integral.DominatedConvergence
public import Mathlib.MeasureTheory.Group.Integral
import Mathlib.MeasureTheory.Function.LpSpace.InfiniteSum

/-!
# Translations of measurable families of probabilities

Scalar translation is continuous in mean. For countably many functions at once, a
subsequence converges almost everywhere. Apply this to the distances to a countable dense
set in one class of equivalent measures to obtain translation continuity in variation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.EncyclopediaAndHandbook
open MeasureTheory
open scoped BigOperators

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

theorem tv_triangle (a b c : CantorProbMeasure) : tv a c ≤ tv a b + tv b c := by
  refine le_of_tendsto_of_tendsto (tv_tendsto a c)
    ((tv_tendsto a b).add (tv_tendsto b c)) (.of_forall fun k ↦ ?_)
  change tvk k a c ≤ tvk k a b + tvk k b c
  unfold tvk
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_le_sum fun _ _ ↦ abs_sub_le _ _ _

theorem tv_swap (a b : CantorProbMeasure) : tv a b = tv b a := by
  refine tendsto_nhds_unique (tv_tendsto a b) ((tv_tendsto b a).congr' ?_)
  exact .of_forall fun k ↦ Finset.sum_congr rfl fun _ _ ↦ abs_sub_comm _ _

theorem tv_norm_le (a b : CantorProbMeasure) : ‖tv a b‖ ≤ 2 := by
  rw [Real.norm_of_nonneg (tv_nonneg a b)]
  exact tv_le_two _ _

variable {G : Type} [MeasurableSpace G] {P : Measure G}

/-- Summability of expected absolute values gives pointwise summability almost everywhere. -/
theorem ae_sum_norm {f : ℕ → G → ℝ} (hf : ∀ n, Integrable (f n) P)
    (hs : Summable fun n ↦ ∫ x, ‖f n x‖ ∂P) :
    ∀ᵐ x ∂P, Summable fun n ↦ ‖f n x‖ := by
  apply summable_norm_of_tsum_eLpNorm_ne_top (p := 1) le_rfl
  have he (n : ℕ) : eLpNorm (f n) 1 P = ENNReal.ofReal (∫ x, ‖f n x‖ ∂P) := by
    rw [eLpNorm_one_eq_lintegral_eNorm (hf n).1, ofReal_integral_norm_eq_lintegral_eNorm (hf n)]
  simp only [he, ← ENNReal.ofReal_tsum_of_nonneg
    (fun n ↦ integral_nonneg fun x ↦ norm_nonneg (f n x)) hs]
  exact ENNReal.ofReal_ne_top

variable [AddCommGroup G] [TopologicalSpace G] [CompactSpace G] [T2Space G]
  [IsTopologicalAddGroup G] [BorelSpace G] [IsProbabilityMeasure P] [P.IsAddRightInvariant]
  [P.Regular]

omit [CompactSpace G] [T2Space G] [IsProbabilityMeasure P] [P.Regular] in
private lemma int_shift {f : G → ℝ} (hf : Integrable f P) (z : G) :
    Integrable (fun x ↦ f (x + z)) P :=
  ((measurePreserving_add_right P z).integrable_comp hf.1).mpr hf

omit [T2Space G] [P.IsAddRightInvariant] [P.Regular] in
private lemma continuous_shift {g : G → ℝ} (hg : Continuous g)
    {z : ℕ → G} {b : G} (hz : Tendsto z atTop (𝓝 b)) :
    Tendsto (fun n ↦ ∫ x, ‖g (x + z n) - g (x + b)‖ ∂P) atTop (𝓝 0) := by
  obtain ⟨C, hc⟩ := isCompact_univ.bddAbove_image hg.norm.continuousOn
  have hb (x) : ‖g x‖ ≤ C := hc (mem_image_of_mem _ (mem_univ x))
  rw [← integral_zero G ℝ (μ := P)]
  refine tendsto_integral_of_dominated_convergence (fun _ ↦ C + C)
    (fun n ↦ Continuous.aestronglyMeasurable (by fun_prop)) (integrable_const _)
    (fun n ↦ .of_forall fun x ↦ ?_) (.of_forall fun x ↦ ?_)
  · rw [norm_norm]
    exact norm_sub_le_of_le (hb _) (hb _)
  · exact tendsto_iff_norm_sub_tendsto_zero.mp
      ((hg.tendsto _).comp (tendsto_const_nhds.add hz))

private lemma scalar_shift {f : G → ℝ} (hf : Integrable f P)
    {z : ℕ → G} {b : G} (hz : Tendsto z atTop (𝓝 b)) :
    Tendsto (fun n ↦ ∫ x, ‖f (x + z n) - f (x + b)‖ ∂P) atTop (𝓝 0) := by
  refine tendsto_order.mpr ⟨fun _ h ↦ .of_forall fun _ ↦ h.trans_le
    (integral_nonneg fun _ ↦ norm_nonneg _), fun ε hε ↦ ?_⟩
  obtain ⟨g, -, he, hg, hgi⟩ :=
    hf.exists_hasCompactSupport_integral_sub_le (show 0 < ε / 4 by positivity)
  filter_upwards [((continuous_shift (P := P) hg hz).eventually
    (gt_mem_nhds (show (0 : ℝ) < ε / 2 by positivity)))] with n hn
  let F (u : G) := fun x ↦ ‖f (x + u) - g (x + u)‖
  let D := fun x ↦ ‖g (x + z n) - g (x + b)‖
  have hi (u) : Integrable (F u) P := ((int_shift hf u).sub (int_shift hgi u)).norm
  have hd : Integrable D P := ((int_shift hgi _).sub (int_shift hgi _)).norm
  have hb (u) : (∫ x, F u x ∂P) ≤ ε / 4 :=
    (integral_add_right_eq_self (fun x ↦ ‖f x - g x‖) u).trans_le he
  have hn' : (∫ x, D x ∂P) < ε / 2 := hn
  refine lt_of_le_of_lt (integral_mono ((int_shift hf _).sub (int_shift hf _)).norm
    (((hi (z n)).add hd).add (hi b)) ?_) ?_
  · intro x
    change ‖_ - _‖ ≤ F _ x + D x + F _ x
    simpa only [F, D, dist_eq_norm, norm_sub_rev (g (x + b)) (f (x + b))] using
      dist_triangle4 (f (x + z n)) (g (x + z n)) (g (x + b)) (f (x + b))
  · rw [integral_add' ((hi _).add hd) (hi _), integral_add' (hi _) hd]
    linarith [hb (z n), hb b]

/-- One subsequence works simultaneously for countably many scalar coordinates. -/
theorem shift_subsequence {ι : Type} [Countable ι] {f : ι → G → ℝ}
    (hf : ∀ i, Integrable (f i) P) {z : ℕ → G} {b : G} (hz : Tendsto z atTop (𝓝 b)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ᵐ x ∂P, ∀ i,
      Tendsto (fun n ↦ f i (x + z (φ n))) atTop (𝓝 (f i (x + b))) := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat ι
  let D (i : ι) (n : ℕ) := fun x ↦ f i (x + z n) - f i (x + b)
  have h (n : ℕ) : ∀ᶠ j in atTop, ∀ i ∈ e ⁻¹' Iic n,
      (∫ x, ‖D i j x‖ ∂P) < (1 / 2 : ℝ) ^ n := by
    apply (eventually_all_finite ((finite_Iic n).preimage he.injOn)).mpr
    intro i _
    exact (scalar_shift (hf i) hz).eventually (gt_mem_nhds (by positivity))
  obtain ⟨φ, hm, hφ⟩ := extraction_forall_of_eventually h
  refine ⟨φ, hm, ae_all_iff.mpr fun i ↦ ?_⟩
  have hs : Summable fun n ↦ ∫ x, ‖D i (φ n) x‖ ∂P := by
    apply (summable_geometric_of_lt_one (r := (1/2 : ℝ)) (by norm_num) (by norm_num)
      ).of_norm_bounded_eventually
    rw [Nat.cofinite_eq_atTop]
    filter_upwards [eventually_ge_atTop (e i)] with n hn
    rw [Real.norm_of_nonneg (integral_nonneg fun x ↦ norm_nonneg _)]
    exact (hφ n i hn).le
  have hi (n) : Integrable (D i (φ n)) P :=
    (int_shift (hf i) _).sub (int_shift (hf i) _)
  filter_upwards [ae_sum_norm hi hs] with x hx
  exact tendsto_iff_norm_sub_tendsto_zero.mpr hx.tendsto_atTop_zero

/-- Variation distances to the original code tend to zero in mean for translations by
a null sequence whenever all values are equivalent to one fixed probability. -/
theorem tv_shift {f : G → CantorProbMeasure}
    (hf : ∀ s, Measurable fun x ↦ (f x).val s)
    (μ : CantorProbMeasure) (he : ∀ x, EquivMeasure μ (f x))
    {z : ℕ → G} (hz : Tendsto z atTop (𝓝 0)) :
    Tendsto (fun n ↦ ∫ x, tv (f x) (f (x + z n)) ∂P) atTop (𝓝 0) := by
  obtain ⟨c, hc⟩ := tv_dense μ
  let g (i : ℕ) (x : G) := tv (f x) (c i)
  have hi (i) : Integrable (g i) P :=
    Integrable.of_bound (measurable_tv (f := f) (g := fun _ ↦ c i) hf
      (fun _ ↦ measurable_const)).aestronglyMeasurable 2 (.of_forall fun _ ↦ tv_norm_le _ _)
  by_contra h
  obtain ⟨U, hu, hbad⟩ := not_tendsto_iff_exists_frequently_notMem.mp h
  obtain ⟨ψ, hm, hψ⟩ := extraction_of_frequently_atTop hbad
  obtain ⟨φ, hl, hφ⟩ := shift_subsequence hi (hz.comp hm.tendsto_atTop)
  let F := fun n x ↦ tv (f x) (f (x + z (ψ (φ n))))
  have hlim : ∀ᵐ x ∂P, Tendsto (fun n ↦ F n x) atTop (𝓝 0) := by
    filter_upwards [hφ] with x hx
    refine tendsto_order.mpr ⟨fun _ ha ↦ .of_forall fun _ ↦ ha.trans_le
      (tv_nonneg _ _), fun ε hε ↦ ?_⟩
    obtain ⟨i, hci⟩ := hc _ (he x) (ε / 2) (by positivity)
    have hlt : g i (x + 0) < ε / 2 := by simpa [g] using hci
    filter_upwards [(hx i).eventually (gt_mem_nhds hlt)] with n hn
    refine (tv_triangle _ (c i) _).trans_lt ?_
    rw [tv_swap (c i)]
    exact add_halves ε ▸ add_lt_add hci hn
  have ht : Tendsto (fun n ↦ ∫ x, F n x ∂P) atTop (𝓝 0) := by
    rw [← integral_zero G ℝ (μ := P)]
    refine tendsto_integral_of_dominated_convergence (fun _ ↦ 2) (fun n ↦ ?_)
      (integrable_const _) (fun n ↦ .of_forall fun _ ↦ tv_norm_le _ _) hlim
    exact (measurable_tv (f := f) (g := fun x ↦ f (x + z (ψ (φ n)))) hf
      fun s ↦ (hf s).comp (continuous_id.add continuous_const).measurable).aestronglyMeasurable
  obtain ⟨n, hn⟩ := (ht.eventually hu).exists
  exact hψ (φ n) hn

end TopologyByExample.OpenProblems.Solutions.TbeOp0568
