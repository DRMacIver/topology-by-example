/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Placement
public import TopologyByExample.Theorems.FixedPointCancellation.Cylinder
public import TopologyByExample.Theorems.FixedPointIsotopy
import TopologyByExample.Theorems.FixedPointPivotChart
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Obtaining a chart ready for the angular sweep

A common chart puts all fixed points on the height axis inside a
cube. Place the pole and concentrate the possible contacts at the
bottom before passing to the cylinder coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ}

open Cancellation

variable {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]

private theorem axis_model (hm : 3 ≤ m)
    (hc : ∀ x : X, ∃ e : V (m + 1) → X, IsOpenEmbedding e ∧ e 0 = x) :
    ∃ J : Isotopy X, ∃ e H, Model (closedBall (0 : E m) 1) (J.map 1) e H ∧
      ∀ x ∈ closedBall 0 1, H x = x → x.1 = 0 := by
  obtain ⟨o⟩ := ‹ConnectedSpace X›.toNonempty
  obtain ⟨J, e, he, -, -, hfix, hax, G, ⟨K, hk, hk'⟩, hag⟩ :=
    isotopy_chart_extension (m := m + 1) (by omega) hc o 0
  have a : Model (closedBall 0 1) (J.map 1) e G := by
    refine ⟨he, ⟨K, subset_univ _, hk, hk'⟩, ?_, hag⟩
    rw [interior_closedBall _ one_ne_zero]
    exact hfix
  let d := heightEquiv m
  refine ⟨J, _, _, a.change d.toHomeomorph ?_ ?_, fun x hx hx' ↦ ?_⟩
  · intro x hx
    exact mem_closedBall_zero_iff.mpr ((d.symm.norm_map x).trans_le
      (mem_closedBall_zero_iff.mp hx))
  · intro x hx _
    rw [interior_closedBall _ one_ne_zero, mem_ball_zero_iff] at hx ⊢
    exact (d.norm_map x).trans_lt hx
  obtain ⟨v, rfl⟩ := d.surjective x
  have hv : v ∈ closedBall 0 1 := mem_closedBall_zero_iff.mpr
    ((d.norm_map v).symm.trans_le (mem_closedBall_zero_iff.mp hx))
  change d (G (d.symm (d v))) = d v at hx'
  rw [d.symm_apply_apply] at hx'
  have hz : J.map 1 (e v) = e v := by rw [← hag v hv, d.injective hx']
  exact funext fun i ↦ hax v hz i.succ i.succ_ne_zero

/-- The initial cylinder chart with a strict gap on the base and all
double points of the working cylinder concentrated near that base. -/
theorem initial (hm : 3 ≤ m)
    (hc : ∀ x : X, ∃ e : V (m + 1) → X, IsOpenEmbedding e ∧ e 0 = x) :
    ∃ J : Isotopy X, ∃ e H, Model (cylinder m) (J.map 1) e H ∧
      (∀ x ∈ cylinder m, H x ∈ cylinder m →
        ‖x.1‖ < 1 / 100 ∧ x.2 < 1 / 100 ∧
          ‖(H x).1‖ < 1 / 100 ∧ (H x).2 < 1 / 100) ∧
      ∃ δ > 0, ∀ x y : V m, ‖x‖ ≤ 1 → H (x, 0) = (y, 0) → δ < dist x y := by
  have : NeZero m := ⟨by omega⟩
  obtain ⟨J, e, H, a, haxis⟩ := axis_model hm hc
  obtain ⟨e', H', b, hu, hv⟩ := place_pole a haxis
  obtain ⟨e'', H'', c, hsec⟩ := cylinder_model b hu hv
  exact ⟨J, e'', H'', c, hsec, base_gap c⟩

assert_standard_axioms initial

end TopologyByExample.FixedPointIndex.Sweep
