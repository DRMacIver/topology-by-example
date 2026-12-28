/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RigidOperatorsTail
public import Mathlib.Analysis.Normed.Operator.Banach

/-!
# A block test for extensions to bounded sequences

A map between spaces of null sequences extending to bounded sequences has small
restrictions on late blocks. This replaces the use of weak compactness in the
index argument of Koszmider (Studia Math. 212, 2012).

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped BoundedContinuousFunction ZeroAtInfty

namespace TopologyByExample.OpenProblems.Resolved.Koszmider

open BetaNatOperators

/-- The null sequences. -/
abbrev Z := C₀(ℕ, ℝ)

/-- The two columns of scalars. -/
abbrev Pair := Z × Z

/-- A null sequence from a limit at infinity. -/
def seq (x : ℕ → ℝ) (h : Tendsto x atTop (𝓝 0)) : Z :=
  ⟨⟨x, continuous_of_discreteTopology⟩, by rwa [cocompact_eq_cofinite, Nat.cofinite_eq_atTop]⟩

/-- The limit of a null sequence. -/
theorem null (x : Z) : Tendsto x atTop (𝓝 0) := by
  simpa only [cocompact_eq_cofinite, Nat.cofinite_eq_atTop] using zero_at_infty x

/-- Pointwise estimate for a null sequence. -/
theorem point (x : Z) (n : ℕ) : |x n| ≤ ‖x‖ := by
  rw [← Real.norm_eq_abs]
  exact x.toBCF.norm_coe_le_norm n

/-- Bound the norm by a pointwise bound. -/
theorem boundZ {x : Z} {C : ℝ} (hC : 0 ≤ C) (h : ∀ n, |x n| ≤ C) : ‖x‖ ≤ C :=
  (BoundedContinuousFunction.norm_le (f := x.toBCF) hC).2 fun n ↦ by
    rw [Real.norm_eq_abs]
    exact h n

