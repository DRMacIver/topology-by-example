/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1000.Basic

/-!
# If `C_p(X)` is an `α₁`-space then `X` is a `QN`-space

Let continuous `f n` tend to `0` pointwise. The rows `r i n = (i + 1) f n` tend to the zero
function in `C_p(X)`, so the `α₁` property gives one sequence `t → 0` containing a tail of each
row. Choose `N i` so that, for `n ≥ N i`, the term `r i n` is a term of `t` and differs from
every nonzero term among `t 0, …, t i` (possible since `C_p(X)` is Hausdorff). Let `g n` be the
largest `i ≤ n` with `N i' ≤ n` for all `i' ≤ i`; then `g n → ∞`, and the control sequence is
`1 / (g n + 1)`. At a point `x`, once `|t j x| ≤ 1` for `j ≥ J` and `g n ≥ J`, the term
`r (g n) n` is either the zero function or a term `t j` with `j > g n ≥ J`; in both cases
`|f n x| ≤ 1 / (g n + 1)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1000

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress2

variable {X : Type} [TopologicalSpace X]

attribute [local instance] t2Space_cp

/-- If `C_p(X)` is an `α₁`-space, then `X` is a `QN`-space. -/
theorem qn_of_alpha1 (hA : IsAlpha1Space (CpSpace X)) : IsQNSpace X := by
  classical
  intro f hf hlim
  let r : ℕ → ℕ → CpSpace X := fun i n =>
    ⟨fun x => ((i : ℝ) + 1) * f n x, continuous_const.mul (hf n)⟩
  let z : CpSpace X := ⟨fun _ => 0, continuous_const⟩
  have hr : ∀ i, Tendsto (r i) atTop (𝓝 z) := fun i => tendsto_cp_iff.2 fun x => by
    simpa [r, z] using (hlim x).const_mul ((i : ℝ) + 1)
  obtain ⟨t, ht, hrange⟩ := hA z r hr
  have hgood : ∀ i, ∀ᶠ n in atTop, r i n ∈ range t ∧ ∀ j ≤ i, t j ≠ z → r i n ≠ t j := by
    intro i
    refine (eventually_atTop.2 (hrange i)).and (eventually_forall_le i fun j => ?_)
    by_cases hj : t j = z
    · exact Eventually.of_forall fun _ h => absurd hj h
    · exact ((hr i).eventually (eventually_ne_nhds (Ne.symm hj))).mono fun _ hn _ => hn
  choose N hN using fun i => eventually_atTop.1 (hgood i)
  let g : ℕ → ℕ := fun n => Nat.findGreatest (fun i => ∀ i' ≤ i, N i' ≤ n) n
  have hgtop : Tendsto g atTop atTop := by
    refine tendsto_atTop.2 fun J => ?_
    filter_upwards [eventually_ge_atTop J,
      eventually_forall_le J fun i' => eventually_ge_atTop (N i')] with n hn hP
    exact Nat.le_findGreatest hn hP
  refine ⟨fun n => 1 / ((g n : ℝ) + 1), fun n => by positivity,
    tendsto_one_div_add_atTop_nhds_zero_nat.comp hgtop, fun x => ?_⟩
  have htx : Tendsto (fun j => (t j).val x) atTop (𝓝 0) := tendsto_cp_iff.1 ht x
  obtain ⟨J, hJ⟩ := eventually_atTop.1 ((Metric.tendsto_nhds.1 htx) 1 one_pos)
  obtain ⟨K, hK⟩ := eventually_atTop.1
    ((hgtop.eventually_ge_atTop J).and (eventually_ge_atTop (N 0)))
  refine ⟨K, fun n hn => ?_⟩
  obtain ⟨hgJ, hN0⟩ := hK n hn
  set i := g n with hi
  have hP : ∀ i' ≤ i, N i' ≤ n :=
    Nat.findGreatest_spec (P := fun i => ∀ i' ≤ i, N i' ≤ n) (m := 0) (Nat.zero_le n)
      fun i' hi' => by rw [Nat.le_zero.1 hi']; exact hN0
  obtain ⟨⟨j, hj⟩, hne⟩ := hN i n (hP i le_rfl)
  have hval : (t j).val x = ((i : ℝ) + 1) * f n x := by rw [hj]
  have hpos : (0 : ℝ) < (i : ℝ) + 1 := by positivity
  by_cases hz : t j = z
  · have h0 : ((i : ℝ) + 1) * f n x = 0 := by rw [← hval, hz]
    rw [(mul_eq_zero.1 h0).resolve_left hpos.ne', abs_zero]
    positivity
  · have hji : i < j := by
      by_contra hle
      exact hne j (not_lt.1 hle) hz hj.symm
    have h1 := hJ j (by omega)
    rw [Real.dist_eq, sub_zero, hval, abs_mul, abs_of_pos hpos] at h1
    rw [le_div_iff₀ hpos, mul_comm]
    exact h1.le

end TopologyByExample.OpenProblems.Solutions.TbeOp1000
