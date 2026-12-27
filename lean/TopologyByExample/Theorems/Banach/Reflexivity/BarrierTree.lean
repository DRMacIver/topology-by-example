/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Order.WellFounded
import Mathlib.Topology.MetricSpace.Sequences

/-!
# Countable approximations to closed sequence conditions

For a decreasing sequence of closed sets with empty intersection in a
countable power of a Polish space, construct a well-founded countable
relation. Its nodes are finite-precision approximations to finite
prefixes. An edge has a common witness approximated at both precisions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Banach.SequenceTest

variable {G : Type*} [MetricSpace G]

/-- A sequence of compatible finite tests with no simultaneous solution. -/
structure Barrier (P : ℕ → Set (ℕ → G)) : Prop where
  /-- The tests become stronger. -/
  antitone : Antitone P
  /-- Passing each test is a closed condition. -/
  closed : ∀ n, IsClosed (P n)
  /-- No sequence passes all the tests. -/
  excludes : ∀ x, ¬∀ n, x ∈ P n

variable [SeparableSpace G] [Nonempty G]

/-- A node codes the length of a prefix and a countable approximation to it. -/
def Near (s : ℕ × ℕ) (x : ℕ → G) : Prop :=
  ∀ i < s.1, dist (x i) (denseSeq (ℕ → G) s.2 i) ≤ (1 / 2 : ℝ) ^ s.1

/-- Every finite prefix has a countable approximation. -/
theorem exists_near (x : ℕ → G) (n : ℕ) : ∃ j, Near (n, j) x := by
  have h : ∀ᶠ y : ℕ → G in 𝓝 x,
      ∀ i : Fin n, dist (x i) (y i) ≤ (1 / 2 : ℝ) ^ n := by
    refine eventually_all.mpr fun i ↦ ?_
    have ht : Tendsto (fun y : ℕ → G ↦ y i) (𝓝 x) (𝓝 (x i)) :=
      (continuous_apply i.val).tendsto _
    filter_upwards [Metric.tendsto_nhds.mp ht ((1 / 2 : ℝ) ^ n) (by positivity)] with y hy
    exact (dist_comm _ _).trans_le hy.le
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ := (denseRange_denseSeq (ℕ → G)).inter_nhds_nonempty h
  exact ⟨j, fun i hi ↦ hj ⟨i, hi⟩⟩

/-- Consecutive approximations share a witness passing the stronger test. -/
def Child (P : ℕ → Set (ℕ → G)) (t s : ℕ × ℕ) : Prop :=
  t.1 = s.1 + 1 ∧ ∃ x ∈ P t.1, Near t x ∧ Near s x

variable {P : ℕ → Set (ℕ → G)}

/-- The witnesses along a chain are coordinatewise Cauchy. -/
theorem cauchySeq_of_near {a : ℕ → ℕ × ℕ} {x : ℕ → ℕ → G}
    (ha : ∀ n, (a (n + 1)).1 = (a n).1 + 1)
    (hx : ∀ n, Near (a (n + 1)) (x n) ∧ Near (a n) (x n)) (i : ℕ) :
    CauchySeq (fun n ↦ x n i) := by
  have hl (n : ℕ) : n ≤ (a n).1 := by
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih => exact (Nat.succ_le_succ ih).trans_eq (ha n).symm
  rw [← cauchySeq_shift i]
  refine cauchySeq_of_le_geometric (1 / 2) 2 (by norm_num) fun n ↦ ?_
  have hi : i < (a (n + i + 1)).1 := (by omega : i < n + i + 1).trans_le (hl _)
  have he := pow_le_pow_of_le_one (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)
    ((by omega : n ≤ n + i + 1).trans (hl _))
  have h₁ := ((hx (n + i)).1 i hi).trans he
  have h₂ := ((hx (n + i + 1)).2 i hi).trans he
  rw [show n + 1 + i = n + i + 1 by omega, two_mul]
  exact (dist_triangle_right _ _ _).trans (add_le_add h₁ h₂)

/-- An infinite chain of approximations would give a simultaneous solution. -/
theorem Barrier.wellFounded [CompleteSpace G] (h : Barrier P) : WellFounded (Child P) := by
  rw [wellFounded_iff_isEmpty_descending_chain]
  refine ⟨?_⟩
  rintro ⟨a, ha⟩
  choose x hx he using fun n ↦ (ha n).2
  choose y hy using fun i ↦ cauchySeq_tendsto_of_complete
    (cauchySeq_of_near (fun n ↦ (ha n).1) he i)
  refine h.excludes y fun k ↦ (h.closed k).mem_of_tendsto
    (tendsto_pi_nhds.mpr hy : Tendsto x atTop (𝓝 y)) ?_
  have hl (n : ℕ) : n ≤ (a n).1 := by
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih => exact (Nat.succ_le_succ ih).trans_eq (ha n).1.symm
  filter_upwards [eventually_ge_atTop k] with n hn
  exact h.antitone (hn.trans ((Nat.le_succ n).trans (hl _))) (hx n)

end TopologyByExample.Banach.SequenceTest
