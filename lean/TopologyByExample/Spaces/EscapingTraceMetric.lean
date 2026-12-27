/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceComplete
public import Mathlib.Topology.MetricSpace.Cauchy
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Algebra.Order.Archimedean.Basic

/-!
# Ball covers in complete metric spaces

In a decreasing sequence of closed sets refining the ball covers,
a choice of one point from each set is a Cauchy sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Filter Topology Metric

variable {X : Type} [MetricSpace X] [CompleteSpace X]

theorem metric_complete : ∃ G : ℕ → Set (Set X), IsCompleteDevelopment G := by
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  let G (n : ℕ) := range (fun x : X ↦ ball x (r n))
  have hr (n) : 0 < r n :=
    one_div_pos.mpr (add_pos_of_nonneg_of_pos (Nat.cast_nonneg _) zero_lt_one)
  have small (ε : ℝ) (hε : 0 < ε) :
      ∃ n, ∀ B ∈ G n, ∀ x ∈ B, ∀ y ∈ B, dist x y < ε := by
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
    refine ⟨n, ?_⟩
    rintro _ ⟨z, rfl⟩ x hx y hy
    exact (dist_triangle_right x y z).trans_lt
      ((add_lt_add ((mem_ball.mp hx).trans hn) ((mem_ball.mp hy).trans hn)).trans_eq
        (add_halves ε))
  refine ⟨G, ?_, ?_, ?_⟩
  · intro n
    refine ⟨?_, eq_univ_of_forall fun x ↦ ⟨_, mem_range_self x, mem_ball_self (hr n)⟩⟩
    rintro _ ⟨x, rfl⟩
    exact isOpen_ball
  · intro x U ho hx
    obtain ⟨ε, hε, hs⟩ := Metric.isOpen_iff.mp ho x hx
    obtain ⟨n, hn⟩ := small ε hε
    refine ⟨n, ?_⟩
    rintro y ⟨B, ⟨hb, hx'⟩, hy⟩
    exact hs (mem_ball.mpr (hn B hb y hy x hx'))
  intro C hm hc hg
  choose f hf using fun n ↦ (hc n).2
  have h : CauchySeq f := by
    refine Metric.cauchySeq_iff.mpr fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := small ε hε
    obtain ⟨B, hb, hs⟩ := hg n
    exact ⟨n, fun i hi j hj ↦ hn B hb _ (hs (hm hi (hf i))) _ (hs (hm hj (hf j)))⟩
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete h
  exact ⟨x, mem_iInter.mpr fun n ↦ (hc n).1.mem_of_tendsto hx
    ((eventually_ge_atTop n).mono fun i hi ↦ hm hi (hf i))⟩

end TopologyByExample.EscapingTraces
