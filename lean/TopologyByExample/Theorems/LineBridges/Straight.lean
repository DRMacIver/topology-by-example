/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Pattern
public import TopologyByExample.Theorems.HalfLineBridges.Alternate

/-!
# Increasing paths with prescribed endpoints

An increasing interval may terminate at a bridge whose first
mark is its upper endpoint. It may start from a bridge whose
second mark is its lower endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Pattern

variable {I : Type} (P : Pattern I)

/-- The real coordinate from which an increasing path approaches a point. -/
def enter : P.Space → ℝ := Sum.elim id P.rows.mark

/-- The real coordinate from which an increasing path leaves a point. -/
def leave : P.Space → ℝ := Sum.elim id (P.rows.mark ∘ step)

private theorem subtract_at (a : ℝ) (s : Set ℝ) :
    Tendsto (fun t ↦ t - a) (𝓝[s] a) (𝓝 0) := by
  have hf : Continuous (fun t : ℝ ↦ t - a) := continuous_id.sub continuous_const
  rw [← sub_self a]
  exact hf.continuousWithinAt

theorem below (z : P.Space) : Tendsto P.rows.base (𝓝[<] (P.enter z)) (𝓝 z) := by
  rcases z with x | b
  · exact P.rows.open_base.continuous.continuousWithinAt
  let a := P.rows.mark b
  have h := subtract_at a (Iio a)
  have hk := ((P.rows.cross_continuous b).tendsto 0).comp h
  rw [P.rows.cross_zero] at hk
  refine hk.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with t ht
  change P.rows.cross b (t - a) = P.rows.base t
  rw [P.rows.left b (sub_neg.mpr ht), P.chart]
  change P.rows.base (_ + (t - P.rows.mark b)) = _
  rw [P.mark, add_sub_cancel]

theorem above (z : P.Space) : Tendsto P.rows.base (𝓝[>] (P.leave z)) (𝓝 z) := by
  rcases z with x | b
  · exact P.rows.open_base.continuous.continuousWithinAt
  let a := P.rows.mark (step b)
  have h := subtract_at a (Ioi a)
  have hk := ((P.rows.cross_continuous b).tendsto 0).comp h
  rw [P.rows.cross_zero] at hk
  refine hk.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with t ht
  change P.rows.cross b (t - a) = P.rows.base t
  rw [P.rows.right b (sub_pos.mpr ht), P.chart]
  change P.rows.base (_ + (t - P.rows.mark (step b))) = _
  rw [P.mark, add_sub_cancel]

open HalfLineBridges.Paths

/-- Traverse an increasing interval using either limit allowed by its endpoints. -/
theorem straight {x y : P.Space} (hn : x ≠ y) (h : P.leave x < P.enter y) :
    Passage x y (insert x (insert y (P.rows.base '' Ioo (P.leave x) (P.enter y)))) := by
  refine ends h P.rows.open_base.continuous P.rows.base_injective.injOn
    (P.above x) (P.below y) ?_ ?_ hn
  · exact fun t ht he ↦ ht.1.ne (congrArg P.leave he).symm
  exact fun t ht he ↦ ht.2.ne (congrArg P.enter he)

end Pattern

end TopologyByExample.LineBridges
