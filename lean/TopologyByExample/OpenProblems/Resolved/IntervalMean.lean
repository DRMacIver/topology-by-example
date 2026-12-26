/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import Mathlib.Tactic

/-!
# A folding interval map which preserves a mean

The map `F` of the unit interval with `F x = 2 x` for `x ≤ 1 / 2` and `F x = 5 / 4 - x / 2` for
`x ≥ 1 / 2` is not monotone, but there is a continuous mean `μ` with
`F (μ (x, y)) = μ (F x, F y)`. On the square of `[1 / 2, 1]` the mean is the median of `x`, `y` and
`2 (x + y) - 5 / 2`; it is extended to the unit square as the fixed point of a contraction.
This answers a question of Baker and Wilder, recorded by J. J. Charatonik, in the negative.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter unitInterval

namespace TopologyByExample.OpenProblems.Resolved.IntervalMean

/-- The folding map. -/
private noncomputable def F (x : I) : I :=
  ⟨min (2 * x.val) (5 / 4 - x.val / 2), by
    obtain ⟨x, h0, h1⟩ := x
    refine ⟨le_min (by simpa using h0) (by simp only; linarith), ?_⟩
    rcases le_total x (1 / 2) with h | h
    · exact (min_le_left _ _).trans (by simp only; linarith)
    · exact (min_le_right _ _).trans (by simp only; linarith)⟩

private theorem F_left {x : I} (h : x.val ≤ 1 / 2) : (F x).val = 2 * x.val :=
  min_eq_left (by linarith)

private theorem F_right {x : I} (h : 1 / 2 ≤ x.val) : (F x).val = 5 / 4 - x.val / 2 :=
  min_eq_right (by linarith)

private theorem continuous_F : Continuous F := by unfold F; fun_prop

/-- The median of `x`, `y` and `2 (x + y) - 5 / 2`. -/
private noncomputable def m (x y : ℝ) : ℝ := max (min x y) (min (max x y) (2 * (x + y) - 5 / 2))

private theorem m_comm (x y : ℝ) : m x y = m y x := by
  simp only [m, min_comm x y, max_comm x y, add_comm x y]

private theorem m_ge (x y : ℝ) : min x y ≤ m x y := le_max_left _ _

private theorem m_le (x y : ℝ) : m x y ≤ max x y := max_le (min_le_max) (min_le_left _ _)

private theorem m_self (x : ℝ) : m x x = x := le_antisymm (by simpa using m_le x x)
  (by simpa using m_ge x x)

private theorem m_half {b : ℝ} (h1 : 1 / 2 ≤ b) (h2 : b ≤ 1) : m (1 / 2) b = 1 / 2 := by
  rw [m, min_eq_left h1]
  exact max_eq_left ((min_le_right _ _).trans (by linarith))

private theorem m_one {b : ℝ} (h1 : 3 / 4 ≤ b) (h2 : b ≤ 1) : m 1 b = 1 := by
  rw [m, max_eq_left h2, min_eq_left (by linarith : (1 : ℝ) ≤ 2 * (1 + b) - 5 / 2)]
  exact max_eq_right (min_le_left _ _)

private theorem m_reflect (x y : ℝ) :
    m (5 / 4 - x / 2) (5 / 4 - y / 2) = 5 / 4 - m x y / 2 := by
  simp only [m, min_def, max_def]
  split_ifs <;> linarith

private theorem continuous_m : Continuous fun p : ℝ × ℝ ↦ m p.1 p.2 := by unfold m; fun_prop

/-- The conditions kept along the iteration. -/
private structure Good (ν : C(I × I, ℝ)) : Prop where
  nonneg : ∀ p, 0 ≤ ν p
  le_one : ∀ p, ν p ≤ 1
  symm : ∀ x y, ν (x, y) = ν (y, x)
  eq_m : ∀ x y : I, 1 / 2 ≤ x.val → 1 / 2 ≤ y.val → ν (x, y) = m x y

