/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Wedge
public import Mathlib.Analysis.Normed.Module.Basic

/-!
# Rescaling a ball over an interval

Each fibre is contracted to the available radius. The vertical height
then records the lost part of the radius. We define a continuous
recovery of the original height even when an entire ball collapses.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

/-- The closed unit ball in which the shrinking takes place. -/
abbrev Disk (E : Type*) [NormedAddCommGroup E] := ↥(closedBall (0 : E) 1)

variable {E : Type*} [NormedAddCommGroup E]

/-- The centre of the disk. -/
def centre (E : Type*) [NormedAddCommGroup E] : Disk E :=
  ⟨0, mem_closedBall_self zero_le_one⟩

theorem norm_mem (x : Disk E) : ‖x.val‖ ∈ I :=
  ⟨norm_nonneg _, mem_closedBall_zero_iff.mp x.property⟩

theorem dist_centre (x : Disk E) : dist x (centre E) = ‖x.val‖ :=
  dist_zero_right _

namespace Wedge

variable [NormedSpace ℝ E] {d δ : ℝ}

/-- Point in the contracted ball. -/
def scale (hd : 0 ≤ d) (δ : ℝ) (s : I) (x : Disk E) : Disk E :=
  ⟨reach d δ s • x.val, mem_closedBall_zero_iff.mpr (by
    rw [norm_smul, Real.norm_of_nonneg (reach_nonneg hd s.property.1)]
    exact (mul_le_of_le_one_right (reach_nonneg hd s.property.1) (norm_mem x).2).trans
      reach_le_one)⟩

theorem norm_scale (hd : 0 ≤ d) (δ : ℝ) (s : I) (x : Disk E) :
    ‖(scale hd δ s x).val‖ = reach d δ s * ‖x.val‖ := by
  exact (norm_smul _ _).trans (congrArg (· * ‖x.val‖)
    (Real.norm_of_nonneg (reach_nonneg hd s.property.1)))

theorem floorAt_le_height (hd : 0 ≤ d) (δ : ℝ) (s : I) (x : Disk E) :
    floorAt d δ ‖(scale hd δ s x).val‖ ≤ s := by
  rw [floorAt_le_iff (norm_mem _).2 s.property.1, norm_scale]
  exact mul_le_of_le_one_right (reach_nonneg hd s.property.1) (norm_mem x).2

/-- The height after rescaling. -/
def down (hd : 0 ≤ d) (δ : ℝ) (s : I) (x : Disk E) : I :=
  ⟨lower (floorAt d δ ‖(scale hd δ s x).val‖) s,
    lower_mem (floorAt_lt_one hd (norm_mem _)) s.property.2 (floorAt_le_height hd δ s x)⟩

omit [NormedSpace ℝ E] in
/-- The height before rescaling. -/
def up (hd : 0 ≤ d) (δ : ℝ) (s : I) (y : Disk E) : I :=
  ⟨raise (floorAt d δ ‖y.val‖) s,
    raise_mem floorAt_nonneg (floorAt_lt_one hd (norm_mem _)) s.property⟩

@[simp] theorem up_down (hd : 0 ≤ d) (δ : ℝ) (s : I) (x : Disk E) :
    up hd δ (down hd δ s x) (scale hd δ s x) = s :=
  Subtype.ext (raise_lower (floorAt_lt_one hd (norm_mem _)) _)

/-- A positive perturbation allows recovery of the ball coordinate too. -/
def undo (hd : 0 ≤ d) (hδ : 0 < δ) (s : I) (y : Disk E) : Disk E :=
  ⟨(reach d δ (up hd δ s y))⁻¹ • y.val, mem_closedBall_zero_iff.mpr (by
    have hp := reach_pos hd hδ (up hd δ s y).property.1
    rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hp.le), inv_mul_le_iff₀ hp, mul_one]
    rw [← floorAt_le_iff (norm_mem y).2 (up hd δ s y).property.1]
    exact le_raise (floorAt_lt_one hd (norm_mem y)) s.property.1)⟩

@[simp] theorem undo_scale (hd : 0 ≤ d) (hδ : 0 < δ) (s : I) (x : Disk E) :
    undo hd hδ (down hd δ s x) (scale hd δ s x) = x := by
  apply Subtype.ext
  simp only [undo, up_down]
  exact inv_smul_smul₀ (reach_pos hd hδ s.property.1).ne' x.val

@[simp] theorem scale_undo (hd : 0 ≤ d) (hδ : 0 < δ) (s : I) (y : Disk E) :
    scale hd δ (up hd δ s y) (undo hd hδ s y) = y :=
  Subtype.ext (smul_inv_smul₀ (reach_pos hd hδ (up hd δ s y).property.1).ne' y.val)

@[simp] theorem down_up (hd : 0 ≤ d) (hδ : 0 < δ) (s : I) (y : Disk E) :
    down hd δ (up hd δ s y) (undo hd hδ s y) = s := by
  apply Subtype.ext
  simp only [down, scale_undo]
  exact lower_raise (floorAt_lt_one hd (norm_mem y)) _

end Wedge

end TopologyByExample.Banach.Shrinking
