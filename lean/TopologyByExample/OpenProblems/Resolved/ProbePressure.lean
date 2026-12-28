/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProbePair
import Mathlib.Tactic.Ring

/-!
# Large rows force a prescribed central reading

Given a large row, choose a finite part whose mass is already large.
A column with the matching signs divided by this partial mass pairs
to one. Rationality of the lattice coordinates lets us realize the
same calculation simultaneously on any finite set of probes, with
any prescribed central vector in place of one.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Probe

private theorem realize (S : Finset ℕ) (J : Finset I) (v : ℕ → I → ℚ) :
    ∃ y : F, ∀ i ∈ J, ∀ n, scan y i n = if n ∈ S then (v n i : ℝ) else 0 := by
  choose z hz using fun n : ℕ ↦ prescribe J.countable_toSet
    (fun i ↦ v n i / ((n : ℚ) + 1))
  let y := ∑ n ∈ S, Finsupp.single n (z n)
  have he (n : ℕ) : y n = if n ∈ S then z n else 0 := by
    simp [y, Finsupp.finsetSum_apply, Finsupp.single_apply]
  refine ⟨y, fun i hi n ↦ ?_⟩
  rw [scan_apply, he]
  by_cases hn : n ∈ S
  · rw [ite_eq_left hn, ite_eq_left hn, hz n i hi, Rat.cast_div, Rat.cast_add,
      Rat.cast_natCast, Rat.cast_one]
    exact mul_div_cancel₀ _ (weight_pos n).ne'
  · simp [hn]

private theorem rational_part (x : E) (S : Finset ℕ) :
    ∃ d : ℚ, (d : ℝ) = ∑ n ∈ S, |x.val n| := by
  refine ⟨∑ n ∈ S, |(coeff n x : ℚ) / ((n : ℚ) + 1)|, ?_⟩
  rw [Rat.cast_sum]
  refine Finset.sum_congr rfl fun n _ ↦ ?_
  rw [Rat.cast_abs, Rat.cast_div, Rat.cast_intCast, Rat.cast_add, Rat.cast_natCast,
    Rat.cast_one, coeff_cast]
  exact congrArg abs (mul_div_cancel_left₀ _ (weight_pos n).ne')

private theorem finite_pressure (x : E) (S : Finset ℕ) (J : Finset I) (z : Z)
    (d : ℝ) (hd : d = ∑ n ∈ S, |x.val n|) (hp : 0 < d) :
    ∃ y : F, ∀ i ∈ J, probe i (pair x y) = probe i z ∧
      ‖scan y i‖ ≤ |(probe i z : ℝ)| / d := by
  obtain ⟨a, ha⟩ := rational_part x S
  have he := ha.trans hd.symm
  let v (n : ℕ) (i : I) := (if 0 ≤ x.val n then 1 else -1 : ℚ) * probe i z / a
  obtain ⟨y, hy⟩ := realize S J v
  refine ⟨y, fun i hi ↦ ⟨?_, ?_⟩⟩
  · apply Rat.cast_injective (α := ℝ)
    have hz (n : ℕ) (hn : n ∉ S) : x.val n * scan y i n = 0 := by simp [hy i hi, hn]
    rw [pair_val, tsum_eq_sum hz]
    calc
      _ = ∑ n ∈ S, |x.val n| * (probe i z : ℝ) / d := by
        refine Finset.sum_congr rfl fun n hn ↦ ?_
        rw [hy i hi, ite_eq_left hn, show v n i =
          (if 0 ≤ x.val n then 1 else -1 : ℚ) * probe i z / a by rfl,
          Rat.cast_div, Rat.cast_mul, he]
        by_cases h : 0 ≤ x.val n
        · rw [abs_of_nonneg h, ite_eq_left h, Rat.cast_one, one_mul]
          ring
        · rw [abs_of_neg (lt_of_not_ge h), ite_eq_right h, Rat.cast_neg, Rat.cast_one]
          ring
      _ = _ := by
        rw [← Finset.sum_div, ← Finset.sum_mul, ← hd, mul_div_cancel_left₀ _ hp.ne']
  · refine lp.norm_le_of_forall_le (div_nonneg (abs_nonneg _) hp.le) fun n ↦ ?_
    rw [hy i hi]
    by_cases hn : n ∈ S
    · rw [Real.norm_eq_abs, ite_eq_left hn]
      unfold v
      rw [Rat.cast_div, Rat.cast_mul, he, abs_div, abs_of_pos hp, abs_mul]
      by_cases h : 0 ≤ x.val n <;> simp [h]
    · simp only [ite_eq_right hn, norm_zero]
      exact div_nonneg (abs_nonneg _) hp.le

/-- Every sufficiently large row pairs a small column into a prescribed
nonempty open subset of the center. -/
theorem pressure {U : Set Z} (hu : IsOpen U) {z : Z} (hz : z ∈ U)
    {V : Set F} (hv : IsOpen V) (h0 : (0 : F) ∈ V) :
    ∃ R : ℝ, ∀ x : E, R < ‖x‖ → ∃ y ∈ V, pair x y ∈ U := by
  classical
  obtain ⟨O, ho, he⟩ := values_emb.isOpen_iff.mp hu
  obtain ⟨B, w, hw, hb⟩ := isOpen_pi_iff.mp ho (values z) ((Set.ext_iff.mp he z).mpr hz)
  obtain ⟨W, hW, hf⟩ := scan_emb.isOpen_iff.mp hv
  obtain ⟨J, A, hA, hJ⟩ := isOpen_pi_iff.mp hW (scan 0) ((Set.ext_iff.mp hf 0).mpr h0)
  have hε (i : I) : ∃ ε : ℝ, 0 < ε ∧ (i ∈ J → Metric.ball (0 : D) ε ⊆ A i) := by
    by_cases hi : i ∈ J
    · have hm := (hA i hi).2
      rw [map_zero, Pi.zero_apply] at hm
      obtain ⟨ε, h, hs⟩ := Metric.isOpen_iff.mp (hA i hi).1 0 hm
      exact ⟨ε, h, fun _ ↦ hs⟩
    · exact ⟨1, zero_lt_one, fun h ↦ (hi h).elim⟩
  choose ε hp hε using hε
  obtain ⟨M, hM⟩ := (J.finite_toSet.image fun i ↦ |(probe i z : ℝ)| / ε i).bddAbove
  refine ⟨max M 0, fun x hx ↦ ?_⟩
  obtain ⟨S, hS⟩ := ((hasSum_norm x).eventually (lt_mem_nhds hx)).exists
  let d := ∑ n ∈ S, |x.val n|
  have hd : 0 < d := (le_max_right M 0).trans_lt hS
  obtain ⟨y, hy⟩ := finite_pressure x S (B ∪ J) z d rfl hd
  refine ⟨y, (Set.ext_iff.mp hf y).mp (hJ ?_), (Set.ext_iff.mp he _).mp (hb ?_)⟩
  · intro i hi
    apply hε i hi
    rw [Metric.mem_ball, dist_zero_right]
    refine (hy i (Finset.mem_union_right _ hi)).2.trans_lt ?_
    have hm : |(probe i z : ℝ)| / ε i < d :=
      (hM (mem_image_of_mem _ hi)).trans_lt ((le_max_left M 0).trans_lt hS)
    rw [div_lt_iff₀ hd, mul_comm]
    exact (div_lt_iff₀ (hp i)).mp hm
  · intro i hi
    change probe i (pair x y) ∈ w i
    rw [(hy i (Finset.mem_union_left _ hi)).1]
    exact (hw i hi).2

end TopologyByExample.OpenProblems.Resolved.Probe