private theorem step_boundary {ν : C(I × I, ℝ)} (h : Good ν) (p : I × I)
    (hp : min p.1.val p.2.val = 1 / 2) : ν (F p.1, F p.2) / 2 = m p.1 p.2 := by
  have key (x y : I) (hx : x.val = 1 / 2) (hy : 1 / 2 ≤ y.val) :
      ν (F x, F y) / 2 = m x y := by
    have h1 : (F x).val = 1 := by rw [F_left hx.le, hx]; norm_num
    have h2 := F_right hy
    have h3 := y.property.2
    rw [h.eq_m _ _ (by rw [h1]; norm_num) (by rw [h2]; linarith), h1, h2,
      m_one (by linarith) (by linarith), hx, m_half hy h3]
  rcases le_total p.1.val p.2.val with hle | hle
  · rw [min_eq_left hle] at hp
    exact key _ _ hp (hp ▸ hle)
  · rw [min_eq_right hle] at hp
    rw [h.symm, m_comm]
    exact key _ _ hp (hp ▸ hle)

open Classical in
/-- One step of the iteration. -/
private noncomputable def step (ν : {ν : C(I × I, ℝ) // Good ν}) : C(I × I, ℝ) where
  toFun p := if min p.1.val p.2.val ≤ 1 / 2 then ν.val (F p.1, F p.2) / 2 else m p.1 p.2
  continuous_toFun := by
    have hF := continuous_F
    have hm := continuous_m
    refine Continuous.if_le (by fun_prop) (hm.comp (f := fun p : I × I ↦ (p.1.val, p.2.val))
      (by fun_prop)) (by fun_prop) continuous_const fun p hp ↦ step_boundary ν.property p hp

private theorem step_low (ν : {ν : C(I × I, ℝ) // Good ν}) {x y : I}
    (h : min x.val y.val ≤ 1 / 2) : step ν (x, y) = ν.val (F x, F y) / 2 := ite_eq_left h

private theorem step_high (ν : {ν : C(I × I, ℝ) // Good ν}) {x y : I} (hx : 1 / 2 ≤ x.val)
    (hy : 1 / 2 ≤ y.val) : step ν (x, y) = m x y := by
  by_cases h : min x.val y.val ≤ 1 / 2
  · rw [step_low ν h]
    exact step_boundary ν.property (x, y) (le_antisymm h (le_min hx hy))
  · exact ite_eq_right h

private theorem good_step (ν : {ν : C(I × I, ℝ) // Good ν}) : Good (step ν) := by
  have hν := ν.property
  have cases (x y : I) : min x.val y.val ≤ 1 / 2 ∨ (1 / 2 ≤ x.val ∧ 1 / 2 ≤ y.val) := by
    rcases le_total (min x.val y.val) (1 / 2) with h | h
    · exact Or.inl h
    · exact Or.inr ⟨h.trans (min_le_left _ _), h.trans (min_le_right _ _)⟩
  refine ⟨fun p ↦ ?_, fun p ↦ ?_, fun x y ↦ ?_, fun x y hx hy ↦ step_high ν hx hy⟩
  · rcases cases p.1 p.2 with h | h
    · rw [step_low ν h]; have := hν.nonneg (F p.1, F p.2); linarith
    · rw [step_high ν h.1 h.2]; exact (le_min p.1.property.1 p.2.property.1).trans (m_ge _ _)
  · rcases cases p.1 p.2 with h | h
    · rw [step_low ν h]; have := hν.le_one (F p.1, F p.2); linarith
    · rw [step_high ν h.1 h.2]; exact (m_le _ _).trans (max_le p.1.property.2 p.2.property.2)
  · rcases cases x y with h | h
    · rw [step_low ν h, step_low ν (by rwa [min_comm]), hν.symm]
    · rw [step_high ν h.1 h.2, step_high ν h.2 h.1, m_comm]

/-- The starting point of the iteration. -/
private noncomputable def start : C(I × I, ℝ) where
  toFun p := m (max p.1.val (1 / 2)) (max p.2.val (1 / 2))
  continuous_toFun := continuous_m.comp
    (f := fun p : I × I ↦ (max p.1.val (1 / 2), max p.2.val (1 / 2))) (by fun_prop)

private theorem good_start : Good start := by
  refine ⟨fun p ↦ ?_, fun p ↦ ?_, fun x y ↦ m_comm _ _, fun x y hx hy ↦ ?_⟩
  · refine le_trans (le_min ?_ ?_) (m_ge _ _) <;> exact le_max_of_le_right (by norm_num)
  · refine (m_le _ _).trans (max_le ?_ ?_)
    · exact max_le p.1.property.2 (by norm_num)
    · exact max_le p.2.property.2 (by norm_num)
  · change m (max x.val (1 / 2)) (max y.val (1 / 2)) = _
    rw [max_eq_left hx, max_eq_left hy]

/-- The iteration. -/
private noncomputable def seq : ℕ → {ν : C(I × I, ℝ) // Good ν}
  | 0 => ⟨start, good_start⟩
  | n + 1 => ⟨step (seq n), good_step (seq n)⟩

private theorem dist_seq (n : ℕ) : dist (seq n).val (seq (n + 1)).val ≤ 1 / 2 ^ n := by
  induction n with
  | zero =>
    refine (ContinuousMap.dist_le (by norm_num)).2 fun p ↦ ?_
    rw [Real.dist_eq, abs_le]
    have h1 := (seq 0).property.nonneg p
    have h2 := (seq 0).property.le_one p
    have h3 := (seq 1).property.nonneg p
    have h4 := (seq 1).property.le_one p
    constructor <;> norm_num <;> linarith
  | succ n ih =>
    refine (ContinuousMap.dist_le (by positivity)).2 fun p ↦ ?_
    change dist (step (seq n) p) (step (seq (n + 1)) p) ≤ _
    rcases le_total (min p.1.val p.2.val) (1 / 2) with h | h
    · rw [step_low _ h, step_low _ h, Real.dist_eq, ← sub_div, abs_div, ← Real.dist_eq]
      have := (ContinuousMap.dist_apply_le_dist (F p.1, F p.2)).trans ih
      rw [abs_two, pow_succ, ← div_div]
      linarith
    · have hx := h.trans (min_le_left _ _)
      have hy := h.trans (min_le_right _ _)
      rw [step_high _ hx hy, step_high _ hx hy, dist_self]
      positivity

private theorem seq_self (n : ℕ) (x : I) : |(seq n).val (x, x) - x.val| ≤ 1 / 2 ^ n := by
  induction n generalizing x with
  | zero =>
    have h1 := (seq 0).property.nonneg (x, x)
    have h2 := (seq 0).property.le_one (x, x)
    rw [abs_le]
    constructor <;> norm_num <;> linarith [x.property.1, x.property.2]
  | succ n ih =>
    change |step (seq n) (x, x) - x.val| ≤ _
    rcases le_total x.val (1 / 2) with h | h
    · rw [step_low _ (by simpa using h)]
      have := ih (F x)
      rw [F_left h] at this
      rw [show (seq n).val (F x, F x) / 2 - x.val = ((seq n).val (F x, F x) - 2 * x.val) / 2 by
        ring, abs_div, abs_two, pow_succ, ← div_div]
      linarith
    · rw [step_high _ h h, m_self, sub_self, abs_zero]
      positivity

private theorem exists_mean : ∃ μ : C(I × I, ℝ), Good μ ∧ (∀ x, μ (x, x) = x.val) ∧
    ∀ x y : I, min x.val y.val ≤ 1 / 2 → μ (x, y) = μ (F x, F y) / 2 := by
  have hc : CauchySeq fun n ↦ (seq n).val := by
    refine cauchySeq_of_le_geometric (1 / 2) 1 (by norm_num) fun n ↦ ?_
    simpa using dist_seq n
  obtain ⟨μ, hμ⟩ := cauchySeq_tendsto_of_complete hc
  have pt (p : I × I) : Tendsto (fun n ↦ (seq n).val p) atTop (𝓝 (μ p)) :=
    ((ContinuousEvalConst.continuous_eval_const p).tendsto μ).comp hμ
  refine ⟨μ, ⟨fun p ↦ ?_, fun p ↦ ?_, fun x y ↦ ?_, fun x y hx hy ↦ ?_⟩, fun x ↦ ?_, fun x y h ↦ ?_⟩
  · exact ge_of_tendsto' (pt p) fun n ↦ (seq n).property.nonneg p
  · exact le_of_tendsto' (pt p) fun n ↦ (seq n).property.le_one p
  · exact tendsto_nhds_unique (pt _) ((pt (y, x)).congr fun n ↦ (seq n).property.symm _ _)
  · exact tendsto_nhds_unique (pt _)
      (tendsto_const_nhds.congr fun n ↦ ((seq n).property.eq_m x y hx hy).symm)
  · refine tendsto_nhds_unique (pt _) (tendsto_iff_dist_tendsto_zero.2 ?_)
    refine squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ (seq_self n x : _ ≤ _)) ?_
    simpa using tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num) (by norm_num)
  · refine tendsto_nhds_unique ((tendsto_add_atTop_iff_nat 1).2 (pt _))
      (((pt (F x, F y)).div_const 2).congr fun n ↦ ?_)
    exact (step_low (seq n) h).symm

/-- A continuous surjection of the interval which preserves a mean need not be monotone. -/
public theorem op4029 :
    ¬ PearlTopologyProceedings2.CharatonikMeanPreservingIntervalSurjectionMonotone := by
  intro H
  obtain ⟨μ, hg, hs, hF⟩ := exists_mean
  let μ' (p : I × I) : I := ⟨μ p, hg.nonneg p, hg.le_one p⟩
  have surj : Function.Surjective F := fun y ↦ by
    have hy := y.property
    refine ⟨⟨y.val / 2, by linarith [hy.1], by linarith [hy.2]⟩, Subtype.ext ?_⟩
    rw [F_left (by simp only; linarith [hy.2])]
    simp only
    ring
  have mono := H F μ' continuous_F surj (by fun_prop) (fun x ↦ Subtype.ext (hs x))
    (fun x y ↦ Subtype.ext (hg.symm x y)) (fun x y ↦ Subtype.ext (by
      change (F (μ' (x, y))).val = μ (F x, F y)
      rcases le_total (min x.val y.val) (1 / 2) with h | h
      · have h1 : (μ' (x, y)).val = μ (F x, F y) / 2 := hF x y h
        have h2 := hg.le_one (F x, F y)
        rw [F_left (by rw [h1]; linarith), h1]
        ring
      · have hx := h.trans (min_le_left _ _)
        have hy := h.trans (min_le_right _ _)
        have h1 : (μ' (x, y)).val = m x y := hg.eq_m x y hx hy
        have h2 := F_right hx
        have h3 := F_right hy
        have h4 := x.property.2
        have h5 := y.property.2
        rw [F_right (by rw [h1]; exact h.trans (m_ge _ _)), h1,
          hg.eq_m _ _ (by rw [h2]; linarith) (by rw [h3]; linarith), h2, h3, m_reflect]))
  have hconn := (mono.2.2 ⟨5 / 6, by norm_num, by norm_num⟩).isPreconnected.ordConnected
  have h1 : (⟨5 / 12, by norm_num, by norm_num⟩ : I) ∈ F ⁻¹' {⟨5 / 6, by norm_num, by norm_num⟩} :=
    Subtype.ext (by rw [F_left (by norm_num)]; norm_num)
  have h2 : (⟨5 / 6, by norm_num, by norm_num⟩ : I) ∈ F ⁻¹' {⟨5 / 6, by norm_num, by norm_num⟩} :=
    Subtype.ext (by rw [F_right (by norm_num)]; norm_num)
  have h0 : (⟨1 / 2, by norm_num, by norm_num⟩ : I) ∈
      Icc (⟨5 / 12, by norm_num, by norm_num⟩ : I) ⟨5 / 6, by norm_num, by norm_num⟩ :=
    ⟨Subtype.mk_le_mk.2 (by norm_num), Subtype.mk_le_mk.2 (by norm_num)⟩
  have h3 := hconn.out h1 h2 h0
  have h4 := congrArg Subtype.val h3
  rw [F_left le_rfl] at h4
  norm_num at h4

end TopologyByExample.OpenProblems.Resolved.IntervalMean
