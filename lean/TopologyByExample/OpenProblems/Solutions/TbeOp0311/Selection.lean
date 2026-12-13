/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Selection over a zero-dimensional Lindelöf space

For a family of nonempty closed subsets of a complete metric space, assume the set
of parameters whose fiber meets an open set is open. A locally constant approximate
selection is obtained by taking the first member of a countable clopen cover.
Making the approximations successively closer gives an exact continuous selection.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0311

variable {P M : Type} [TopologicalSpace P] [ZeroDimensionalSpace P] [LindelofSpace P]
  [MetricSpace M]

private theorem select_open (S : P → M → Prop) (hn : ∀ x, ∃ y, S x y)
    (ho : ∀ y, IsOpen {x | S x y}) : ∃ f, Continuous f ∧ ∀ x, S x (f x) := by
  classical
  choose g hg using hn
  cases isEmpty_or_nonempty P with
  | inl h => exact ⟨g, continuous_of_const (fun a => isEmptyElim a), hg⟩
  | inr h =>
    choose U hU hx hsub using fun x =>
      isTopologicalBasis_isClopen.mem_nhds_iff.mp ((ho (g x)).mem_nhds (hg x))
    obtain ⟨i, hi⟩ := isLindelof_univ.indexed_countable_subcover U
      (fun x => IsClopen.isOpen (hU x)) (fun x _ => mem_iUnion.mpr ⟨x, hx x⟩)
    have ex (x : P) : ∃ n, x ∈ U (i n) := mem_iUnion.mp (hi (mem_univ x))
    let k (x : P) := Nat.find (ex x)
    refine ⟨fun x => g (i (k x)), continuous_iff_continuousAt.mpr ?_, fun x =>
      hsub _ (Nat.find_spec (ex x))⟩
    intro x
    have hbefore : ∀ᶠ y in 𝓝 x, ∀ n ∈ Iio (k x), y ∉ U (i n) := by
      refine (eventually_all_finite (finite_Iio _)).mpr fun n hn' => ?_
      exact (IsClopen.isClosed (hU (i n))).isOpen_compl.mem_nhds (Nat.find_min (ex x) hn')
    have hnow : ∀ᶠ y in 𝓝 x, y ∈ U (i (k x)) :=
      (IsClopen.isOpen (hU _)).mem_nhds (Nat.find_spec (ex x))
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [hbefore, hnow] with y hy hy'
    have : k y = k x := (Nat.find_eq_iff (ex y)).mpr ⟨hy', hy⟩
    exact congrArg (fun j => g (i j)) this.symm

theorem selection [CompleteSpace M] (R : P → M → Prop) (hn : ∀ x, ∃ y, R x y)
    (hc : ∀ x, IsClosed {y | R x y})
    (ho : ∀ U : Set M, IsOpen U → IsOpen {x | ∃ y ∈ U, R x y}) :
    ∃ f, Continuous f ∧ ∀ x, R x (f x) := by
  let r (n : ℕ) := (1 / 2 : ℝ) ^ n
  have rp (n) : 0 < r n := by unfold r; positivity
  let A (n : ℕ) (x : P) (y : M) := ∃ z ∈ Metric.ball y (r n), R x z
  have ha (n) (y) : IsOpen {x | A n x y} := ho _ Metric.isOpen_ball
  let F (n) := {g : P → M // Continuous g ∧ ∀ x, A n x (g x)}
  obtain ⟨g, hg⟩ := select_open (A 0) (fun x => by
    obtain ⟨y, hy⟩ := hn x
    exact ⟨y, y, Metric.mem_ball_self (rp 0), hy⟩) (ha 0)
  have step (n) (f : F n) : ∃ g : F (n + 1), ∀ x, dist (f.val x) (g.val x) < r n := by
    obtain ⟨g', hg', h⟩ := select_open (fun x y => dist (y : M) (f.val x) < r n ∧ A (n+1) x y)
      (fun x => by
        obtain ⟨y, hy, hRy⟩ := f.property.2 x
        exact ⟨y, hy, y, Metric.mem_ball_self (rp _), hRy⟩)
      (fun y => (isOpen_lt (continuous_const.dist f.property.1) continuous_const).inter
        (ha _ y))
    exact ⟨⟨g', hg', fun x => (h x).2⟩, fun x => by rw [dist_comm]; exact (h x).1⟩
  choose next hnext using step
  let a : ∀ n, F n := Nat.rec (motive := F) ⟨g, hg⟩ next
  let u (n) := (a n).val
  have bound (x : P) (n : ℕ) : dist (u n x) (u (n+1) x) ≤ 1 * (1/2 : ℝ)^n := by
    rw [one_mul]
    exact (hnext n (a n) x).le
  have half : (1 / 2 : ℝ) < 1 := by norm_num
  choose f hf using fun x =>
    cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric _ _ half (bound x))
  have hr : Tendsto r atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) half
  have hu : TendstoUniformly u f atTop := by
    refine Metric.tendstoUniformly_iff.mpr fun ε hε => ?_
    filter_upwards [hr.eventually (gt_mem_nhds (half_pos hε))] with n hn' x
    rw [dist_comm]
    apply lt_of_le_of_lt (dist_le_of_le_geometric_of_tendsto _ _ half (bound x) (hf x) n)
    change r n < ε / 2 at hn'
    unfold r at hn'
    rw [one_mul, div_lt_iff₀ (by norm_num : (0 : ℝ) < 1 - 1 / 2)]
    linarith
  refine ⟨f, hu.continuous (Eventually.frequently (Eventually.of_forall fun n =>
    (a n).property.1)), fun x => ?_⟩
  change f x ∈ {y | R x y}
  rw [← (hc x).closure_eq, Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨n, hn₁, hn₂⟩ := ((hr.eventually (gt_mem_nhds (half_pos hε))).and
    (Metric.tendstoUniformly_iff.mp hu _ (half_pos hε))).exists
  obtain ⟨z, hz, hR⟩ := (a n).property.2 x
  refine ⟨z, hR, lt_of_le_of_lt (dist_triangle _ (u n x) _) ?_⟩
  rw [dist_comm (u n x) z]
  exact (add_lt_add (hn₂ x) (lt_trans (Metric.mem_ball.mp hz) hn₁)).trans_eq (add_halves ε)

end TopologyByExample.OpenProblems.Solutions.TbeOp0311
