/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Turn
public import TopologyByExample.Theorems.FixedPointCancellation.Stretch
public import TopologyByExample.Theorems.FixedPointCancellation.Model
import Mathlib.Tactic.Linarith

/-!
# Concentrating all possible coincidences near the bottom

An open cap at the upper pole misses the points mapped into the cube
in either direction. The rest of the cube fits near the lower pole
after two independent bends and a normalized shear.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ}

open Cancellation

variable {X : Type} [MetricSpace X] {h : X ≃ₜ X} {e : E m → X} {H : E m ≃ₜ E m}

private theorem concentrate (hu : 1 < ‖H (0, 1)‖) (hv : 1 < ‖H.symm (0, 1)‖) :
    ∃ W : E m ≃ₜ E m, (∀ x, ‖W x‖ ≤ 1 ↔ ‖x‖ ≤ 1) ∧
      ∀ x, ‖x‖ ≤ 1 → (‖H x‖ ≤ 1 ∨ ‖H.symm x‖ ≤ 1) →
        ‖(W x).1‖ < 1 / 100 ∧ (W x).2 < -(99 / 100) := by
  let U := {x : E m | 1 < ‖H x‖} ∩ {x | 1 < ‖H.symm x‖}
  have ho : IsOpen U := (isOpen_lt continuous_const H.continuous.norm).inter
    (isOpen_lt continuous_const H.symm.continuous.norm)
  obtain ⟨r, hr, hsub⟩ := nhds_basis_closedBall.mem_iff.mp
    (ho.mem_nhds (show (0, (1 : ℝ)) ∈ U from ⟨hu, hv⟩))
  obtain ⟨b, hb, h⟩ := exists_between (lt_min hr zero_lt_one)
  obtain ⟨B, hB, hB'⟩ := stretch m hb (lt_min_iff.mp h).2
  refine ⟨B.trans (turn m), fun x ↦ ?_, fun x hx hx' ↦ ?_⟩
  · rw [Homeomorph.trans_apply, turn_norm, hB]
  apply turn_bound (B x) ((hB x).mpr hx)
  apply hB' x hx
  by_contra! hy
  have hz := hsub (mem_closedBall.mpr (hy.trans (lt_min_iff.mp h).1.le))
  exact hx'.elim hz.1.not_ge hz.2.not_ge

/-- The part of the cube whose image remains in the cube, and its
image, can be concentrated close to the bottom pole. -/
theorem south_model (a : Model (closedBall 0 1) h e H)
    (hu : 1 < ‖H (0, 1)‖) (hv : 1 < ‖H.symm (0, 1)‖) :
    ∃ e' H', Model (closedBall (0 : E m) 1) h e' H' ∧
      ∀ x, ‖x‖ ≤ 1 → ‖H' x‖ ≤ 1 → ‖x.1‖ < 1 / 100 ∧ x.2 < -(99 / 100) ∧
        ‖(H' x).1‖ < 1 / 100 ∧ (H' x).2 < -(99 / 100) := by
  obtain ⟨W, hw, hW⟩ := concentrate hu hv
  have hpres (x) : W x ∈ closedBall 0 1 ↔ x ∈ closedBall 0 1 := by
    rw [mem_closedBall_zero_iff, mem_closedBall_zero_iff, hw]
  have hf : W '' closedBall 0 1 ⊆ closedBall 0 1 :=
    image_subset_iff.mpr (fun x hx ↦ (hpres x).mpr hx)
  refine ⟨_, _, a.change W ?_ ?_, fun x hx hx' ↦ ?_⟩
  · intro x hx
    rwa [← hpres, W.apply_symm_apply]
  · intro x hx _
    exact interior_mono hf (W.isOpenMap.image_interior_subset _ (mem_image_of_mem W hx))
  obtain ⟨y, rfl⟩ := W.surjective x
  have hy : ‖y‖ ≤ 1 := (hw y).mp hx
  rw [Homeomorph.trans_apply, Homeomorph.trans_apply, W.symm_apply_apply, hw] at hx'
  rw [Homeomorph.trans_apply, Homeomorph.trans_apply, W.symm_apply_apply]
  obtain ⟨h₁, h₂⟩ := hW y hy (Or.inl hx')
  exact ⟨h₁, h₂, hW (H y) hx' (Or.inr (by rwa [H.symm_apply_apply]))⟩

end TopologyByExample.FixedPointIndex.Sweep
