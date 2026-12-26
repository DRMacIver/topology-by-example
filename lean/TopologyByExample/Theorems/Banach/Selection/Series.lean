/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Banach.Selection.Mixture
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.Linarith

/-!
# Building a selection from successive convex mixtures

Each step moves a nonnegative part of the mass at an anchor to a
new selection. The unresolved mass, times the gap between anchor
and selection, decreases geometrically. The partial mixtures converge
to a selection, even when the anchor is inadmissible. To avoid a
closed set it suffices to avoid it at every finite stage and to stop
moving at points where a selection leaves the convex Gδ target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A sequence of partial mixtures with controlled remaining mass. -/
structure SelectionSeries (G : X → Set E) (y : X → E) (Y A : Set E) where
  /-- Admissible points used in the mixtures. -/
  v : ℕ → X → E
  /-- Weight transferred at this step. -/
  a : ℕ → X → ℝ
  /-- Mass still at the anchor before this step. -/
  r : ℕ → X → ℝ
  /-- Partial mixture before this step. -/
  p : ℕ → X → E
  /-- Each partial mixture is continuous. -/
  continuous : ∀ n, Continuous (p n)
  /-- Each new point lies in the field. -/
  mem : ∀ n x, v n x ∈ G x
  /-- The transferred weight lies between zero and the remaining mass. -/
  weight : ∀ n x, a n x ∈ Icc (0 : ℝ) (r n x)
  /-- All mass starts at the anchor. -/
  mass_zero : ∀ x, r 0 x = 1
  /-- The mass decreases by the transferred weight. -/
  mass_step : ∀ n x, r (n + 1) x = r n x - a n x
  /-- The initial mixture is the anchor. -/
  start : ∀ x, p 0 x = y x
  /-- The partial mixture changes by the specified transfer. -/
  step : ∀ n x, p (n + 1) x = p n x + a n x • (v n x - y x)
  /-- After the first step the residual error is geometrically small. -/
  control : ∀ n x, ‖r (n + 1) x • (v (n + 1) x - y x)‖ ≤ (1 / 2 : ℝ) ^ n
  /-- Every finite stage avoids the forbidden set. -/
  avoids : ∀ n x, p n x ∉ A
  /-- At points where some term misses the target, the mixture stabilizes. -/
  stops : ∀ x i, v i x ∉ Y → ∀ᶠ n in atTop, a n x = 0

namespace SelectionSeries

variable {G : X → Set E} {y : X → E} {Y A : Set E} (s : SelectionSeries G y Y A)

/-- The weight sent to the first terms equals one minus the remaining mass. -/
theorem sum_weights (n : ℕ) (x : X) :
    ∑ i ∈ Finset.range n, s.a i x = 1 - s.r n x := by
  induction n with
  | zero => simp [s.mass_zero x]
  | succ n ih => rw [Finset.sum_range_succ, ih, s.mass_step]; ring

/-- The partial mixture is the sum of the transfers so far. -/
theorem partial_sum (n : ℕ) (x : X) :
    s.p n x = y x + ∑ i ∈ Finset.range n, s.a i x • (s.v i x - y x) := by
  induction n with
  | zero => simp [s.start x]
  | succ n ih => rw [s.step, ih, Finset.sum_range_succ, add_assoc]

/-- The sum of all transferred weights is at most one. -/
theorem weights (x : X) : Summable (fun i ↦ s.a i x) ∧ ∑' i, s.a i x ≤ 1 := by
  have hb (n : ℕ) : ∑ i ∈ Finset.range n, s.a i x ≤ 1 := by
    rw [s.sum_weights]
    exact sub_le_self _ ((s.weight n x).1.trans (s.weight n x).2)
  have ha := summable_of_sum_range_le (fun i ↦ (s.weight i x).1) hb
  exact ⟨ha, ha.tsum_le_of_sum_range_le hb⟩

/-- Completing the partial mixture with the next admissible point gives
an admissible point in each convex value. -/
theorem completed_mem (hcv : ∀ x, Convex ℝ (G x)) (n : ℕ) (x : X) :
    s.p n x + s.r n x • (s.v n x - y x) ∈ G x := by
  have hs : ∑ i ∈ Finset.range n, s.a i x ≤ 1 := by
    rw [s.sum_weights]
    exact sub_le_self _ ((s.weight n x).1.trans (s.weight n x).2)
  have hm := add_sum_smul_sub_mem (hcv x) (s.mem n x)
    (fun i _ ↦ (s.weight i x).1) hs (fun i _ ↦ s.mem i x)
  rw [s.partial_sum]
  simp_rw [smul_sub, Finset.sum_sub_distrib, ← Finset.sum_smul, s.sum_weights] at hm ⊢
  convert hm using 1
  module

