/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Group.Circle
public import Mathlib.MeasureTheory.Function.SpecialFunctions.Basic
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Order.LiminfLimsup
import Mathlib.MeasureTheory.Constructions.BorelSpace.Order
import Mathlib.MeasureTheory.Constructions.BorelSpace.Metric
import Mathlib.Tactic

/-!
# Measurable choice of a convergent subsequence on the circle

For a pointwise measurable sequence of circle-valued functions, its sequence
of angles has a measurable upper limit. Choosing the first sufficiently late
angle close to this limit gives measurable indices for convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.AvoidLimits

open Set Filter Topology
open Cardinal hiding univ

variable {X : Type} [MeasurableSpace X]

theorem index_measurable {Y : Type} [MeasurableSpace Y] {v : ℕ → X → Y}
    (hv : ∀ i, Measurable (v i)) {n : X → ℕ} (hn : Measurable n) :
    Measurable fun x ↦ v (n x) x :=
  have h : Measurable fun p : X × ℕ ↦ v p.2 p.1 :=
    measurable_from_prod_countable_left fun k ↦ hv k
  h.comp (Measurable.prodMk measurable_id hn)

theorem subsequence (v : ℕ → X → Circle) (hv : ∀ n, Measurable (v n)) :
    ∃ (s : ℕ → X → ℕ) (u : X → Circle),
      (∀ n, Measurable (s n)) ∧ (∀ n x, n ≤ s n x) ∧ Measurable u ∧
      ∀ x, Tendsto (fun n ↦ v (s n x) x) atTop (𝓝 (u x)) := by
  classical
  let a (n : ℕ) (x : X) := Complex.arg (v n x)
  let L (x : X) := limsup (fun n ↦ a n x) atTop
  have ha (n) : Measurable (a n) :=
    Complex.measurable_arg.comp (measurable_subtypeVal.comp (hv n))
  have hL : Measurable L := Measurable.limsup ha
  have hc (x) : MapClusterPt (L x) atTop (fun n ↦ a n x) := by
    have h : IsBoundedUnder (· ≥ ·) atTop (fun n ↦ a n x) :=
      ⟨-Real.pi, eventually_map.mpr <| Eventually.of_forall fun n ↦ (Complex.neg_pi_lt_arg _).le⟩
    exact MapClusterPt.limsup h.isCobounded_le
      ⟨Real.pi, eventually_map.mpr <| Eventually.of_forall fun n ↦ Complex.arg_le_pi _⟩
  let e (k : ℕ) : ℝ := 1 / ((k : ℝ) + 1)
  let P (k : ℕ) (x : X) (n : ℕ) := k ≤ n ∧ dist (a n x) (L x) < e k
  have hp (k) (x) : ∃ n, P k x n := by
    have he : 0 < e k := by unfold e; positivity
    have h := mapClusterPt_iff_frequently.mp (hc x) _ (Metric.ball_mem_nhds _ he)
    exact ((h.and_eventually (eventually_ge_atTop k)).mono fun _ hh ↦
      ⟨hh.2, Metric.mem_ball.mp hh.1⟩).exists
  let s (k : ℕ) (x : X) := Nat.find (hp k x)
  refine ⟨s, fun x ↦ Circle.exp (L x), fun k ↦ ?_, fun k x ↦ (Nat.find_spec (hp k x)).1,
    Circle.exp.continuous.measurable.comp hL, fun x ↦ ?_⟩
  · apply measurable_find (hp k)
    intro n
    exact (MeasurableSet.const _).inter
      (measurableSet_lt ((ha n).dist hL) measurable_const)
  have h : Tendsto (fun n ↦ a (s n x) x) atTop (𝓝 (L x)) := by
    refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    have he : Tendsto e atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
    exact (he.eventually (gt_mem_nhds hε)).mono fun n hn ↦
      ((Nat.find_spec (hp n x)).2).trans hn
  simpa only [Function.comp_def, a, Circle.exp_arg] using
    (Circle.exp.continuous.tendsto (L x)).comp h

end TopologyByExample.OpenProblems.Resolved.AvoidLimits
