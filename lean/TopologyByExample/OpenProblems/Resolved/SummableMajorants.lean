/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Quasinormal convergence from summable majorants

Apply the summable majorant property to all the increments in continuous
approximations to the tail oscillations, weighted geometrically. This gives
one continuous approximation per tail, with summable error at each point.
A second application to the positive parts of the successive differences
bounds the tail oscillations by the tails of a single convergent series.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology
open TopologyByExample.OpenProblems.SpmAndArxivSurveys

namespace TopologyByExample.OpenProblems.Resolved.SummableMajorants

noncomputable section

variable {X : Type} [TopologicalSpace X]

private def r (n : ℕ) := (1 / 2 : ℝ) ^ n

private theorem rpos (n : ℕ) : 0 < r n := by unfold r; positivity

private theorem rs : Summable r := summable_geometric_of_lt_one (by norm_num) (by norm_num)

private theorem diagonal (hc : IsSigmaSigmaStarSpace X) (v : ℕ → ℕ → C(X, ℝ))
    (hv : ∀ n k x, 0 ≤ v n k x ∧ v n k x ≤ 1)
    (hm : ∀ n k x, v n k x ≤ v n (k + 1) x) :
    ∃ K : ℕ → ℕ, ∀ x, ∀ᶠ n in atTop, ∀ k, v n k x ≤ v n (K n) x + r n := by
  let d (n k : ℕ) : C(X, ℝ) :=
    ⟨fun x ↦ r n * (v n (k + 1) x - v n k x), by fun_prop⟩
  have hn (n k : ℕ) (x : X) : 0 ≤ d n k x :=
    mul_nonneg (rpos n).le (sub_nonneg.mpr (hm n k x))
  have hsum (x : X) (n m : ℕ) : ∑ k ∈ Finset.range m, d n k x ≤ r n := by
    change ∑ k ∈ Finset.range m, r n * (v n (k + 1) x - v n k x) ≤ r n
    rw [← Finset.mul_sum, Finset.sum_range_sub (fun k ↦ v n k x)]
    exact mul_le_of_le_one_right (rpos n).le
      ((sub_le_self _ (hv n 0 x).1).trans (hv n m x).2)
  let D (p : ℕ × ℕ) := d p.1 p.2
  have hs (x : X) : Summable (fun p : ℕ × ℕ ↦ D p x) := by
    refine (summable_prod_of_nonneg (fun p ↦ hn _ _ x)).mpr ⟨fun n ↦
      summable_of_sum_range_le (fun k ↦ hn n k x) (hsum x n), ?_⟩
    exact Summable.of_nonneg_of_le (fun n ↦ tsum_nonneg fun k ↦ hn n k x)
      (fun n ↦ Real.tsum_le_of_sum_range_le (fun k ↦ hn n k x) (hsum x n)) rs
  obtain ⟨a, ha, hmajor⟩ := hc (D ∘ Nat.unpair) (fun _ x ↦ hn _ _ x)
    (fun x ↦ Nat.pairEquiv.symm.summable_iff.mpr (hs x))
  let b (n k : ℕ) := |a (Nat.pair n k)|
  have hb (n : ℕ) : Summable (b n) :=
    ha.abs.comp_injective fun _ _ e ↦ (Nat.pair_eq_pair.mp e).2
  have ht (n : ℕ) : ∃ K : ℕ, (∑' i, b n (i + K)) ≤ r n * r n := by
    exact ((tendsto_sum_nat_add (b n)).eventually
      (ge_mem_nhds (mul_pos (rpos n) (rpos n)))).exists
  choose K hK using ht
  refine ⟨K, fun x ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hmajor x)
  filter_upwards [eventually_ge_atTop N] with n hNn k
  have hle (j : ℕ) : d n j x ≤ b n j := by
    have h := hN (Nat.pair n j) (hNn.trans (Nat.left_le_pair _ _))
    simpa only [Function.comp_apply, Nat.unpair_pair, D, b] using h.trans (le_abs_self _)
  have hmono := monotone_nat_of_le_succ (f := fun i ↦ v n i x) fun i ↦ hm n i x
  rcases le_total k (K n) with h | h
  · exact (hmono h).trans (le_add_of_nonneg_right (rpos n).le)
  obtain ⟨m, hm'⟩ := Nat.exists_eq_add_of_le h
  have hdiff : r n * (v n k x - v n (K n) x) ≤ r n * r n := by
    calc
      _ = ∑ i ∈ Finset.range m, d n (i + K n) x := by
        change _ = ∑ i ∈ Finset.range m, r n * (v n (i + K n + 1) x - v n (i + K n) x)
        rw [← Finset.mul_sum]
        simp_rw [Nat.add_right_comm _ (K n) 1]
        rw [Finset.sum_range_sub (fun j ↦ v n (j + K n) x), zero_add, hm', add_comm m]
      _ ≤ ∑ i ∈ Finset.range m, b n (i + K n) := Finset.sum_le_sum fun _ _ ↦ hle _
      _ ≤ ∑' i, b n (i + K n) :=
        ((summable_nat_add_iff _).mpr (hb n)).sum_le_tsum _ fun _ _ ↦ abs_nonneg _
      _ ≤ _ := hK n
  exact sub_le_iff_le_add'.mp (le_of_mul_le_mul_left hdiff (rpos n))

private theorem rate (hc : IsSigmaSigmaStarSpace X) (u : ℕ → X → ℝ) (w : ℕ → C(X, ℝ))
    (hu : ∀ x, Antitone (fun n ↦ u n x)) (h0 : ∀ n x, 0 ≤ u n x)
    (ht : ∀ x, Tendsto (fun n ↦ u n x) atTop (𝓝 0))
    (hw : ∀ n x, 0 ≤ w n x ∧ w n x ≤ u n x)
    (ha : ∀ x, ∀ᶠ n in atTop, u n x ≤ w n x + r n) :
    ∃ ε : ℕ → ℝ, (∀ n, 0 < ε n) ∧ Tendsto ε atTop (𝓝 0) ∧
      ∀ x, ∀ᶠ n in atTop, u n x ≤ ε n := by
  let d (n : ℕ) : C(X, ℝ) := ⟨fun x ↦ max 0 (w n x - w (n + 1) x), by fun_prop⟩
  have hd (n : ℕ) (x : X) : 0 ≤ d n x := le_max_left _ _
  have hs (x : X) : Summable (fun n ↦ d n x) := by
    have hsum : Summable (fun n ↦ u n x - u (n + 1) x) := by
      refine summable_of_sum_range_le (fun n ↦ sub_nonneg.mpr (hu x (Nat.le_succ n)))
        (c := u 0 x) fun n ↦ ?_
      rw [Finset.sum_range_sub' (fun i ↦ u i x)]
      exact sub_le_self _ (h0 n x)
    apply (hsum.add ((summable_nat_add_iff 1).mpr rs)).of_norm_bounded_eventually_nat
    filter_upwards [(tendsto_add_atTop_nat 1).eventually (ha x)] with n hn
    rw [Real.norm_eq_abs, abs_of_nonneg (hd n x)]
    change max 0 (w n x - w (n + 1) x) ≤ u n x - u (n + 1) x + r (n + 1)
    exact max_le (add_nonneg (sub_nonneg.mpr (hu x (Nat.le_succ n))) (rpos _).le)
      (by linarith [(hw n x).2])
  obtain ⟨a, ha', hb⟩ := hc d hd hs
  let b (n : ℕ) := |a n|
  refine ⟨fun n ↦ (∑' i, b (i + n)) + r n, fun n ↦
    add_pos_of_nonneg_of_pos (tsum_nonneg fun _ ↦ abs_nonneg _) (rpos n), ?_, fun x ↦ ?_⟩
  · simpa using (tendsto_sum_nat_add b).add rs.tendsto_atTop_zero
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hb x)
  filter_upwards [eventually_ge_atTop N, ha x] with n hn' hxn
  refine hxn.trans (add_le_add_left ?_ _)
  have hw0 : Tendsto (fun i ↦ w (i + n) x) atTop (𝓝 0) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
      ((ht x).comp (tendsto_add_atTop_nat n)) (fun _ ↦ (hw _ _).1) (fun _ ↦ (hw _ _).2)
  have hdiff := (tendsto_const_nhds (x := w n x)).sub hw0
  rw [sub_zero] at hdiff
  refine le_of_tendsto hdiff (Eventually.of_forall fun m ↦ ?_)
  calc
    w n x - w (m + n) x = ∑ i ∈ Finset.range m, (w (i + n) x - w (i + 1 + n) x) := by
      rw [Finset.sum_range_sub' (fun i ↦ w (i + n) x), zero_add]
    _ ≤ ∑ i ∈ Finset.range m, b (i + n) := by
      refine Finset.sum_le_sum fun i _ ↦ ?_
      rw [Nat.add_right_comm i 1 n]
      exact (le_max_right _ _).trans ((hn _ (hn'.trans (Nat.le_add_left _ _))).trans
        (le_abs_self _))
    _ ≤ ∑' i, b (i + n) :=
      ((summable_nat_add_iff n).mpr ha'.abs).sum_le_tsum _ fun _ _ ↦ abs_nonneg _

private def step (f : ℕ → C(X, ℝ)) (n i j : ℕ) : C(X, ℝ) :=
  ⟨fun x ↦ min 1 |f (n + i) x - f (n + j) x|, by fun_prop⟩

private def partialOsc (f : ℕ → C(X, ℝ)) (n : ℕ) : ℕ → C(X, ℝ)
  | 0 => 0
  | k + 1 => ⟨fun x ↦ max (partialOsc f n k x)
      (step f n k.unpair.1 k.unpair.2 x), by fun_prop⟩

private theorem partial_le (f : ℕ → C(X, ℝ)) (n : ℕ) (x : X) {b : ℝ}
    (hb : 0 ≤ b) (h : ∀ i j, step f n i j x ≤ b) (k : ℕ) :
    partialOsc f n k x ≤ b := by
  induction k with
  | zero => exact hb
  | succ k ih => exact max_le ih (h _ _)

/-- A pointwise convergent sequence has a common eventual error bound tending to zero. -/
private theorem controlled (hc : IsSigmaSigmaStarSpace X) (f : ℕ → C(X, ℝ)) (g : X → ℝ)
    (ht : ∀ x, Tendsto (fun n ↦ f n x) atTop (𝓝 (g x))) :
    ∃ ε : ℕ → ℝ, (∀ n, 0 < ε n) ∧ Tendsto ε atTop (𝓝 0) ∧
      ∀ x, ∀ᶠ n in atTop, |f n x - g x| ≤ ε n := by
  let u (n : ℕ) (x : X) := ⨆ k, partialOsc f n k x
  have hm (n k : ℕ) (x : X) : partialOsc f n k x ≤ partialOsc f n (k + 1) x :=
    le_max_left _ _
  have hv (n k : ℕ) (x : X) : 0 ≤ partialOsc f n k x ∧ partialOsc f n k x ≤ 1 := by
    refine ⟨?_, partial_le f n x zero_le_one (fun _ _ ↦ min_le_left _ _) k⟩
    induction k with
    | zero => exact le_rfl
    | succ k ih => exact ih.trans (hm _ _ _)
  have hu (n k : ℕ) (x : X) : partialOsc f n k x ≤ u n x :=
    le_ciSup ⟨1, forall_mem_range.mpr fun j ↦ (hv n j x).2⟩ k
  have hu0 (n : ℕ) (x : X) : 0 ≤ u n x := hu n 0 x
  have hstep (n i j : ℕ) (x : X) : step f n i j x ≤ u n x := by
    have h (k : ℕ) : step f n k.unpair.1 k.unpair.2 x ≤ u n x :=
      (le_max_right _ _).trans (hu n (k + 1) x)
    simpa only [Nat.unpair_pair] using h (Nat.pair i j)
  have hanti (x : X) : Antitone (fun n ↦ u n x) := by
    refine antitone_nat_of_succ_le fun n ↦ ciSup_le (partial_le f _ x (hu0 n x) ?_)
    intro i j
    simpa [step, Nat.add_assoc] using hstep n (1 + i) (1 + j) x
  have hu_lim (x : X) : Tendsto (fun n ↦ u n x) atTop (𝓝 0) := by
    refine tendsto_order.2 ⟨fun b hb ↦ Eventually.of_forall fun n ↦ hb.trans_le (hu0 n x),
      fun b hb ↦ ?_⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp ((Metric.tendsto_nhds.mp (ht x)) (b / 4)
      (by positivity))
    filter_upwards [eventually_ge_atTop N] with n hn
    refine lt_of_le_of_lt (b := b / 2) (ciSup_le (partial_le f n x (by positivity) ?_))
      (by linarith)
    intro i j
    refine (min_le_right _ _).trans ?_
    rw [← Real.dist_eq]
    exact (dist_triangle_right _ _ (g x)).trans (by
      linarith [hN (n + i) (by omega), hN (n + j) (by omega)])
  obtain ⟨K, hK⟩ := diagonal hc (partialOsc f) hv hm
  obtain ⟨ε, hp, he, hε⟩ := rate hc u (fun n ↦ partialOsc f n (K n)) hanti hu0 hu_lim
    (fun n x ↦ ⟨(hv n _ x).1, hu n _ x⟩)
    (fun x ↦ (hK x).mono fun _ hk ↦ ciSup_le hk)
  refine ⟨ε, hp, he, fun x ↦ ?_⟩
  filter_upwards [hε x, he.eventually (gt_mem_nhds zero_lt_one)] with n hn hn1
  have hfn : Tendsto (fun i ↦ |f n x - f (n + i) x|) atTop (𝓝 |f n x - g x|) :=
    (tendsto_const_nhds.sub ((ht x).comp
      (tendsto_atTop_mono (fun i ↦ Nat.le_add_left i n) tendsto_id))).abs
  refine le_of_tendsto hfn (Eventually.of_forall fun i ↦ ?_)
  have h := (hstep n 0 i x).trans hn
  exact (min_le_iff.mp h).resolve_left (not_le.mpr hn1)

end

/-- TBE-OP-4094. Pointwise convergence to any real function is quasinormal. -/
public theorem proved : SpmSigmaSigmaStarImpliesQN :=
  fun _ _ hc f g ht ↦ controlled hc f g ht

end TopologyByExample.OpenProblems.Resolved.SummableMajorants
