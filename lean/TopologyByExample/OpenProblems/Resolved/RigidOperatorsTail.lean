/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SlidingHump
public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.ContinuousMap.ZeroAtInfty

/-!
# Delayed sums of rows

We use a sliding hump argument and a summable bound on the discrepancies of delayed rows.
These are tools for a variant of Koszmider's construction (Studia Math. 212, 2012).

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped BoundedContinuousFunction ZeroAtInfty

namespace TopologyByExample.OpenProblems.Resolved.Koszmider

open BetaNatOperators

/-- Pointwise null sequences of functionals on bounded sequences have null diagonal. -/
theorem null_diag (φ : ℕ → (ℕ →ᵇ ℝ) →L[ℝ] ℝ)
    (h : ∀ b, Tendsto (fun j ↦ φ j b) atTop (𝓝 0)) :
    Tendsto (fun j ↦ φ j (ind {j})) atTop (𝓝 0) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  by_contra hn
  obtain ⟨s, hs, he⟩ := extraction_of_frequently_atTop (show ∃ᶠ j in atTop,
    ¬ dist (φ j (ind {j})) 0 < ε from not_eventually.mp hn)
  have hd : Pairwise fun i j ↦ Disjoint ({s i} : Set ℕ) {s j} :=
    fun _ _ hij ↦ disjoint_singleton.mpr (hs.injective.ne hij)
  obtain ⟨A, hA⟩ := exists_hump (fun i ↦ φ (s i)) hd (fun _ ↦ ε / 2)
    (show 0 < ε / 4 by positivity) fun F ↦ by
      apply eventually_atTop.mp
      let B := ind (BetaNatOperators.join (fun i ↦ {s i}) F)
      filter_upwards [((h B).comp hs.tendsto_atTop).abs.eventually_lt_const
        (by simpa using half_pos hε : |(0 : ℝ)| < ε / 2)] with i hi
      have hi' := he i
      rw [Real.dist_0_eq_abs] at hi'
      simp only [Function.comp_apply, B] at hi
      linarith
  obtain ⟨m, hm⟩ := Metric.tendsto_atTop.mp ((h (ind A)).comp hs.tendsto_atTop)
    (ε / 4) (by positivity)
  obtain ⟨k, hk, hk'⟩ := hA m
  have := hm k hk
  rw [Real.dist_0_eq_abs, Function.comp_apply] at this
  linarith

/-- A sequence of bounded rows with a prescribed discrepancy for each test. -/
structure Rows (E G I : Type) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup G] [NormedSpace ℝ G] where
  /-- The row maps. -/
  row : ℕ → E →L[ℝ] G
  /-- A test is the difference of two evaluations. -/
  gap : I → G →ₗ[ℝ] ℝ
  /-- The rows determine the norm. -/
  bound : ∀ x : E, ∀ C : ℝ, 0 ≤ C → (∀ n, ‖row n x‖ ≤ C) → ‖x‖ ≤ C
  /-- No row increases norms. -/
  le : ∀ n x, ‖row n x‖ ≤ ‖x‖
  /-- All discrepancies vanish uniformly in the tests. -/
  null : ∀ x : E, ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, ∀ i, |gap i (row n x)| < ε
  /-- Every bounded sequence with uniformly vanishing discrepancies is represented. -/
  fill : ∀ x : ℕ → G, (∃ C, ∀ n, ‖x n‖ ≤ C) →
    (∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, ∀ i, |gap i (x n)| < ε) → ∃ y, ∀ n, row n y = x n

namespace Rows

variable {E G I : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup G] [NormedSpace ℝ G] (p : Rows E G I)

/-- Equality is detected on rows. -/
theorem ext {x y : E} (h : ∀ n, p.row n x = p.row n y) : x = y := by
  apply sub_eq_zero.mp
  exact norm_le_zero_iff.mp (p.bound _ _ le_rfl fun n ↦ by simp [h n])

