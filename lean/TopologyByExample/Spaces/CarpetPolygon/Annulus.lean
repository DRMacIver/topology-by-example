/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPolygon.Squares
public import TopologyByExample.Spaces.CarpetPlane.Sectors
import Mathlib.Tactic.Linarith

/-!
# The square annulus and its radial quotient

Reverse and rescale radii between one sixth and one half. The outer boundary
maps to the centre, the inner boundary to the outer square boundary. Elsewhere
the quotient has a radial inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPolygon

open Metric CarpetPlane

/-- Common centre of the first two squares. -/
def o : P := (1 / 2, 1 / 2)

/-- Outer square of side one. -/
def outer : Square := ⟨o, 1 / 2, by norm_num⟩

/-- The initial deleted square. -/
def centre : Square := ⟨o, 1 / 6, by norm_num⟩

/-- The closed square annulus. -/
def annulus : Set P := domain outer {centre}

variable {x y : P}

theorem initially : Configuration outer {centre} := by
  refine ⟨?_, by simp⟩
  intro D h
  obtain rfl : D = centre := h
  exact closedBall_subset_ball (by norm_num : (1 : ℝ) / 6 < 1 / 2)

theorem annulus_iff : x ∈ annulus ↔ 1 / 6 ≤ dist x o ∧ dist x o ≤ 1 / 2 := by
  simp [annulus, domain, outer, centre, Square.disk, Square.hole, and_comm]

theorem off_centre (hx : x ∈ annulus) : x ≠ o :=
  dist_pos.mp (lt_of_lt_of_le (by norm_num) (annulus_iff.mp hx).1)

theorem corner_zero : (0 : P) ∈ outer.rim := by
  change dist (0 : P) o = 1 / 2
  norm_num [dist_eq_max, o]

theorem corner_one : (1 : P) ∈ outer.rim := by
  change dist (1 : P) o = 1 / 2
  norm_num [dist_eq_max, o]

/-- The affine reversal of radii, extended to the entire scalar line. -/
def reversal : ℝ ≃ₜ ℝ where
  toFun r := 3 / 4 - (3 / 2) * r
  invFun r := 1 / 2 - (2 / 3) * r
  left_inv r := by ring
  right_inv r := by ring

theorem reversal_apply (r : ℝ) : reversal r = 3 / 4 - (3 / 2) * r := rfl

theorem reversal_symm (r : ℝ) : reversal.symm r = 1 / 2 - (2 / 3) * r := rfl

/-- The radial quotient of the annulus to the square. -/
def q : P → P := radial o reversal

/-- Its inverse away from the centre. -/
def back : P → P := radial o reversal.symm

theorem q_continuousAt (hx : x ≠ o) : ContinuousAt q x :=
  radial_continuousAt hx reversal.continuous

theorem back_continuousAt (hx : x ≠ o) : ContinuousAt back x :=
  radial_continuousAt hx reversal.symm.continuous

theorem q_continuous : ContinuousOn q annulus :=
  fun _ hx ↦ (q_continuousAt (off_centre hx)).continuousWithinAt

theorem q_dist (hx : x ∈ annulus) :
    dist (q x) o = 3 / 4 - (3 / 2) * dist x o := by
  apply radial_dist (f := reversal) (off_centre hx)
  rw [reversal_apply]
  linarith [(annulus_iff.mp hx).2]

theorem back_dist (hx : x ∈ outer.disk) (hne : x ≠ o) :
    dist (back x) o = 1 / 2 - (2 / 3) * dist x o := by
  apply radial_dist (f := reversal.symm) hne
  rw [reversal_symm]
  linarith [show dist x o ≤ 1 / 2 from hx]

theorem q_maps : MapsTo q annulus outer.disk := by
  intro x hx
  change dist (q x) o ≤ 1 / 2
  rw [q_dist hx]
  linarith [(annulus_iff.mp hx).1]

theorem q_outer (hx : x ∈ outer.rim) : q x = o := by
  rw [← dist_eq_zero, q_dist (initially.outer hx)]
  change dist x o = 1 / 2 at hx
  linarith

theorem q_eq (hx : x ∈ annulus) : q x = o ↔ x ∈ outer.rim := by
  rw [← dist_eq_zero, q_dist hx]
  change _ ↔ dist x o = 1 / 2
  constructor <;> intro h <;> linarith

theorem q_inner (hx : x ∈ centre.rim) : q x ∈ outer.rim := by
  change dist (q x) o = 1 / 2
  rw [q_dist (initially.inner (mem_singleton centre) hx)]
  change dist x o = 1 / 6 at hx
  linarith

theorem back_maps (hx : x ∈ outer.disk) (hne : x ≠ o) : back x ∈ annulus := by
  rw [annulus_iff, back_dist hx hne]
  change dist x o ≤ 1 / 2 at hx
  constructor <;> linarith [dist_nonneg (x := x) (y := o)]

theorem q_back (hx : x ∈ outer.disk) (hne : x ≠ o) : q (back x) = x := by
  refine radial_inverse (f := reversal.symm) (g := reversal) hne ?_ (reversal.apply_symm_apply _)
  rw [reversal_symm]
  linarith [show dist x o ≤ 1 / 2 from hx]

theorem back_q (hx : x ∈ annulus) (hne : x ∉ outer.rim) : back (q x) = x := by
  refine radial_inverse (f := reversal) (g := reversal.symm)
    (off_centre hx) ?_ (reversal.symm_apply_apply _)
  rw [reversal_apply, ← q_dist hx]
  exact dist_pos.mpr (mt (q_eq hx).mp hne)

theorem q_fibre (hx : x ∈ annulus) (hy : y ∈ annulus) (h : q x = q y) :
    x = y ∨ x ∈ outer.rim ∧ y ∈ outer.rim := by
  by_cases he : q y = o
  · exact Or.inr ⟨(q_eq hx).mp (h.trans he), (q_eq hy).mp he⟩
  have h₁ := back_q hx (mt (q_eq hx).mpr (h ▸ he))
  have h₂ := back_q hy (mt (q_eq hy).mpr he)
  exact Or.inl (h₁.symm.trans ((congrArg back h).trans h₂))

theorem quotient_image : q '' annulus = outer.disk := by
  refine Subset.antisymm q_maps.image_subset ?_
  intro x hx
  by_cases h : x = o
  · exact ⟨0, initially.outer corner_zero, (q_outer corner_zero).trans h.symm⟩
  exact ⟨back x, back_maps hx h, q_back hx h⟩

end TopologyByExample.CarpetPolygon
