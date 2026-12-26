/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubePush
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Basic.Denumerable

/-!
# Points of the Hilbert cube which tend to zero

Let `p` be a function on the coordinates. We consider the set of all points of the Hilbert cube
without coordinates `1` and `-1` whose coordinates tend to zero when `p` tends to infinity. There is
a sequence of continuous functions which tends to zero exactly at the points of this set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CubeMatch

/-- The points in the interior whose coordinates tend to zero when `p` tends to infinity. -/
@[expose] def Good (p : ℕ → ℕ) : Set Cube :=
  {x | (∀ j, Inner (x j)) ∧ ∀ ε > 0, ∃ n, ∀ j, n ≤ p j → |(x j : ℝ)| ≤ ε}

private noncomputable def bump (k : ℕ) (r : ℝ) : ℝ := max 0 (1 - |k * r - 1|)

private theorem continuous_bump (k : ℕ) : Continuous (bump k) := by
  unfold bump
  fun_prop

private theorem bump_nonneg (k : ℕ) (r : ℝ) : 0 ≤ bump k r := le_max_left _ _

private theorem bump_le (k : ℕ) (r : ℝ) : bump k r ≤ 1 :=
  max_le zero_le_one (by linarith [abs_nonneg (k * r - 1)])

private theorem finite_bump {r : ℝ} (hr : 0 ≤ r) : {k | bump k r ≠ 0}.Finite := by
  rcases hr.eq_or_lt with rfl | hr
  · exact finite_empty.subset fun k hk ↦ hk (by simp [bump])
  refine (finite_le_nat ⌈2 / r⌉₊).subset fun k hk ↦ ?_
  by_contra hlt
  have hlt : ⌈2 / r⌉₊ < k := not_le.1 hlt
  have h1 : 2 / r < k := (Nat.le_ceil _).trans_lt (by exact_mod_cast hlt)
  rw [div_lt_iff₀ hr] at h1
  refine hk (max_eq_left ?_)
  linarith [le_abs_self ((k : ℝ) * r - 1)]

private theorem exists_bump {r : ℝ} (hr : 0 < r) (hr1 : r ≤ 1) : ∃ k, 1 / 2 ≤ bump k r := by
  refine ⟨⌊1 / r + 1 / 2⌋₊, le_max_of_le_right ?_⟩
  have h1 : (⌊1 / r + 1 / 2⌋₊ : ℝ) ≤ 1 / r + 1 / 2 := Nat.floor_le (by positivity)
  have h2 := Nat.lt_floor_add_one (1 / r + 1 / 2)
  have h3 : 1 / r * r = 1 := one_div_mul_cancel hr.ne'
  have h4 : |(⌊1 / r + 1 / 2⌋₊ : ℝ) * r - 1| ≤ 1 / 2 := by
    rw [abs_le]
    constructor <;> nlinarith
  linarith

private theorem hasSum_half : HasSum (fun i : ℕ ↦ (1 / 2 : ℝ) ^ (i + 1)) 1 := by
  have := hasSum_geometric_two.mul_left (1 / 2 : ℝ)
  simpa only [← pow_succ', one_div, inv_mul_cancel₀ (two_ne_zero' ℝ)] using this

section Level

variable (p : ℕ → ℕ)

private noncomputable def excess (m n j : ℕ) (x : Cube) : ℝ :=
  if n ≤ p j then (1 / 2) ^ (j + 1) * max 0 (|(x j : ℝ)| - 1 / (m + 1)) else 0

private theorem excess_nonneg (m n j : ℕ) (x : Cube) : 0 ≤ excess p m n j x := by
  unfold excess
  split_ifs
  · positivity
  · exact le_rfl

private theorem excess_le (m n j : ℕ) (x : Cube) : excess p m n j x ≤ (1 / 2) ^ (j + 1) := by
  unfold excess
  split_ifs
  · refine mul_le_of_le_one_right (by positivity) (max_le zero_le_one ?_)
    have h1 : |(x j : ℝ)| ≤ 1 := abs_le.2 (x j).property
    have h2 : (0 : ℝ) ≤ 1 / (m + 1) := by positivity
    linarith
  · positivity

