/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalIsolation.Pole
public import TopologyByExample.Theorems.LocalIsolation.Turn
public import TopologyByExample.Theorems.FixedPointCancellation.Stretch
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Concentrating the overlap in a small cap

Use the spare room between concentric cubes for cutting off all the
coordinate changes. After moving the neighbours of the upper pole,
the entire overlap is pushed close to the bottom.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
open Cancellation

variable {m : ℕ} {H : E m ≃ₜ E m} {R : ℝ}

private theorem concentrate (hR : 1 < R) (hu : 1 < ‖H (0, 1)‖) (hv : 1 < ‖H.symm (0, 1)‖) :
    ∃ W : E m ≃ₜ E m, Inside W (ball 0 R) ∧ (∀ x, ‖W x‖ ≤ 1 ↔ ‖x‖ ≤ 1) ∧
      ∀ x, ‖x‖ ≤ 1 → (‖H x‖ ≤ 1 ∨ ‖H.symm x‖ ≤ 1) →
        ‖(W x).1‖ < 1 / 100 ∧ (W x).2 < -(99 / 100) := by
  let U := {x : E m | 1 < ‖H x‖} ∩ {x | 1 < ‖H.symm x‖}
  have ho : IsOpen U := (isOpen_lt continuous_const H.continuous.norm).inter
    (isOpen_lt continuous_const H.symm.continuous.norm)
  obtain ⟨r, hr, hsub⟩ := nhds_basis_closedBall.mem_iff.mp
    (ho.mem_nhds (show (0, (1 : ℝ)) ∈ U from ⟨hu, hv⟩))
  obtain ⟨b, hb, h⟩ := exists_between (lt_min hr zero_lt_one)
  obtain ⟨B, hd, hB, hB'⟩ := stretch_bounded m hb (lt_min_iff.mp h).2
  obtain ⟨C, hc, hC, he, -⟩ := cut zero_lt_one hR B hd hB
  obtain ⟨s, hs, hsR⟩ := exists_between hR
  obtain ⟨T, ht, hT, he'⟩ := turn_inside m hs
  refine ⟨C.trans T, hc.trans (supported hsR ht), fun x ↦ ?_, fun x hx hx' ↦ ?_⟩
  · rw [Homeomorph.trans_apply, hT, hC]
  rw [Homeomorph.trans_apply, he' _ ((hC x).mpr hx), he x hx]
  apply turn_bound (B x) ((hB x).mpr hx)
  apply hB' x hx
  by_contra! hy
  have hz := hsub (mem_closedBall.mpr (hy.trans (lt_min_iff.mp h).1.le))
  exact hx'.elim hz.1.not_ge hz.2.not_ge

/-- Concentrate both ends of each orbit segment in the small cube,
without moving any point outside the large cube or meeting the shell
of the small cube with a new fixed point. -/
theorem south [NeZero m] (hR : 1 < R) (H : E m ≃ₜ E m)
    (hF : ∀ x, ‖x‖ ≤ R → H x = x → ‖x‖ < 1 ∧ x.1 = 0) :
    ∃ W : E m ≃ₜ E m, Inside W (ball 0 R) ∧
      (∀ x, ‖x‖ ≤ R → change W H x = x → ‖x‖ < 1) ∧
      ∀ x, ‖x‖ ≤ 1 → ‖change W H x‖ ≤ 1 → ‖x.1‖ < 1 / 100 ∧ x.2 < -(99 / 100) ∧
        ‖(change W H x).1‖ < 1 / 100 ∧ (change W H x).2 < -(99 / 100) := by
  obtain ⟨A, ha, hf, hu, hv⟩ := pole hR H hF
  obtain ⟨W, hw, hW, hn⟩ := concentrate hR hu hv
  have he (x) : change (A.trans W) H (W x) = W (change A H x) :=
    change_apply W (change A H) x
  refine ⟨A.trans W, ha.trans hw, ?_, ?_⟩
  · intro x hx h
    obtain ⟨y, rfl⟩ := W.surjective x
    rw [he] at h
    have hy : ‖y‖ ≤ R := by
      simpa only [W.symm_apply_apply] using maps_closedBall hw.symm hx
    exact maps_interior zero_lt_one (fun z ↦ (hW z).mpr) (hf y hy (W.injective h))
  intro x hx hx'
  obtain ⟨y, rfl⟩ := W.surjective x
  have hy := (hW y).mp hx
  rw [he, hW] at hx'
  rw [he]
  obtain ⟨h₁, h₂⟩ := hn y hy (Or.inl hx')
  exact ⟨h₁, h₂, hn _ hx' (Or.inr (by rwa [Homeomorph.symm_apply_apply]))⟩

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
