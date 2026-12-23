/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Rows
import TopologyByExample.Forcing.MeasuredQSet.Narrow
import TopologyByExample.Forcing.PointKept.OneStep

/-!
# The splitting posets with measured creatures keep points

The splitting posets with measured creatures have the one-step property for all points and all
sequences of lengths.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel MeasuredModel MeasuredQSet CreatureQSet Filter

variable {M : CTM.{u}} {U : ZFSet.{u} → Set ℕ} {D : Params M.carrier}

/-- There are few fixed points in the systems of measured creatures. -/
theorem narrow_fix (hD : IsMeasured M U D) : Narrow D.sys.fix := by
  have key {N N' : ℕ → ℕ} {r r' : ℕ → ℕ → ℕ → Prop} {s : System Num.P N Num.C r}
      {s' : System Num.P N' Num.C r'} (hN : N = N') (hr : r = r') (h : s ≍ s') :
      s.fix = s'.fix := by
    subst hN hr
    rw [eq_of_heq h]
  obtain ⟨r, h, hr, hs⟩ := hD.system
  rw [key hD.labels hr hs]
  refine narrow_nodes.mono (.of_forall fun j ↦ ?_)
  change patt j ≤ nodes j
  rw [nodes, mul_assoc, mul_left_comm]
  exact Nat.le_mul_of_pos_right _
    (Nat.mul_pos (Finset.prod_pos fun i _ ↦ labels_pos i) (Nat.succ_pos _))

/-- **The splitting posets with measured creatures have the one-step property for all points and
all sequences of lengths.** -/
theorem keepsPoints (hD : IsMeasured M U D) : KeepsPoints M D := by
  obtain ⟨z₀, hz₀, h⟩ := exists_oneStepR hD.labels hD.thins (narrow_fix hD)
  refine ⟨z₀, hz₀, fun N hMN ha κ hκ hκr hκ1 d g hd hg hpow k y _ hy ↦ ?_⟩
  exact h N hMN ha κ (hMN hκ) hκr hκ1 _ hpow k y hy

end TopologyByExample.Forcing.PointKept
