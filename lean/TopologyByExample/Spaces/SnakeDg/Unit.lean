/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SnakeDg.Chainable
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Chain covers of the interval

Use the strict inequalities `|n x - i| < 1`, with `n` chosen from
a Lebesgue number. Consecutive links overlap at the midpoint of
the corresponding subdivision interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.SnakeDg

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval

namespace Unit

variable {n : ℕ} (hn : 0 < (n : ℝ))

/-- The link centred at a subdivision point. -/
def link (i : Fin (n + 1)) : Set I := {x | |(n : ℝ) * x - i.val| < 1}

theorem open_link (i : Fin (n + 1)) : IsOpen (link i) :=
  isOpen_lt (by fun_prop) continuous_const

theorem cover (n : ℕ) : ⋃ i : Fin (n + 1), link i = univ := by
  refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
  have hn : (n : ℝ) * x ≤ n := mul_le_of_le_one_right (by positivity) x.property.2
  refine ⟨⟨⌊(n : ℝ) * x⌋₊, Nat.lt_succ_of_le (Nat.floor_le_of_le hn)⟩, ?_⟩
  change |(n : ℝ) * x - ↑⌊(n : ℝ) * x⌋₊| < 1
  rw [abs_of_nonneg (sub_nonneg.mpr (Nat.floor_le (mul_nonneg (by positivity) x.property.1)))]
  exact sub_lt_iff_lt_add'.mpr (Nat.lt_floor_add_one _)

include hn

theorem mesh (i : Fin (n + 1)) : ∃ a : I, link i ⊆ Metric.ball a (1 / (n : ℝ)) := by
  have hi : (i.val : ℝ) ≤ n := by exact_mod_cast Nat.le_of_lt_succ i.isLt
  let a : I := ⟨i.val / (n : ℝ), div_nonneg (by positivity) hn.le,
    (div_le_one hn).mpr hi⟩
  refine ⟨a, fun x hx ↦ ?_⟩
  change |(n : ℝ) * x - i.val| < 1 at hx
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
  change |(x : ℝ) - i.val / (n : ℝ)| < _
  rw [sub_div' hn.ne', mul_comm (x : ℝ) (n : ℝ), abs_div, abs_of_pos hn]
  exact (div_lt_div_iff_of_pos_right hn).mpr hx

theorem adjacent (i j : Fin (n + 1)) :
    (link i ∩ link j).Nonempty ↔ i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1 := by
  constructor
  · rintro ⟨x, hi, hj⟩
    change |(n : ℝ) * x - i.val| < 1 at hi
    change |(n : ℝ) * x - j.val| < 1 at hj
    rw [abs_lt] at hi hj
    have h₁ : (i.val : ℝ) < j.val + 2 := by linarith
    have h₂ : (j.val : ℝ) < i.val + 2 := by linarith
    exact ⟨Nat.le_of_lt_succ (by exact_mod_cast h₁), Nat.le_of_lt_succ (by exact_mod_cast h₂)⟩
  · rintro ⟨h₁, h₂⟩
    have hi : (i.val : ℝ) ≤ n := by exact_mod_cast Nat.le_of_lt_succ i.isLt
    have hj : (j.val : ℝ) ≤ n := by exact_mod_cast Nat.le_of_lt_succ j.isLt
    have ha : (i.val : ℝ) ≤ j.val + 1 := by exact_mod_cast h₁
    have hb : (j.val : ℝ) ≤ i.val + 1 := by exact_mod_cast h₂
    let x : I := ⟨((i.val : ℝ) + j.val) / 2 / n, by
      exact ⟨by positivity, (div_le_one hn).mpr (by linarith)⟩⟩
    have he : (n : ℝ) * x = ((i.val : ℝ) + j.val) / 2 := mul_div_cancel₀ _ hn.ne'
    refine ⟨x, ?_, ?_⟩
    · change |(n : ℝ) * x - i.val| < 1
      rw [he, abs_lt]
      constructor <;> linarith
    · change |(n : ℝ) * x - j.val| < 1
      rw [he, abs_lt]
      constructor <;> linarith

end Unit

theorem chainable_unit : Chainable I := by
  intro k W hw hc
  obtain ⟨δ, hd, he⟩ := lebesgue_number_lemma_of_metric isCompact_univ hw hc.ge
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / δ)
  have hp : 0 < (n : ℝ) := (one_div_pos.mpr hd).trans hn
  have hs : 1 / (n : ℝ) ≤ δ := ((div_lt_iff₀ hp).mpr
    (by rw [mul_comm]; exact (div_lt_iff₀ hd).mp hn)).le
  refine ⟨n + 1, Unit.link, Nat.succ_pos _, fun i ↦ ?_, Unit.cover n, Unit.adjacent hp⟩
  obtain ⟨a, ha⟩ := Unit.mesh hp i
  obtain ⟨j, hj⟩ := he a trivial
  have h := ((Unit.adjacent hp i i).mpr (by simp)).mono inter_subset_left
  exact ⟨Unit.open_link i, h, j, ha.trans ((Metric.ball_subset_ball hs).trans hj)⟩

end TopologyByExample.SnakeDg
