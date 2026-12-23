/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanCap
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
# Recovering the next reading from a state

With z fixed, the function y ↦ y + cap a d y z increases strictly and differs
from the identity by at most |z|. Thus each t determines y uniquely. A fixed
upper or lower bound on the solution persists locally whenever it is strict.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.Carry

variable {a d : ℝ}

private theorem strict_step (ha : 0 ≤ a) (hd : 0 < d) (z : ℝ) :
    StrictMono (fun y ↦ y + cap a d y z) :=
  fun _ _ h ↦ add_lt_add_of_lt_of_le h (cap_mono ha hd z h.le)

private theorem onto_step (ha : 0 ≤ a) (hd : 0 < d) (z : ℝ) :
    Function.Surjective (fun y ↦ y + cap a d y z) := by
  intro t
  have hc : Continuous (fun y ↦ y + cap a d y z) :=
    continuous_id.add (continuous_cap continuous_const continuous_const continuous_id
      continuous_const (fun _ ↦ ha) (fun _ ↦ hd))
  have hb (y : ℝ) : |cap a d y z| ≤ |z| := by
    simpa only [cap_zero ha hd, sub_zero] using cap_dist ha hd y z 0
  have hm : t ∈ Icc (t - |z| + cap a d (t - |z|) z)
      (t + |z| + cap a d (t + |z|) z) := by
    constructor
    · linarith [(abs_le.mp (hb (t - |z|))).2]
    · linarith [(abs_le.mp (hb (t + |z|))).1]
  obtain ⟨y, -, hy⟩ := intermediate_value_Icc
    (show t - |z| ≤ t + |z| by linarith [abs_nonneg z]) hc.continuousOn hm
  exact ⟨y, hy⟩

/-- The unique solution of the reading equation for a nonnegative offset and positive scale. -/
def root (a d z : ℝ) : ℝ → ℝ :=
  Function.invFun (fun y ↦ y + cap a d y z)

theorem root_eq (ha : 0 ≤ a) (hd : 0 < d) (z t : ℝ) :
    t = root a d z t + cap a d (root a d z t) z :=
  (Function.rightInverse_invFun (onto_step ha hd z) t).symm

theorem root_unique (ha : 0 ≤ a) (hd : 0 < d) {z t y : ℝ}
    (h : t = y + cap a d y z) : root a d z t = y :=
  (strict_step ha hd z).injective ((root_eq ha hd z t).symm.trans h)

theorem continuous_root {X : Type*} [TopologicalSpace X] {a d z t : X → ℝ}
    (ca : Continuous a) (cd : Continuous d) (cz : Continuous z) (ct : Continuous t)
    (ha : ∀ x, 0 ≤ a x) (hd : ∀ x, 0 < d x) :
    Continuous (fun x ↦ root (a x) (d x) (z x) (t x)) := by
  have hc (y : ℝ) : Continuous (fun x ↦ y + cap (a x) (d x) y (z x)) :=
    continuous_const.add (continuous_cap ca cd continuous_const cz ha hd)
  have lo (x : X) (y : ℝ) :
      y < root (a x) (d x) (z x) (t x) ↔ y + cap (a x) (d x) y (z x) < t x := by
    refine (strict_step (ha x) (hd x) (z x)).lt_iff_lt.symm.trans ?_
    exact iff_of_eq (congrArg (fun u ↦ y + cap (a x) (d x) y (z x) < u)
      (root_eq (ha x) (hd x) (z x) (t x)).symm)
  have hi (x : X) (y : ℝ) :
      root (a x) (d x) (z x) (t x) < y ↔ t x < y + cap (a x) (d x) y (z x) := by
    refine (strict_step (ha x) (hd x) (z x)).lt_iff_lt.symm.trans ?_
    exact iff_of_eq (congrArg (fun u ↦ u < y + cap (a x) (d x) y (z x))
      (root_eq (ha x) (hd x) (z x) (t x)).symm)
  refine continuous_iff_continuousAt.mpr fun x ↦ tendsto_order.mpr ⟨?_, ?_⟩
  · intro y hy
    filter_upwards [(hc y).continuousAt.eventually_lt ct.continuousAt ((lo x y).mp hy)]
      with w hw
    exact (lo w y).mpr hw
  · intro y hy
    filter_upwards [ct.continuousAt.eventually_lt (hc y).continuousAt ((hi x y).mp hy)]
      with w hw
    exact (hi w y).mpr hw

end TopologyByExample.OpenProblems.Solutions.Carry
