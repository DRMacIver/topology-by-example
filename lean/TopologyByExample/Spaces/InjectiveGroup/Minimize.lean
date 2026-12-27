/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Cauchy
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.IsLUB
import Mathlib.Tactic.Linarith

/-!
# Minimization by a midpoint estimate

A quadratic gain at the midpoint forces every minimizing sequence to be
Cauchy. The argument needs only completeness of the metric.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

open scoped Uniformity SetRel NNReal

noncomputable section

variable {Y : Type*} [MetricSpace Y]

/-- A bounded loss with midpoint improvement measured in the ambient metric. -/
structure Loss (Y : Type*) [MetricSpace Y] where
  /-- Loss of one observation. -/
  eval : Y → Y → ℝ
  /-- Zero loss at the observation. -/
  self : ∀ y, eval y y = 0
  /-- The square of the distance is a lower bound. -/
  lower : ∀ y z, dist y z ^ 2 ≤ eval y z
  /-- The distance is an upper bound. -/
  upper : ∀ y z, eval y z ≤ dist y z
  /-- Lipschitz dependence on the trial point. -/
  lip : ∀ x y z, eval x z ≤ eval y z + 2 * dist x y
  /-- A midpoint operation. -/
  mid : Y → Y → Y
  /-- Improvement at the midpoint. -/
  deficit : ∀ x y z, eval (mid x y) z ≤ (eval x z + eval y z) / 2 - dist x y ^ 2 / 4

theorem Loss.dist_le_one (L : Loss Y) (x y : Y) : dist x y ≤ 1 := by
  nlinarith [L.lower x y, L.upper x y]

/-- Attainment of the infimum via the midpoint estimate. -/
theorem exists_minimum [CompleteSpace Y] [Nonempty Y] {g : Y → ℝ} (hc : Continuous g)
    (hb : BddBelow (range g)) (mid : Y → Y → Y)
    (hm : ∀ x y, g (mid x y) ≤ (g x + g y) / 2 - dist x y ^ 2 / 4) :
    ∃ y, ∀ z, g y ≤ g z := by
  obtain ⟨s, -, hs, hg⟩ := exists_seq_tendsto_sInf (range_nonempty g) hb
  choose x hx using hg
  have hl (y : Y) : sInf (range g) ≤ g y := csInf_le hb (mem_range_self y)
  have hC : CauchySeq x := by
    refine Metric.cauchySeq_iff.mpr fun ε hε ↦ ?_
    have he : 0 < ε ^ 2 / 4 := div_pos (sq_pos_of_pos hε) (by norm_num)
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hs.eventually
      (gt_mem_nhds (lt_add_of_pos_right (sInf (range g)) he)))
    refine ⟨N, fun i hi j hj ↦ ?_⟩
    have hi' : s i < sInf (range g) + ε ^ 2 / 4 := hN i hi
    have hj' : s j < sInf (range g) + ε ^ 2 / 4 := hN j hj
    nlinarith [hl (mid (x i) (x j)), hm (x i) (x j), hx i, hx j]
  obtain ⟨y, hy⟩ := cauchySeq_tendsto_of_complete hC
  have he : g y = sInf (range g) :=
    tendsto_nhds_unique (hc.continuousAt.tendsto.comp hy)
      (hs.congr' (Eventually.of_forall fun n ↦ (hx n).symm))
  exact ⟨y, fun z ↦ he.trans_le (hl z)⟩

end
end TopologyByExample.InjectiveGroup
