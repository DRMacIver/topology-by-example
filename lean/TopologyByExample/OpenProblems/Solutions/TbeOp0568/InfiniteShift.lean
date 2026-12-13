/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0568.Resample

/-!
# Summing a subsequence of half-turns

Following the obstruction in R. Wang, *Comparisons of benchmark equivalence relations*, §4,
we build a translation with infinitely many half-turns. We pass to the limit one cylinder
level at a time and use translation invariance once more for the reverse null-set inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.EncyclopediaAndHandbook
open MeasureTheory
open scoped BigOperators

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

private lemma half_twice (i : ℕ) (j : Fin (width i ^ 2)) :
    half (m := width i) j + half j = 0 := by
  have he : width i / 2 + width i / 2 = width i := by
    rw [← two_mul, Nat.two_mul_div_two_of_even (width_even i)]
  unfold half
  rw [← Pi.single_add, ← Nat.cast_add, he, ZMod.natCast_self, Pi.single_zero]

private lemma half_series (j : ∀ i, Fin (width i ^ 2)) {φ : ℕ → ℕ} (hm : StrictMono φ) :
    let b := fun n ↦ liftBlock (φ n) (half (j (φ n)))
    let z := fun n ↦ ∑ k ∈ Finset.range n, b k
    (∀ n, {i | z n i ≠ 0}.Finite) ∧
    ∃ a : Torus, Tendsto z atTop (𝓝 a) ∧ a + a = 0 ∧
      {i | ∃ k : Fin (width i ^ 2), a i = half k}.Infinite := by
  classical
  intro b z
  let a : Torus := fun i ↦ if i ∈ range φ then half (j i) else 0
  have hz (n i : ℕ) (hi : i ∉ φ '' (Finset.range n : Set ℕ)) : z n i = 0 := by
    unfold z
    rw [Finset.sum_apply]
    refine Finset.sum_eq_zero fun k hk ↦ ?_
    exact Pi.single_eq_of_ne (M := fun i ↦ Block (width i))
      (show i ≠ φ k from fun h ↦ hi ⟨k, hk, h.symm⟩) _
  refine ⟨fun n ↦ ((Finset.range n).finite_toSet.image φ).subset fun i hi ↦
    by_contra fun h ↦ hi (hz n i h), a, tendsto_pi_nhds.mpr ?_, ?_, ?_⟩
  · intro i
    apply tendsto_const_nhds.congr'
    by_cases hi : i ∈ range φ
    · obtain ⟨k, rfl⟩ := hi
      filter_upwards [eventually_gt_atTop k] with n hn
      dsimp only [z]
      rw [Finset.sum_apply, Finset.sum_eq_single_of_mem k (Finset.mem_range.mpr hn)]
      · simp [a, b, liftBlock]
      · intro l _ hl
        exact Pi.single_eq_of_ne (M := fun i ↦ Block (width i))
          (hm.injective.ne hl.symm) _
    · exact .of_forall fun n ↦ by
        change a i = z n i
        rw [hz n i (fun h ↦ hi (image_subset_range _ _ h))]
        exact ite_eq_right hi
  · funext i
    simp only [Pi.add_apply, a, Pi.zero_apply]
    split
    · exact half_twice i _
    · exact add_zero _
  · exact (infinite_range_of_injective hm.injective).mono fun i hi ↦
      ⟨j i, ite_eq_left hi⟩

private lemma cylinder_bound (μ : CantorProbMeasure) (s : List Bool) : ‖μ.val s‖ ≤ 1 := by
  rw [Real.norm_of_nonneg (μ.property.1 _)]
  have h := Finset.single_le_sum (f := fun t : Fin s.length → Bool ↦ μ.val (List.ofFn t))
    (fun t _ ↦ μ.property.1 _) (Finset.mem_univ s.get)
  rw [level_sum, List.ofFn_get] at h
  exact h

private lemma tv_self_zero (μ : CantorProbMeasure) : tv μ μ = 0 := by
  have h : Tendsto (fun k ↦ tvk k μ μ) atTop (𝓝 0) := by
    simp [tvk]
  exact tendsto_nhds_unique (tv_tendsto _ _) h

