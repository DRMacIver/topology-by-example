/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0568.HellingerLevel
public import Mathlib.MeasureTheory.Group.Integral
public import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# Variation under cyclic translations

Integrate the finite Hellinger bound and use translation invariance to remove
the average over the block. Dominated convergence passes from finite cylinder
partitions to variation on Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

open MeasureTheory Finset
open scoped BigOperators

variable {Ω : Type} [AddCommGroup Ω] [MeasurableSpace Ω] [MeasurableAdd Ω]
variable (P : Measure Ω) [IsProbabilityMeasure P] [P.IsAddRightInvariant]

omit [AddCommGroup Ω] [MeasurableAdd Ω] [P.IsAddRightInvariant] [IsProbabilityMeasure P] in
private theorem mean_int {ι : Type} [Fintype ι] {f : ι → Ω → ℝ}
    (hf : ∀ i, Integrable (f i) P) :
    Integrable (fun x => 𝔼 i, f i x) P ∧
      (∫ x, 𝔼 i, f i x ∂P) = 𝔼 i, ∫ x, f i x ∂P := by
  simp only [Fintype.expect_eq_sum_div_card]
  refine ⟨(integrable_finsetSum _ (fun i _ => hf i)).div_const _, ?_⟩
  rw [integral_div, integral_finsetSum univ (fun i _ => hf i)]

omit [AddCommGroup Ω] [MeasurableAdd Ω] [P.IsAddRightInvariant] in
private theorem sq_integral {f : Ω → ℝ} (hf : Integrable f P)
    (hs : Integrable (fun x => (f x) ^ 2) P) :
    (∫ x, f x ∂P) ^ 2 ≤ ∫ x, (f x) ^ 2 ∂P := by
  let c := ∫ x, f x ∂P
  have h := integral_mono
    ((hf.const_mul (2 * c)).sub (integrable_const (c ^ 2))) hs
    (fun x => show 2 * c * f x - c ^ 2 ≤ f x ^ 2 by nlinarith [sq_nonneg (f x - c)])
  simp only [Pi.sub_apply, integral_sub (hf.const_mul (2 * c)) (integrable_const (c ^ 2)),
    integral_const_mul, integral_const, probReal_univ, one_smul, c] at h
  linarith

variable {m : ℕ} [NeZero m] (lift : Block m →+ Ω)