private noncomputable def level (m n : ℕ) (x : Cube) : ℝ := ∑' j, excess p m n j x

private theorem continuous_level (m n : ℕ) : Continuous (level p m n) := by
  refine continuous_tsum (fun j ↦ ?_) hasSum_half.summable fun j x ↦ ?_
  · unfold excess
    split_ifs
    · exact continuous_const.mul (continuous_const.max
        ((continuous_subtypeVal.comp (continuous_apply j)).abs.sub continuous_const))
    · exact continuous_const
  · rw [Real.norm_of_nonneg (excess_nonneg p m n j x)]
    exact excess_le p m n j x

private theorem summable_excess (m n : ℕ) (x : Cube) : Summable fun j ↦ excess p m n j x :=
  .of_nonneg_of_le (excess_nonneg p m n · x) (excess_le p m n · x) hasSum_half.summable

private theorem level_nonneg (m n : ℕ) (x : Cube) : 0 ≤ level p m n x :=
  tsum_nonneg (excess_nonneg p m n · x)

private theorem level_le (m n : ℕ) (x : Cube) : level p m n x ≤ 1 :=
  ((summable_excess p m n x).tsum_le_tsum (excess_le p m n · x) hasSum_half.summable).trans_eq
    hasSum_half.tsum_eq

private theorem level_eq_zero {m n : ℕ} {x : Cube} :
    level p m n x = 0 ↔ ∀ j, n ≤ p j → |(x j : ℝ)| ≤ 1 / (m + 1) := by
  have h1 : HasSum (fun j ↦ excess p m n j x) (level p m n x) := (summable_excess p m n x).hasSum
  have h2 : level p m n x = 0 ↔ (fun j ↦ excess p m n j x) = 0 :=
    ⟨fun h ↦ (hasSum_zero_iff_of_nonneg (excess_nonneg p m n · x)).1 (h ▸ h1),
      fun h ↦ by rw [level, h]; exact tsum_zero⟩
  rw [h2, funext_iff]
  refine forall_congr' fun j ↦ ?_
  by_cases hj : n ≤ p j
  · simp only [excess, hj, ite_true, Pi.zero_apply, mul_eq_zero, forall_const]
    constructor
    · intro h
      have h3 := h.resolve_left (by positivity)
      linarith [le_max_right 0 (|(x j : ℝ)| - 1 / (m + 1))]
    · exact fun h ↦ .inr (max_eq_left (by linarith))
  · simp only [excess, hj, ite_false, Pi.zero_apply, false_imp_iff]

private noncomputable def red : ℕ × ℕ ⊕ ℕ × ℕ × ℕ → Cube → ℝ
  | .inl q => fun x ↦ (1 / 2) ^ (q.1 + 1) * max 0 (1 - q.2 * (1 - |(x q.1 : ℝ)|))
  | .inr q => fun x ↦ (1 / 2) ^ (q.1 + 1) * bump q.2.2 (level p q.1 q.2.1 x)

private theorem half_pow_le (n : ℕ) : (1 / 2 : ℝ) ^ (n + 1) ≤ 1 / 2 := by
  rw [pow_succ]
  exact mul_le_of_le_one_left (by norm_num) (pow_le_one₀ (by norm_num) (by norm_num))

private theorem red_mem (i : ℕ × ℕ ⊕ ℕ × ℕ × ℕ) (x : Cube) : 0 ≤ red p i x ∧ red p i x ≤ 1 / 2 := by
  rcases i with q | q
  · have h1 : |(x q.1 : ℝ)| ≤ 1 := abs_le.2 (x q.1).property
    have h2 : (0 : ℝ) ≤ q.2 * (1 - |(x q.1 : ℝ)|) := mul_nonneg (Nat.cast_nonneg _) (by linarith)
    refine ⟨mul_nonneg (by positivity) (le_max_left _ _), ?_⟩
    exact (mul_le_of_le_one_right (by positivity) (max_le zero_le_one (by linarith))).trans
      (half_pow_le _)
  · exact ⟨mul_nonneg (by positivity) (bump_nonneg _ _),
      (mul_le_of_le_one_right (by positivity) (bump_le _ _)).trans (half_pow_le _)⟩

