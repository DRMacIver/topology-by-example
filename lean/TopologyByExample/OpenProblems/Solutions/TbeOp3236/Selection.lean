/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.InductiveDimension.Classes
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Continuous selections on zero-dimensional compact spaces

An open cover admits a finite clopen partition subordinate to it. Applying this to
successively finer approximate selections gives a selection into a complete metric space.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology Metric Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

private theorem choose_continuous {P M : Type} [TopologicalSpace P] [TopologicalSpace M]
    [CompactSpace P] [ZeroDimensionalSpace P] (R : P → M → Prop)
    (ho : ∀ y, IsOpen {x | R x y}) (hn : ∀ x, ∃ y, R x y) :
    ∃ f : C(P, M), ∀ x, R x (f x) := by
  classical
  choose y hy using hn
  choose D hc hmem hsub using fun x => exists_isClopen_mem_of_isOpen (ho (y x)) (hy x)
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover D (fun x => (hc x).isOpen)
    (fun x _ => mem_iUnion.2 ⟨x, hmem x⟩)
  obtain ⟨C, hC, _, hCD, hcov, hd⟩ := exists_clopen_partition_of_clopen_cover
    (Z := fun _ : F => (∅ : Set P)) (D := fun i : F => D i) (fun _ => isClosed_empty)
    (fun i => hc i) (fun _ => empty_subset _) (by simp [Set.PairwiseDisjoint, Set.Pairwise])
  have hex (x : P) : ∃ i, x ∈ C i := by
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.1 (hF (mem_univ x))
    exact mem_iUnion.1 (hcov (mem_iUnion.2 ⟨⟨i, hi⟩, hx⟩))
  choose i hi using hex
  let f (x : P) := y (i x)
  have hfc : Continuous f := by
    apply continuous_iff_continuousAt.2
    intro x
    apply (continuousAt_const (y := f x)).congr_of_eventuallyEq
    filter_upwards [(hC (i x)).isOpen.mem_nhds (hi x)] with z hz
    have hix : i z = i x := by
      by_contra he
      exact Set.disjoint_left.1 (hd (mem_univ _) (mem_univ _) he) (hi z) hz
    exact congrArg (fun j : F => y j) hix
  exact ⟨⟨f, hfc⟩, fun x => hsub _ (hCD _ (hi x))⟩

/-- A lower semicontinuous family of nonempty closed sets in a complete metric space
has a continuous selection over every zero-dimensional compact parameter space. -/
theorem clopen_selection {P M : Type} [TopologicalSpace P] [CompactSpace P]
    [ZeroDimensionalSpace P] [MetricSpace M] [CompleteSpace M] (F : P → Set M)
    (hL : ∀ O, IsOpen O → IsOpen {x | (F x ∩ O).Nonempty})
    (hF : ∀ x, (F x).Nonempty) (hc : ∀ x, IsClosed (F x)) :
    ∃ f : C(P, M), ∀ x, f x ∈ F x := by
  classical
  let r (n : ℕ) := (1 / 2 : ℝ) ^ n
  have hr (n) : 0 < r n := by dsimp [r]; positivity
  let near (n : ℕ) (x : P) (y : M) := (F x ∩ ball y (r n)).Nonempty
  let T (n : ℕ) := {g : C(P, M) // ∀ x, near n x (g x)}
  obtain ⟨g, hg⟩ := choose_continuous (near 0) (fun y => hL _ isOpen_ball) (fun x => by
    obtain ⟨y, hy⟩ := hF x
    exact ⟨y, y, hy, mem_ball_self (hr _)⟩)
  have step (n : ℕ) (g : T n) : ∃ h : T (n + 1), dist g.val h.val ≤ r n := by
    obtain ⟨h, hh⟩ := choose_continuous (fun x y => near (n + 1) x y ∧ dist (g.val x) y < r n)
      (fun y => (hL _ isOpen_ball).inter
        (isOpen_lt (g.val.continuous.dist continuous_const) continuous_const)) (fun x => by
          obtain ⟨y, hy, hd⟩ := g.property x
          exact ⟨y, ⟨y, hy, mem_ball_self (hr _)⟩, dist_comm y _ ▸ hd⟩)
    exact ⟨⟨h, fun x => (hh x).1⟩, (ContinuousMap.dist_le (hr n).le).2 fun x => (hh x).2.le⟩
  choose next hn using step
  let seq : (n : ℕ) → T n := Nat.rec ⟨g, hg⟩ next
  have hseq (n) : dist (seq n).val (seq (n + 1)).val ≤ 1 * (1 / 2 : ℝ) ^ n := by
    simpa only [one_mul] using hn n (seq n)
  obtain ⟨f, hf⟩ := cauchySeq_tendsto_of_complete
    (cauchySeq_of_le_geometric _ _ (by norm_num) hseq)
  refine ⟨f, fun x => (hc x).closure_eq ▸ Metric.mem_closure_iff.2 ?_⟩
  intro ε hε
  have hlim : Tendsto r atTop (𝓝 0) := tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num)
    (by norm_num)
  obtain ⟨n, hnear, hR⟩ := ((Metric.tendsto_nhds.1 hf _ (half_pos hε)).and
    (hlim.eventually_lt_const (half_pos hε))).exists
  obtain ⟨y, hy, hd⟩ := (seq n).property x
  refine ⟨y, hy, ?_⟩
  have hle := ContinuousMap.dist_apply_le_dist (f := (seq n).val) (g := f) x
  have h1 := dist_triangle y ((seq n).val x) (f x)
  change dist y ((seq n).val x) < r n at hd
  rw [dist_comm (f x) y]
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp3236