variable [CompleteSpace E]

/-- Limit of the partial mixtures. -/
def limit (x : X) : E := y x + ∑' i, s.a i x • (s.v i x - y x)

omit [CompleteSpace E] in
private theorem next_bound (n : ℕ) (x : X) :
    ‖s.a (n + 1) x • (s.v (n + 1) x - y x)‖ ≤ (1 / 2 : ℝ) ^ n := by
  have h := s.weight (n + 1) x
  refine le_trans ?_ (s.control n x)
  rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg h.1,
    abs_of_nonneg (h.1.trans h.2)]
  exact mul_le_mul_of_nonneg_right h.2 (norm_nonneg _)

/-- Partial mixtures converge to the series. -/
theorem tendsto (x : X) : Tendsto (fun n ↦ s.p n x) atTop (𝓝 (s.limit x)) := by
  have hs : Summable (fun i ↦ s.a i x • (s.v i x - y x)) :=
    (summable_nat_add_iff 1).mp (Summable.of_norm_bounded
      (summable_geometric_of_lt_one (by norm_num) (by norm_num : (1 / 2 : ℝ) < 1))
      (fun i ↦ s.next_bound i x))
  simp_rw [s.partial_sum]
  exact tendsto_const_nhds.add hs.hasSum.tendsto_sum_nat

/-- The geometric control gives continuity of the limit. -/
theorem continuous_limit : Continuous s.limit := by
  let u (n : ℕ) (x : X) := s.p (n + 2) x - s.p (n + 1) x
  have hu (n : ℕ) (x : X) : u n x = s.a (n + 1) x • (s.v (n + 1) x - y x) := by
    unfold u
    rw [s.step (n + 1), add_sub_cancel_left]
  have hsum := summable_geometric_of_lt_one (by norm_num) (by norm_num : (1 / 2 : ℝ) < 1)
  have hc := continuous_tsum (f := u) (fun n ↦ (s.continuous _).sub (s.continuous _))
    hsum (fun i x ↦ (congrArg norm (hu i x)).trans_le (s.next_bound i x))
  refine ((s.continuous 1).add hc).congr fun x ↦ ?_
  have hs := Summable.of_norm_bounded hsum (fun i ↦ s.next_bound i x)
  unfold limit
  have he := tsum_eq_zero_add' (f := fun i ↦ s.a i x • (s.v i x - y x)) hs
  rw [Pi.add_apply, he, s.step 0, s.start, add_assoc]
  simp only [hu]

/-- Closed convex values contain the limits of the completed mixtures. -/
theorem limit_mem (hcv : ∀ x, Convex ℝ (G x)) (hcl : ∀ x, IsClosed (G x)) (x : X) :
    s.limit x ∈ G x := by
  have hpow := tendsto_pow_atTop_nhds_zero_of_lt_one
    (by norm_num) (by norm_num : (1 / 2 : ℝ) < 1)
  have hzero : Tendsto (fun n ↦ s.r (n + 1) x • (s.v (n + 1) x - y x)) atTop (𝓝 0) :=
    squeeze_zero_norm (fun n ↦ s.control n x) hpow
  have ht := ((s.tendsto x).comp (tendsto_add_atTop_nat 1)).add hzero
  rw [add_zero] at ht
  exact (hcl x).mem_of_tendsto ht (Eventually.of_forall fun n ↦ s.completed_mem hcv (n + 1) x)

/-- The limit avoids the forbidden closed set. -/
theorem limit_avoids (hY : Convex ℝ Y) (hG : IsGδ Y) (hy : ∀ x, y x ∈ Y)
    (hA : Disjoint Y A) (hb : ∀ x, ∃ R : ℝ, ∀ v ∈ G x, ‖v‖ ≤ R) (x : X) :
    s.limit x ∉ A := by
  by_cases h : ∀ i, s.v i x ∈ Y
  · obtain ⟨R, hr⟩ := hb x
    exact disjoint_left.mp hA (add_tsum_smul_sub_mem hY hG (hy x)
      (fun i ↦ (s.weight i x).1) (s.weights x).1 (s.weights x).2 h
      (fun i ↦ hr _ (s.mem i x)))
  push Not at h
  obtain ⟨i, hi⟩ := h
  obtain ⟨n, hn⟩ := eventually_atTop.1 (s.stops x i hi)
  have he : s.limit x = s.p n x := by
    rw [s.partial_sum, limit, tsum_eq_sum (s := Finset.range n)]
    intro j hj
    rw [hn j (le_of_not_gt (fun h ↦ hj (Finset.mem_range.mpr h))), zero_smul]
  exact he.symm ▸ s.avoids n x

end SelectionSeries

end TopologyByExample.Banach