/-- Evaluation of a null sequence. -/
def ev (n : ℕ) : Z →L[ℝ] ℝ :=
  LinearMap.mkContinuous
    { toFun := fun x : Z ↦ x n
      map_add' := fun _ _ ↦ rfl
      map_smul' := fun _ _ ↦ rfl }
    1 fun x ↦ by
      rw [Real.norm_eq_abs, one_mul]
      exact point x n

/-- Retain the coordinates from position N on. -/
def cut (N : ℕ) : Z →L[ℝ] Z :=
  LinearMap.mkContinuous
    { toFun := fun x : Z ↦ seq (fun n ↦ if N ≤ n then x n else 0)
        ((null x).congr' ((eventually_ge_atTop N).mono fun _ h ↦ (ite_eq_left h).symm))
      map_add' := fun x y ↦ ZeroAtInftyContinuousMap.ext fun n ↦ by
        by_cases h : N ≤ n <;> simp [seq, h]
      map_smul' := fun c x ↦ ZeroAtInftyContinuousMap.ext fun n ↦ by
        by_cases h : N ≤ n <;> simp [seq, h] }
    1 fun x ↦ by
      rw [one_mul]
      apply boundZ (norm_nonneg x)
      intro n
      change |if N ≤ n then x n else 0| ≤ _
      split
      · exact point x n
      · simp

/-- Formula for discarding a prefix. -/
@[simp]
theorem cut_apply (N : ℕ) (x : Z) (n : ℕ) :
    cut N x n = if N ≤ n then x n else 0 := rfl

/-- Discarding a prefix does not increase the norm. -/
theorem cut_le (N : ℕ) (x : Z) : ‖cut N x‖ ≤ ‖x‖ := by
  apply boundZ (norm_nonneg x)
  intro n
  rw [cut_apply]
  split
  · exact point x n
  · simp

/-- The tails of a null sequence converge uniformly to zero. -/
theorem cut_null (x : Z) : Tendsto (fun N ↦ cut N x) atTop (𝓝 0) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp (null x) _ (half_pos hε)
  filter_upwards [eventually_ge_atTop N] with m hm
  rw [dist_zero_right]
  refine lt_of_le_of_lt (boundZ (half_pos hε).le fun n ↦ ?_) (half_lt_self hε)
  rw [cut_apply]
  split
  next hn => simpa only [Real.dist_0_eq_abs] using (hN n (hm.trans hn)).le
  next => simpa using (half_pos hε).le

/-- Injection of disjoint blocks in the bounded sequences. -/
private theorem pack (x : ℕ → Z) (hx : ∀ j, ‖x j‖ ≤ 1)
    (hd : ∀ j k n, x j n ≠ 0 → x k n ≠ 0 → j = k) :
    ∃ W : (ℕ →ᵇ ℝ) →L[ℝ] (ℕ →ᵇ ℝ), ∀ j, W (ind {j}) = (x j).toBCF := by
  classical
  have aux (n : ℕ) : ∃ j, (∃ i, x i n ≠ 0) → x j n ≠ 0 := by
    by_cases h : ∃ i, x i n ≠ 0
    · exact ⟨_, fun _ ↦ h.choose_spec⟩
    · exact ⟨0, fun he ↦ (h he).elim⟩
  choose t ht using aux
  let f (b : ℕ →ᵇ ℝ) : ℕ →ᵇ ℝ := BoundedContinuousFunction.ofNormedAddCommGroup
    (fun n ↦ b (t n) * x (t n) n) continuous_of_discreteTopology ‖b‖ fun n ↦ by
      rw [norm_mul]
      exact (mul_le_of_le_one_right (norm_nonneg _) (by
        rw [Real.norm_eq_abs]
        exact (point _ _).trans (hx _))).trans (b.norm_coe_le_norm _)
  have hf (b : ℕ →ᵇ ℝ) (n) : f b n = b (t n) * x (t n) n := rfl
  refine ⟨LinearMap.mkContinuous
    { toFun := f
      map_add' := fun b d ↦ BoundedContinuousFunction.ext fun n ↦ by simp [hf, add_mul]
      map_smul' := fun c b ↦ BoundedContinuousFunction.ext fun n ↦ by simp [hf, mul_assoc] }
    1 (fun b ↦ ?_), fun j ↦ ?_⟩
  · rw [one_mul]
    change ‖f b‖ ≤ _
    refine (BoundedContinuousFunction.norm_le (norm_nonneg b)).2 fun n ↦ ?_
    rw [hf, norm_mul]
    exact (mul_le_of_le_one_right (norm_nonneg _) (by
      rw [Real.norm_eq_abs]
      exact (point _ _).trans (hx _))).trans (b.norm_coe_le_norm _)
  · ext n
    change ind {j} (t n) * x (t n) n = x j n
    by_cases h : t n = j
    · simp [h, ind_apply]
    rw [ind_of_notMem h, zero_mul]
    exact (not_ne_iff.mp fun hj ↦ h (hd _ _ n (ht n ⟨_, hj⟩) hj)).symm

/-- On a sufficiently late square of the matrix all such operators have small norm. -/
theorem small_square (G : Z →L[ℝ] Z) (H : (ℕ →ᵇ ℝ) →L[ℝ] Z)
    (h : ∀ x : Z, H x.toBCF = G x) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ N in atTop, ‖cut N ∘L G ∘L cut N‖ ≤ ε := by
  by_contra hn
  have bad (N : ℕ) : ∃ (m M : ℕ) (x : Z), N ≤ m ∧ ‖x‖ ≤ 1 ∧
      (∀ n, x n ≠ 0 → N ≤ n ∧ n < M) ∧ ε < |G x m| := by
    obtain ⟨k, hk, hk'⟩ := frequently_atTop.mp (not_eventually.mp hn) N
    have hb : ∃ y : Z, ‖y‖ ≤ 1 ∧ ε < ‖cut k (G (cut k y))‖ := by
      by_contra! h1
      apply hk'
      exact ContinuousLinearMap.opNorm_le_of_unit_norm hε.le fun y hy ↦ h1 _ hy.le
    obtain ⟨y, hy, hy'⟩ := hb
    obtain ⟨m, hm⟩ : ∃ m, ε < |cut k (G (cut k y)) m| :=
      by_contra fun he ↦ hy'.not_ge (boundZ hε.le fun n ↦ not_lt.mp fun h1 ↦ he ⟨n, h1⟩)
    rw [cut_apply] at hm
    split at hm
    next hkm =>
      let z := cut k y
      have ht := (((ev m).comp G).continuous.tendsto z).comp
        (show Tendsto (fun M ↦ z - cut M z) atTop (𝓝 z) by
          simpa using (tendsto_const_nhds (x := z)).sub (cut_null z))
      obtain ⟨M, hM⟩ := (ht.abs.eventually_const_lt hm).exists
      refine ⟨m, M, z - cut M z, hk.trans hkm, boundZ zero_le_one fun n ↦ ?_, fun n ↦ ?_, hM⟩
      · by_cases hm' : M ≤ n
        · simp [hm']
        · simpa [hm'] using (point z n).trans ((cut_le k y).trans hy)
      · simp only [sub_apply, cut_apply, z]
        split_ifs <;> grind
    next => simp [hε.not_gt] at hm
  choose m M x hm hx hs hl using bad
  obtain ⟨s, -, hlt⟩ := exists_seq_of_forall_finset_exists (fun _ : ℕ ↦ True)
    (fun j k ↦ j < k ∧ M j ≤ k) fun F _ ↦
      ⟨F.sup (fun j ↦ max j (M j)) + 1, trivial, fun j hj ↦ by
        have := Finset.le_sup (f := fun j ↦ max j (M j)) hj
        omega⟩
  have hmono : StrictMono s := fun _ _ h1 ↦ (hlt _ _ h1).1
  obtain ⟨W, hW⟩ := pack (fun j ↦ x (s j)) (fun j ↦ hx _) fun i j n hi hj ↦ by
    rcases lt_trichotomy i j with hij | hij | hij
    · exact absurd ((hs _ _ hi).2.trans_le (hlt _ _ hij).2) (not_lt.mpr (hs _ _ hj).1)
    · exact hij
    · exact absurd ((hs _ _ hj).2.trans_le (hlt _ _ hij).2) (not_lt.mpr (hs _ _ hi).1)
  have ht := tendsto_atTop_mono (fun j ↦ hm (s j)) hmono.tendsto_atTop
  have hd := null_diag (fun j ↦ (ev (m (s j))).comp (H.comp W))
    (fun b ↦ (null (H (W b))).comp ht)
  obtain ⟨j, hj⟩ := (Metric.tendsto_nhds.mp hd ε hε).exists
  rw [Real.dist_0_eq_abs] at hj
  change |H (W (ind {j})) (m (s j))| < ε at hj
  rw [hW, h] at hj
  exact (hl _).not_ge hj.le

end TopologyByExample.OpenProblems.Resolved.Koszmider