private lemma tv_of_coordinate_limit (f : ℕ → CantorProbMeasure) (μ : CantorProbMeasure)
    {φ : ℕ → ℕ} (hm : StrictMono φ)
    (hc : ∀ s, Tendsto (fun n ↦ (f (φ n)).val s) atTop (𝓝 (μ.val s)))
    (hf : Summable fun n ↦ tv (f n) (f (n + 1))) :
    Tendsto (fun n ↦ tv (f n) μ) atTop (𝓝 0) := by
  let d := fun n ↦ tv (f n) (f (n + 1))
  let S := fun n ↦ ∑ k ∈ Finset.range n, d k
  let T := ∑' k, d k
  have hsum (n m : ℕ) (hn : n ≤ m) : tv (f n) (f m) + S n ≤ S m := by
    induction m, hn using Nat.le_induction with
    | base => simp [tv_self_zero]
    | succ m _ ih =>
      have he : S (m + 1) = S m + tv (f m) (f (m + 1)) := Finset.sum_range_succ d m
      linarith [tv_triangle (f n) (f m) (f (m + 1))]
  have hb (n : ℕ) : tv (f n) μ ≤ T - S n := by
    apply le_of_tendsto (tv_tendsto (f n) μ)
    refine .of_forall fun k ↦ ?_
    have hk : Tendsto (fun m ↦ tvk k (f n) (f (φ m))) atTop (𝓝 (tvk k (f n) μ)) := by
      unfold tvk
      exact tendsto_finsetSum _ fun s _ ↦ (tendsto_const_nhds.sub (hc (List.ofFn s))).abs
    apply le_of_tendsto hk
    filter_upwards [hm.tendsto_atTop.eventually (eventually_ge_atTop n)] with m hm'
    apply le_sub_iff_add_le.mpr
    exact (add_le_add_left (tvk_le k (f n) (f (φ m))) _).trans
      ((hsum n (φ m) hm').trans (hf.sum_le_tsum _ fun _ _ ↦ tv_nonneg _ _))
  have ht : Tendsto S atTop (𝓝 T) := hf.hasSum.tendsto_sum_nat
  have hsub := (tendsto_const_nhds (x := T)).sub ht
  rw [sub_self] at hsub
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hsub
    (fun _ ↦ tv_nonneg _ _) hb

variable (f : Torus → CantorProbMeasure) (hf : ∀ s, Measurable fun x ↦ (f x).val s)

include hf in
private lemma variation_limit (b : ℕ → Torus)
    (hb : Summable fun n ↦ ∫ x, tv (f x) (f (x + b n)) ∂torusProb)
    {a : Torus} (ha : Tendsto (fun n ↦ ∑ k ∈ Finset.range n, b k) atTop (𝓝 a)) :
    ∀ᵐ x ∂torusProb, Tendsto
      (fun n ↦ tv (f (x + ∑ k ∈ Finset.range n, b k)) (f (x + a))) atTop (𝓝 0) := by
  let z (n) := ∑ k ∈ Finset.range n, b k
  let D (n : ℕ) (x : Torus) := tv (f (x + z n)) (f (x + z (n + 1)))
  have hD (n : ℕ) : Integrable (D n) torusProb := by
    apply Integrable.of_bound _ 2 (.of_forall fun _ ↦ tv_norm_le _ _)
    exact (measurable_tv (f := fun x ↦ f (x + z n)) (g := fun x ↦ f (x + z (n + 1)))
      (fun s ↦ (hf s).comp (measurable_id.add measurable_const))
      (fun s ↦ (hf s).comp (measurable_id.add measurable_const))).aestronglyMeasurable
  have hs : Summable fun n ↦ ∫ x, ‖D n x‖ ∂torusProb := by
    apply hb.congr
    intro n
    rw [← integral_add_right_eq_self _ (z n)]
    apply integral_congr_ae
    exact .of_forall fun x ↦ by
      simp only [D, z, Finset.sum_range_succ, Real.norm_of_nonneg (tv_nonneg _ _), add_assoc]
  have hi (s) : Integrable (fun x ↦ (f x).val s) torusProb :=
    .of_bound (hf s).aestronglyMeasurable 1 (.of_forall fun _ ↦ cylinder_bound _ _)
  obtain ⟨φ, hφ, hlim⟩ := shift_subsequence hi ha
  filter_upwards [ae_sum_norm hD hs, hlim] with x hx hcx
  refine tv_of_coordinate_limit (fun n ↦ f (x + z n)) _ hφ hcx ?_
  exact hx.of_norm

include hf in
/-- An equivalence class is hit twice along a translation made of infinitely many half-turns. -/
theorem infinite_half_turns (he : ∀ x b, EquivMeasure (f x) (f (x + steps b)))
    (hfin : ∀ x z : Torus, {i | z i ≠ 0}.Finite → EquivMeasure (f x) (f (x + z))) :
    ∃ x z : Torus, {i | ∃ k : Fin (width i ^ 2), z i = half k}.Infinite ∧
      EquivMeasure (f x) (f (x + z)) := by
  obtain ⟨j, hj⟩ := small_half_turns f hf he
  obtain ⟨φ, hm, hφ⟩ := extraction_forall_of_eventually fun n ↦
    hj.eventually (gt_mem_nhds (show 0 < (1/2 : ℝ)^n by positivity))
  let b (n) := liftBlock (φ n) (half (j (φ n)))
  let z (n) := ∑ k ∈ Finset.range n, b k
  obtain ⟨hz, a, ha, htwo, hinf⟩ := half_series j hm
  have hs : Summable fun n ↦ ∫ x, tv (f x) (f (x + b n)) ∂torusProb :=
    Summable.of_nonneg_of_le (fun _ ↦ integral_nonneg fun _ ↦ tv_nonneg _ _)
      (fun n ↦ (hφ n).le) (summable_geometric_of_lt_one (by norm_num) (by norm_num))
  have h := variation_limit f hf b hs ha
  obtain ⟨x, hx, hxa⟩ := (h.and
    ((measurePreserving_add_right torusProb a).quasiMeasurePreserving.ae h)).exists
  refine ⟨x, a, hinf, tv_limit_equiv _ _ (fun n ↦ f (x + z n))
    (fun n ↦ f (x + a + z n)) (fun n ↦ hfin _ _ (hz n)) (fun n ↦ hfin _ _ (hz n)) hx ?_⟩
  have heq : x + a + a = x := by rw [add_assoc, htwo, add_zero]
  simpa only [heq] using hxa

end TopologyByExample.OpenProblems.Solutions.TbeOp0568