private theorem continuous_red (i : ℕ × ℕ ⊕ ℕ × ℕ × ℕ) : Continuous (red p i) := by
  rcases i with q | q
  · exact continuous_const.mul (continuous_const.max (continuous_const.sub (continuous_const.mul
      (continuous_const.sub (continuous_subtypeVal.comp (continuous_apply _)).abs))))
  · exact continuous_const.mul ((continuous_bump _).comp (continuous_level p _ _))

private theorem finite_pow {ε : ℝ} (hε : 0 < ε) : {m : ℕ | ε ≤ (1 / 2 : ℝ) ^ (m + 1)}.Finite := by
  have h1 : Tendsto (fun m : ℕ ↦ (1 / 2 : ℝ) ^ (m + 1)) atTop (𝓝 0) :=
    (tendsto_add_atTop_iff_nat 1).2
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num))
  obtain ⟨N, hN⟩ := eventually_atTop.1 (h1.eventually_lt_const hε)
  exact (finite_lt_nat N).subset fun m hm ↦ not_le.1 fun h ↦ (hN m h).not_ge hm

private theorem good_iff_red (x : Cube) :
    x ∈ Good p ↔ ∀ ε > 0, {i | ε ≤ red p i x}.Finite := by
  constructor
  · rintro ⟨h1, h2⟩ ε hε
    choose n hn using fun m : ℕ ↦ h2 (1 / (m + 1)) (by positivity)
    have h3 : (⋃ j ∈ {j : ℕ | ε ≤ (1 / 2 : ℝ) ^ (j + 1)},
        (fun k : ℕ ↦ (Sum.inl (j, k) : ℕ × ℕ ⊕ ℕ × ℕ × ℕ)) ''
          {k | k ≤ ⌈1 / (1 - |(x j : ℝ)|)⌉₊}).Finite :=
      (finite_pow hε).biUnion fun j _ ↦ (finite_le_nat _).image _
    have h4 : (⋃ m ∈ {m : ℕ | ε ≤ (1 / 2 : ℝ) ^ (m + 1)}, ⋃ l ∈ {l | l < n m},
        (fun k : ℕ ↦ (Sum.inr (m, l, k) : ℕ × ℕ ⊕ ℕ × ℕ × ℕ)) ''
          {k | bump k (level p m l x) ≠ 0}).Finite :=
      (finite_pow hε).biUnion fun m _ ↦ (finite_lt_nat _).biUnion fun l _ ↦
        (finite_bump (level_nonneg p m l x)).image _
    refine (h3.union h4).subset ?_
    rintro (⟨j, k⟩ | ⟨m, l, k⟩) hi
    · have hi : ε ≤ (1 / 2) ^ (j + 1) * max 0 (1 - k * (1 - |(x j : ℝ)|)) := hi
      have h5 : 0 < 1 - |(x j : ℝ)| := sub_pos.2 (h1 j)
      have h6 : 0 < max 0 (1 - k * (1 - |(x j : ℝ)|)) :=
        pos_of_mul_pos_right (hε.trans_le hi) (by positivity)
      have h7 : 0 < 1 - k * (1 - |(x j : ℝ)|) := (lt_max_iff.1 h6).resolve_left (lt_irrefl _)
      refine .inl (mem_biUnion (x := j) ?_ ⟨k, ?_, rfl⟩)
      · refine hi.trans (mul_le_of_le_one_right (by positivity) (max_le zero_le_one ?_))
        linarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) k) h5.le]
      · have h8 : (k : ℝ) ≤ 1 / (1 - |(x j : ℝ)|) := by
          rw [le_div_iff₀ h5]
          linarith
        exact_mod_cast h8.trans (Nat.le_ceil _)
    · have hi : ε ≤ (1 / 2) ^ (m + 1) * bump k (level p m l x) := hi
      have h6 : bump k (level p m l x) ≠ 0 := fun h ↦ by
        rw [h, mul_zero] at hi
        exact hi.not_gt hε
      refine .inr (mem_biUnion (x := m) ?_ (mem_biUnion (x := l) ?_ ⟨k, h6, rfl⟩))
      · exact hi.trans (mul_le_of_le_one_right (by positivity) (bump_le _ _))
      · by_contra hl
        have h7 : level p m l x = 0 := (level_eq_zero p).2 fun j hj ↦
          hn m j ((not_lt.1 hl).trans hj)
        exact h6 (by rw [h7]; simp [bump])
  · intro h
    refine ⟨fun j ↦ ?_, fun ε hε ↦ ?_⟩
    · by_contra hj
      have h1 : |(x j : ℝ)| = 1 := le_antisymm (abs_le.2 (x j).property) (not_lt.1 hj)
      refine (infinite_range_of_injective (f := fun k : ℕ ↦
        (Sum.inl (j, k) : ℕ × ℕ ⊕ ℕ × ℕ × ℕ)) fun a b hab ↦ by simpa using hab)
        ((h ((1 / 2) ^ (j + 1)) (by positivity)).subset ?_)
      rintro _ ⟨k, rfl⟩
      change (1 / 2 : ℝ) ^ (j + 1) ≤ (1 / 2) ^ (j + 1) * max 0 (1 - k * (1 - |(x j : ℝ)|))
      rw [h1, sub_self, mul_zero, sub_zero, max_eq_right zero_le_one, mul_one]
    · obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
      suffices h1 : ∃ n, level p m n x = 0 by
        obtain ⟨n, hn⟩ := h1
        exact ⟨n, fun j hj ↦ ((level_eq_zero p).1 hn j hj).trans hm.le⟩
      by_contra! h1
      choose k hk using fun n ↦ exists_bump ((level_nonneg p m n x).lt_of_ne' (h1 n))
        (level_le p m n x)
      refine (infinite_range_of_injective (f := fun n : ℕ ↦
        (Sum.inr (m, n, k n) : ℕ × ℕ ⊕ ℕ × ℕ × ℕ)) fun a b hab ↦ by
          have := Sum.inr_injective hab
          simp only [Prod.mk.injEq] at this
          exact this.2.1) ((h ((1 / 2) ^ (m + 1) * (1 / 2)) (by positivity)).subset ?_)
      rintro _ ⟨n, rfl⟩
      exact mul_le_mul_of_nonneg_left (hk n) (by positivity)

end Level

/-- There are continuous functions which tend to zero exactly at the points of the given set. -/
theorem exists_reduction (p : ℕ → ℕ) : ∃ γ : ℕ → Cube → ℝ, (∀ n, Continuous (γ n)) ∧
    (∀ n x, 0 ≤ γ n x ∧ γ n x ≤ 1 / 2) ∧ ∀ x, x ∈ Good p ↔ ∀ ε > 0, {n | ε ≤ γ n x}.Finite := by
  let q : ℕ ≃ ℕ × ℕ ⊕ ℕ × ℕ × ℕ := (Denumerable.eqv _).symm
  refine ⟨fun n ↦ red p (q n), fun n ↦ continuous_red p _, fun n x ↦ red_mem p _ x, fun x ↦ ?_⟩
  rw [good_iff_red]
  refine forall₂_congr fun ε _ ↦ ?_
  constructor
  · exact fun h ↦ h.preimage q.injective.injOn
  · intro h
    refine (h.image q).subset fun i hi ↦ ⟨q.symm i, ?_, q.apply_symm_apply i⟩
    change ε ≤ red p (q (q.symm i)) x
    rw [q.apply_symm_apply]
    exact hi

end TopologyByExample.OpenProblems.Resolved.CubeMatch

end