omit [IsProbabilityMeasure P] in
private theorem integrate_avg {ι κ ζ : Type} [Fintype ι] [Fintype κ] [Fintype ζ]
    (L : ι → Ω → ℝ) (R : κ → ζ → Ω → ℝ)
    (hL : ∀ j, Integrable (L j) P) (hR : ∀ u v, Integrable (R u v) P)
    (h : ∀ x, (𝔼 j, 𝔼 z, L j (x + lift z)) ≤
      10 * (𝔼 u, 𝔼 v, 𝔼 z, R u v (x + lift z))) :
    (𝔼 j, ∫ x, L j x ∂P) ≤ 10 * (𝔼 u, 𝔼 v, ∫ x, R u v x ∂P) := by
  let avg := fun (g : Ω → ℝ) (x : Ω) => 𝔼 z, g (x + lift z)
  have hm (g : Ω → ℝ) (hg : Integrable g P) :
      Integrable (avg g) P ∧ (∫ x, avg g x ∂P) = ∫ x, g x ∂P := by
    have hi (z : Block m) : Integrable (fun x => g (x + lift z)) P :=
      (measurePreserving_add_right P (lift z)).integrable_comp_of_integrable hg
    refine ⟨(mean_int P hi).1, (mean_int P hi).2.trans ?_⟩
    simp_rw [integral_add_right_eq_self g, Fintype.expect_const]
  have hl (j) := (hm _ (hL j)).1
  have hr (u v) := (hm _ (hR u v)).1
  have hr' (u) := (mean_int P (hr u)).1
  have hi := integral_mono (mean_int P hl).1 ((mean_int P hr').1.const_mul 10) h
  rw [(mean_int P hl).2, integral_const_mul, (mean_int P hr').2] at hi
  simp_rw [fun u => (mean_int P (hr u)).2, fun j => (hm _ (hL j)).2,
    fun u v => (hm _ (hR u v)).2] at hi
  exact hi

/-- A block contains a half-turn whose mean variation is controlled by the
expected discrepancy between two independent binary translations. -/
theorem tv_block_bound (hm : Even m) (lift : Block m →+ Ω)
    (f : Ω → CantorProbMeasure) (hf : ∀ s, Measurable (fun x => (f x).val s)) :
    ∃ j : Fin (m ^ 2), (∫ x, tv (f x) (f (x + lift (half j))) ∂P) ^ 2 ≤
      (10 : ℝ) * (𝔼 u : Bits m, 𝔼 v : Bits m,
        ∫ x, tv (f (x + lift (basic u))) (f (x + lift (basic v))) ∂P) := by
  let G := fun (j : Fin (m ^ 2)) (k : ℕ) (x : Ω) => tvk k (f x) (f (x + lift (half j)))
  let R := fun (u v : Bits m) (x : Ω) =>
    tv (f (x + lift (basic u))) (f (x + lift (basic v)))
  have hshift (z : Block m) (s) : Measurable (fun x => (f (x + lift z)).val s) :=
    (hf s).comp (measurable_add_const (lift z))
  have hR (u v) : Integrable (R u v) P := by
    apply Integrable.of_bound (measurable_tv (f := fun x => f (x + lift (basic u)))
      (g := fun x => f (x + lift (basic v))) (hshift _) (hshift _)).aestronglyMeasurable 2
    exact ae_of_all _ fun x => by
      rw [Real.norm_eq_abs, abs_of_nonneg (tv_nonneg _ _)]
      exact tv_le_two _ _
  have hG (j k) : Measurable (G j k) :=
    measurable_tvk k (g := fun x => f (x + lift (half j))) hf (hshift _)
  have hG2 (j k) (x : Ω) : ‖G j k x‖ ≤ 2 := by
    rw [Real.norm_eq_abs, abs_of_nonneg (tvk_nonneg _ _ _)]
    exact tvk_le_two _ _ _
  have hb (k : ℕ) : (𝔼 j, (∫ x, G j k x ∂P) ^ 2) ≤
      10 * (𝔼 u, 𝔼 v, ∫ x, R u v x ∂P) := by
    have hi (j) : Integrable (G j k) P :=
      .of_bound (hG j k).aestronglyMeasurable 2 (ae_of_all _ (hG2 j k))
    have hi' (j) : Integrable (fun x => (G j k x) ^ 2) P := by
      apply Integrable.of_bound ((hG j k).pow_const 2).aestronglyMeasurable 4
      refine ae_of_all _ fun x => ?_
      rw [norm_pow]
      nlinarith [hG2 j k x, norm_nonneg (G j k x)]
    refine (expect_le_expect fun j _ => sq_integral P (hi j) (hi' j)).trans ?_
    refine integrate_avg P lift _ R hi' hR fun x => ?_
    simpa only [G, R, map_add, add_assoc] using tvk_block hm (fun z => f (x + lift z)) k
  have ht (j : Fin (m ^ 2)) : Tendsto (fun k => (∫ x, G j k x ∂P) ^ 2) atTop
      (𝓝 ((∫ x, tv (f x) (f (x + lift (half j))) ∂P) ^ 2)) := by
    refine (tendsto_integral_of_dominated_convergence (fun _ => (2 : ℝ))
      (fun k => (hG j k).aestronglyMeasurable) (integrable_const _)
      (fun k => ae_of_all _ (hG2 j k)) ?_).pow 2
    exact ae_of_all _ fun _ => tv_tendsto _ _
  suffices (𝔼 j, (∫ x, tv (f x) (f (x + lift (half j))) ∂P) ^ 2) ≤
      10 * (𝔼 u, 𝔼 v, ∫ x, R u v x ∂P) by
    obtain ⟨j, _, hj⟩ := exists_le_of_expect_le univ_nonempty this
    exact ⟨j, hj⟩
  refine le_of_tendsto ?_ (Eventually.of_forall (f := atTop) hb)
  simp only [Fintype.expect_eq_sum_div_card]
  exact (tendsto_finsetSum univ fun j _ => ht j).div_const _

end TopologyByExample.OpenProblems.Solutions.TbeOp0568