/-- Construct an operator by specifying its rows. -/
theorem lift {B : Type} [NormedAddCommGroup B] [NormedSpace ℝ B] (u : ℕ → B →ₗ[ℝ] G)
    (C : ℝ) (hC : 0 ≤ C) (hu : ∀ b n, ‖u n b‖ ≤ C * ‖b‖)
    (hg : ∀ b, ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, ∀ i, |p.gap i (u n b)| < ε) :
    ∃ T : B →L[ℝ] E, ∀ b n, p.row n (T b) = u n b := by
  choose T hT using fun b ↦ p.fill (fun n ↦ u n b) ⟨_, hu b⟩ (hg b)
  exact ⟨LinearMap.mkContinuous
    { toFun := T
      map_add' := fun x y ↦ p.ext fun n ↦ by simp [hT]
      map_smul' := fun c x ↦ p.ext fun n ↦ by simp [hT] }
    C (fun b ↦ p.bound _ _ (mul_nonneg hC (norm_nonneg b)) fun n ↦ by
      change ‖p.row n (T b)‖ ≤ _
      rw [hT]
      exact hu b n), hT⟩

/-- Truncate initial rows of each vector so all bounded combinations are admissible. -/
theorem delayed (z : ℕ → E) (C : ℝ) (hC : 0 ≤ C)
    (hz : ∀ (b : ℕ →ᵇ ℝ) (F : Finset ℕ), ‖∑ j ∈ F, b j • z j‖ ≤ C * ‖b‖) :
    ∃ (r : ℕ → ℕ) (W : (ℕ →ᵇ ℝ) →L[ℝ] E), Tendsto r atTop atTop ∧
      ∀ j n, p.row n (W (ind {j})) = if r j ≤ n then p.row n (z j) else 0 := by
  choose t ht using fun j : ℕ ↦ eventually_atTop.mp
    (p.null (z j) ((1 / 2) ^ j) (by positivity))
  let r (j : ℕ) := max j (t j)
  let F (n : ℕ) := (Finset.range (n + 1)).filter fun j ↦ r j ≤ n
  have hF (n j : ℕ) : j ∈ F n ↔ r j ≤ n := by
    simp only [F, Finset.mem_filter, Finset.mem_range, Nat.lt_succ_iff]
    exact and_iff_right_of_imp fun h ↦ (le_max_left j (t j)).trans h
  let u (n : ℕ) : (ℕ →ᵇ ℝ) →ₗ[ℝ] G :=
    { toFun := fun b ↦ p.row n (∑ j ∈ F n, b j • z j)
      map_add' := fun b d ↦ by simp [add_smul, Finset.sum_add_distrib]
      map_smul' := fun c b ↦ by simp [smul_smul, Finset.smul_sum] }
  have hu (b : ℕ →ᵇ ℝ) (n : ℕ) : ‖u n b‖ ≤ C * ‖b‖ :=
    (p.le n _).trans (hz b _)
  have hg (b : ℕ →ᵇ ℝ) (ε : ℝ) (hε : 0 < ε) :
      ∀ᶠ n in atTop, ∀ i, |p.gap i (u n b)| < ε := by
    by_contra h
    obtain ⟨s, hs, he⟩ := extraction_of_frequently_atTop
      (show ∃ᶠ n in atTop, ¬ ∀ i, |p.gap i (u n b)| < ε from not_eventually.mp h)
    push Not at he
    choose i hi using he
    let f (k j : ℕ) := if j ∈ F (s k) then b j * p.gap (i k) (p.row (s k) (z j)) else 0
    have hlim (j : ℕ) : Tendsto (fun k ↦ f k j) atTop (𝓝 0) := by
      have h0 : Tendsto (fun k ↦ p.gap (i k) (p.row (s k) (z j))) atTop (𝓝 0) := by
        apply Metric.tendsto_nhds.mpr
        intro δ hδ
        filter_upwards [hs.tendsto_atTop.eventually (p.null (z j) δ hδ)] with k hk
        rw [Real.dist_0_eq_abs]
        exact hk _
      have hb := h0.const_mul (b j)
      rw [mul_zero] at hb
      refine hb.congr' ?_
      filter_upwards [hs.tendsto_atTop.eventually (eventually_ge_atTop (r j))] with k hk
      exact (ite_eq_left ((hF _ _).mpr hk)).symm
    have hbound (k j : ℕ) : ‖f k j‖ ≤ ‖b‖ * (1 / 2 : ℝ) ^ j := by
      unfold f
      split
      next hj =>
        rw [norm_mul]
        exact mul_le_mul (b.norm_coe_le_norm j) (by
          rw [Real.norm_eq_abs]
          exact (ht j _ ((le_max_right _ _).trans ((hF _ _).mp hj)) (i k)).le)
          (norm_nonneg _) (norm_nonneg _)
      next => rw [norm_zero]; positivity
    have hl := tendsto_tsum_of_dominated_convergence (f := f) (g := fun _ ↦ 0)
      ((summable_geometric_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
        (by norm_num)).mul_left ‖b‖) hlim (.of_forall hbound)
    rw [tsum_zero] at hl
    obtain ⟨k, hk⟩ := (Metric.tendsto_nhds.mp hl ε hε).exists
    rw [Real.dist_0_eq_abs, tsum_eq_sum (s := F (s k)) (fun j hj ↦ ite_eq_right hj)] at hk
    apply (hi k).not_gt
    change |p.gap (i k) (p.row (s k) (∑ j ∈ F (s k), b j • z j))| < ε
    rw [map_sum, map_sum]
    refine lt_of_eq_of_lt (congrArg abs (Finset.sum_congr rfl fun j hj ↦ ?_)) hk
    simp [hj]
  obtain ⟨W, hW⟩ := p.lift u C hC hu hg
  refine ⟨r, W, tendsto_atTop_mono (fun j ↦ le_max_left j (t j)) tendsto_id, fun j n ↦ ?_⟩
  rw [hW]
  change p.row n (∑ k ∈ F n, ind {j} k • z k) = _
  by_cases h : r j ≤ n <;> simp [ind_apply, Set.indicator_apply, hF, h]

end Rows
end TopologyByExample.OpenProblems.Resolved.Koszmider
