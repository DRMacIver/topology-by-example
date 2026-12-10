/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2900.BaseCircle
public import TopologyByExample.OpenProblems.Solutions.TbeOp2900.Motion
import Mathlib.Tactic

/-!
# Linear shrinking on the base circle

A configuration either contains a pair on a diametral latitude or can be shrunk by
vertical motion at distinct heights.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

/-- Finite subsets of the suspension of the two-point space can lower their diameter by
`h` while moving each point by at most `257 * h`. -/
theorem circle_shrinks : Shrinks (susp circleWeight base) 257 := by
  intro a _ _ p D hD hd
  choose t y hy he using fun i => (p i).property
  let x (i : a) : base := ⟨y i, hy i⟩
  have heq (i : a) : (p i).val = liftPoint circleWeight (t i) (x i).val := he i
  have hb (i j : a) :
      dist (liftPoint circleWeight (t i) (x i).val) (liftPoint circleWeight (t j) (x j).val) ≤ D :=
    (heq i) ▸ (heq j) ▸ hd i j
  by_cases hs : ∀ i j, t i = t j →
      dist (liftPoint circleWeight (t i) (x i).val) (liftPoint circleWeight (t j) (x j).val) < D
  · have h := shrink_separated bounded_base (l := circleWeight) (by norm_num [circleWeight])
      (by norm_num [circleWeight]) t x D hD hb hs
    have hbound : motionBound Unit 1 ≤ 257 := by norm_num [motionBound]
    filter_upwards [h, self_mem_nhdsWithin] with u hu hu'
    obtain ⟨q, hq, hsmall⟩ := hu
    refine ⟨q, fun i => ?_, hsmall⟩
    change dist (q i).val (p i).val ≤ _
    rw [heq i]
    exact (hq i).trans (mul_le_mul_of_nonneg_right hbound (le_of_lt hu'))
  · push Not at hs
    obtain ⟨i, j, hh, hmax⟩ := hs
    filter_upwards [shrink_circle_latitude t x D hD hb hh hmax] with u hu
    obtain ⟨q, hq, hsmall⟩ := hu
    refine ⟨q, fun k => ?_, hsmall⟩
    change dist (q k).val (p k).val ≤ _
    simpa only [heq] using hq k

end TopologyByExample.OpenProblems.Solutions.TbeOp2900
