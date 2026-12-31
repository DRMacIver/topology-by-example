/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.South
public import TopologyByExample.Theorems.FixedPointSweep.Cylinder
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Rescaling the working cube to the sweep cylinder

Send the bottom face to height zero. The fixed set stays interior, so
the displacement is uniformly positive on that entire face.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ}

open Cancellation

variable {X : Type} [MetricSpace X] {h : X ≃ₜ X} {e : E m → X} {H : E m ≃ₜ E m}

/-- Rescale only the height factor. -/
def resize (m : ℕ) : E m ≃ₜ E m where
  toFun x := (x.1, (x.2 + 1) / 2)
  invFun x := (x.1, 2 * x.2 - 1)
  left_inv x := Prod.ext rfl (by dsimp; ring)
  right_inv x := Prod.ext rfl (by dsimp; ring)
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

theorem mem_resize (x : E m) : resize m x ∈ cylinder m ↔ ‖x‖ ≤ 1 := by
  change ‖x.1‖ ≤ 1 ∧ 0 ≤ (x.2 + 1) / 2 ∧ (x.2 + 1) / 2 ≤ 1 ↔ _
  rw [Prod.norm_def, max_le_iff, Real.norm_eq_abs, abs_le]
  exact and_congr_right fun _ ↦ and_congr (by constructor <;> intro <;> linarith)
    (by constructor <;> intro <;> linarith)

/-- The bottom face is outside the interior. -/
theorem base_exterior (x : V m) : (x, (0 : ℝ)) ∉ interior (cylinder m) := by
  intro hx
  have ht : Tendsto (fun t : ℝ ↦ (x, t)) (𝓝[<] 0) (𝓝 (x, 0)) :=
    (continuous_const.prodMk continuous_id).continuousWithinAt.tendsto
  obtain ⟨t, ht, he⟩ := (eventually_mem_nhdsWithin.and
    (ht.eventually (mem_interior_iff_mem_nhds.mp hx))).exists
  exact (show t < 0 from ht).not_ge he.2.1

/-- Positive displacement gap for contacts on the bottom face. -/
theorem base_gap (a : Model (cylinder m) h e H) :
    ∃ δ > 0, ∀ x y : V m, ‖x‖ ≤ 1 → H (x, 0) = (y, 0) → δ < dist x y := by
  let d (x : V m) := dist (x, 0) (H (x, 0))
  have hd : Continuous d := by unfold d; fun_prop
  obtain ⟨x, hx, hmin⟩ := (isCompact_closedBall (0 : V m) 1).exists_isMinOn
    ⟨0, mem_closedBall_self zero_le_one⟩ hd.continuousOn
  have hp : 0 < d x := by
    refine dist_pos.mpr fun h ↦ base_exterior x (a.interior_of_fixed ?_ h.symm)
    exact ⟨mem_closedBall_zero_iff.mp hx, le_rfl, zero_le_one⟩
  refine ⟨_, half_pos hp, fun u v hu he ↦ ?_⟩
  have h' := (half_lt_self hp).trans_le (hmin (mem_closedBall_zero_iff.mpr hu))
  simpa [d, he, Prod.dist_eq] using h'

/-- Set the range of heights equal to the unit interval. -/
theorem cylinder_model (a : Model (closedBall 0 1) h e H)
    (hu : 1 < ‖H (0, 1)‖) (hv : 1 < ‖H.symm (0, 1)‖) :
    ∃ e' H', Model (cylinder m) h e' H' ∧
      ∀ x ∈ cylinder m, H' x ∈ cylinder m →
        ‖x.1‖ < 1 / 100 ∧ x.2 < 1 / 100 ∧
          ‖(H' x).1‖ < 1 / 100 ∧ (H' x).2 < 1 / 100 := by
  obtain ⟨e', H', b, ht⟩ := south_model a hu hv
  refine ⟨_, _, b.change (resize m) ?_ ?_, fun x hx hy ↦ ?_⟩
  · intro x hx
    rwa [mem_closedBall_zero_iff, ← mem_resize, Homeomorph.apply_symm_apply]
  · intro x hx _
    rw [interior_closedBall _ one_ne_zero, mem_ball_zero_iff, Prod.norm_def,
      max_lt_iff, Real.norm_eq_abs, abs_lt] at hx
    exact cylinder_mem hx.1 (show 0 < (x.2 + 1) / 2 by linarith [hx.2.1])
      (show (x.2 + 1) / 2 < 1 by linarith [hx.2.2])
  obtain ⟨z, rfl⟩ := (resize m).surjective x
  rw [Homeomorph.trans_apply, Homeomorph.trans_apply, Homeomorph.symm_apply_apply,
    mem_resize] at hy
  obtain ⟨hs, hs', hs'', hs'''⟩ := ht z ((mem_resize z).mp hx) hy
  rw [Homeomorph.trans_apply, Homeomorph.trans_apply, Homeomorph.symm_apply_apply]
  exact ⟨hs, show (z.2 + 1) / 2 < 1 / 100 by linarith, hs'',
    show ((H' z).2 + 1) / 2 < 1 / 100 by linarith⟩

end TopologyByExample.FixedPointIndex.Sweep
