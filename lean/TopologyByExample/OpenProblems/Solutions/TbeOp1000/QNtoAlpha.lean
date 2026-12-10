/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1000.Basic

/-!
# If `X` is a `QN`-space then `C_p(X)` is an `α₁`-space

Let rows `s i` converge to `f` in `C_p(X)`. Index all terms by `k = ⟨i, m⟩` (the pairing
function) and put `h k = min (1 / (i + 1)) |s i m - f|`. These continuous functions tend to
`0` pointwise, so the `QN` property gives a control sequence `d k → 0` with `h k x ≤ d k` for
all large `k`, at every `x`. The single sequence takes the value `s i m` at index `k` when
`d k < 1 / (i + 1)`, and the value `f` otherwise. Each row is eventually used, because
`d ⟨i, m⟩ → 0` as `m` grows; and at each point the distance of the `k`-th term to `f` is at
most `d k` for all large `k`, because whenever `s i m` is used the minimum defining `h k` is
the second term.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1000

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress2

variable {X : Type} [TopologicalSpace X]

/-- If `X` is a `QN`-space, then `C_p(X)` is an `α₁`-space. -/
theorem alpha1_of_qn (hX : IsQNSpace X) : IsAlpha1Space (CpSpace X) := by
  intro f s hs
  have hs' : ∀ i x, Tendsto (fun m => (s i m).val x) atTop (𝓝 (f.val x)) :=
    fun i => tendsto_cp_iff.1 (hs i)
  set e : ℕ → ℝ := fun i => 1 / ((i : ℝ) + 1) with he
  have he0 : ∀ i, 0 < e i := fun i => by positivity
  set h : ℕ → X → ℝ := fun k x =>
    min (e (Nat.unpair k).1) |(s (Nat.unpair k).1 (Nat.unpair k).2).val x - f.val x| with hh
  have hcont : ∀ k, Continuous (h k) := fun k =>
    continuous_const.min (((s _ _).property.sub f.property).abs)
  have hnn : ∀ k x, 0 ≤ h k x := fun k x => le_min (he0 _).le (abs_nonneg _)
  have hlim : ∀ x, Tendsto (fun k => h k x) atTop (𝓝 0) := by
    intro x
    rw [Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨I, hI⟩ := eventually_atTop.1
      ((tendsto_one_div_add_atTop_nhds_zero_nat).eventually (gt_mem_nhds hε))
    have hrow : ∀ i, ∀ᶠ m in atTop, |(s i m).val x - f.val x| < ε := fun i => by
      simpa only [Real.dist_eq] using (Metric.tendsto_nhds.1 (hs' i x)) ε hε
    obtain ⟨M, hM⟩ := eventually_atTop.1 (eventually_forall_le I hrow)
    filter_upwards [eventually_unpair_ge I M] with k hk
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (hnn k x)]
    by_cases hi : I ≤ (Nat.unpair k).1
    · exact (min_le_left _ _).trans_lt (hI _ hi)
    · have hm : M ≤ (Nat.unpair k).2 := hk.resolve_left hi
      exact (min_le_right _ _).trans_lt (hM _ hm _ (by omega))
  obtain ⟨d, hd0, hd, hN⟩ := hX h hcont hlim
  let t : ℕ → CpSpace X := fun k =>
    if d k < e (Nat.unpair k).1 then s (Nat.unpair k).1 (Nat.unpair k).2 else f
  refine ⟨t, ?_, ?_⟩
  · refine tendsto_cp_iff.2 fun x => ?_
    obtain ⟨N, hNx⟩ := hN x
    rw [tendsto_iff_norm_sub_tendsto_zero]
    refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ hd
    filter_upwards [eventually_ge_atTop N] with k hk
    rw [Real.norm_eq_abs]
    by_cases hc : d k < e (Nat.unpair k).1
    · simp only [t, hc, ↓reduceIte]
      have hb := hNx k hk
      rw [abs_of_nonneg (hnn k x)] at hb
      rcases min_le_iff.1 hb with h1 | h1
      · exact absurd h1 (not_le.2 hc)
      · exact h1
    · simp only [t, hc, ↓reduceIte, sub_self, abs_zero]
      exact (hd0 k).le
  · intro i
    have hdi : Tendsto (fun m => d (Nat.pair i m)) atTop (𝓝 0) :=
      hd.comp (tendsto_atTop_mono (Nat.right_le_pair i) tendsto_id)
    obtain ⟨N, hN'⟩ := eventually_atTop.1 (hdi.eventually (gt_mem_nhds (he0 i)))
    refine ⟨N, fun m hm => ⟨Nat.pair i m, ?_⟩⟩
    have hc : d (Nat.pair i m) < e i := hN' m hm
    simp only [t, Nat.unpair_pair, hc, ↓reduceIte]

end TopologyByExample.OpenProblems.Solutions.TbeOp1000
