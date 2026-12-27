/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphDisplacements
public import TopologyByExample.Spaces.JonesGraphSkew
import Mathlib.Tactic.Linarith

/-!
# From a small displacement to a skew homeomorphism

The bound on the derivative keeps the first coordinate strictly
increasing, and bounded displacement ensures surjectivity. The
vertical multiplier stays positive by the same norm bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

noncomputable section

namespace Draft

variable (d : Draft)

theorem small (g : BC) (h : ‖g‖ ≤ ‖d.val‖) (x : ℝ) : |g x| < 1 := by
  rw [← Real.norm_eq_abs]
  exact (g.norm_coe_le_norm x).trans_lt
    (h.trans_lt (d.bound.trans (half_lt_self one_pos)))

theorem plus_pos (g : BC) (h : ‖g‖ ≤ ‖d.val‖) (x : ℝ) : 0 < 1 + g x := by
  have := (abs_lt.mp (d.small g h x)).1
  linarith

/-- The first-coordinate formula before bundling the homeomorphism. -/
def hor (x : ℝ) : ℝ := x + d.val.val.1.1 x

theorem derivative (x : ℝ) : HasDerivAt d.hor (1 + d.val.val.1.2 x) x :=
  (hasDerivAt_id x).add (d.val.property x)

theorem pos (x : ℝ) : 0 < 1 + d.val.val.1.2 x :=
  d.plus_pos _ ((norm_snd_le _).trans (norm_fst_le _)) x

theorem strict : StrictMono d.hor := by
  apply strictMono_of_deriv_pos
  intro x
  rw [(d.derivative x).deriv]
  exact d.pos x

theorem onto : Surjective d.hor := by
  intro y
  have hc : Continuous d.hor := continuous_id.add (map_continuous _)
  have h (x) := abs_lt.mp (d.small d.val.val.1.1
    ((norm_fst_le _).trans (norm_fst_le _)) x)
  have hl : d.hor (y - 1) ≤ y := by unfold hor; linarith [(h (y - 1)).2]
  have hr : y ≤ d.hor (y + 1) := by unfold hor; linarith [(h (y + 1)).1]
  obtain ⟨x, -, he⟩ := intermediate_value_Icc
    (show y - 1 ≤ y + 1 by linarith) hc.continuousOn (show y ∈ Icc _ _ from ⟨hl, hr⟩)
  exact ⟨x, he⟩

/-- The horizontal diffeomorphism determined by a draft. -/
def axis : AxisMap where
  toHomeomorph := (StrictMono.orderIsoOfSurjective d.hor d.strict d.onto).toHomeomorph
  slope x := 1 + d.val.val.1.2 x
  positive := d.pos
  continuous_slope := continuous_const.add (map_continuous _)
  differential := d.derivative

/-- Both components of the skew homeomorphism determined by a draft. -/
def skew : Skew where
  base := d.axis
  over x := ⟨1 + d.val.val.2.1 x, d.val.val.2.2 x,
    d.plus_pos _ ((norm_fst_le _).trans (norm_snd_le _)) x⟩
  scale_continuous := continuous_const.add (map_continuous _)
  bias_continuous := map_continuous _

theorem axis_apply (x : ℝ) : d.axis x = x + d.val.val.1.1 x := rfl

theorem slope (x : ℝ) : d.axis.slope x = 1 + d.val.val.1.2 x := rfl

theorem over_scale (x : ℝ) : (d.skew.over x).scale = 1 + d.val.val.2.1 x := rfl

theorem over_bias (x : ℝ) : (d.skew.over x).bias = d.val.val.2.2 x := rfl

end Draft

end

end TopologyByExample.JonesGraph
