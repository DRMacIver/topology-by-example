/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Exterior
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-!
# A uniformly small scale for the displacement argument

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {f : ℂ → ℂ}

/-- Two nearby centres subtend an acute angle at a sufficiently distant point. -/
theorem acute_centres {p q z : ℂ} (hp : z ≠ p) (hq : z ≠ q)
    (h : dist p q ≤ dist z p) :
    |principal (bearing p z - bearing q z)| < 1 / 4 := by
  refine acute (sub_ne_zero.mpr hp) (sub_ne_zero.mpr hq) (Or.inl ?_)
  rwa [sub_sub_sub_cancel_left, ← dist_eq_norm, dist_comm q p, ← dist_eq_norm]

/-- The same comparison for two positions relative to a fixed centre. -/
theorem acute_positions {p x z : ℂ} (hx : x ≠ p) (hz : z ≠ p)
    (h : dist z x ≤ dist x p) :
    |principal (bearing p z - bearing p x)| < 1 / 4 := by
  refine acute (sub_ne_zero.mpr hz) (sub_ne_zero.mpr hx) (Or.inr ?_)
  rwa [sub_sub_sub_cancel_right, ← dist_eq_norm, ← dist_eq_norm]

namespace Carrier

variable (C : Carrier K)

/-- The far-away puncture sees the continuum in less than a half-turn. -/
theorem lift_remote : LiftsOn (bearing C.o) K := by
  have hb : ContinuousOn (bearing C.o) K := fun z hz ↦
    (bearing_at (show z ≠ C.o from fun h ↦ C.outside_o (h ▸ hz))).continuousWithinAt
  let g := fun z ↦ bearing C.o z - bearing C.o C.q
  have hg : ContinuousOn (fun z ↦ principal (g z)) K :=
    principal_continuousOn (fun z hz ↦ acute_positions
      (fun h ↦ C.outside_o (h ▸ C.base)) (fun h ↦ C.outside_o (h ▸ hz))
      (by rw [dist_comm z C.q]; exact C.farther C.base hz)) (hb.sub continuousOn_const)
  refine ⟨fun z ↦ principal (g z) + principal (bearing C.o C.q),
    hg.add continuousOn_const, fun z _ ↦ ?_⟩
  simp [g]

end Carrier

/-- Connectedness of the complement removes every obstruction to lifting
a circle-valued map of the continuum. -/
theorem Nonseparating.lift (C : Nonseparating K) {u : ℂ → Turn}
    (hu : ContinuousOn u K) : LiftsOn u K := by
  refine planar_lift C.compact hu continuousOn_id (mapsTo_id _) fun p hp ↦ ?_
  have hj : JoinedIn Kᶜ C.o p :=
    (C.compact.isClosed.isOpen_compl.isConnected_iff_isPathConnected.mp C.outside).joinedIn
      _ C.outside_o _ hp
  exact ((shift_bearing hj).add C.lift_remote).congr fun _ _ ↦ sub_add_cancel _ _

/-- Quantitative data for a fixed-point-free continuous self-map. -/
structure Displacement (K : Set ℂ) (f : ℂ → ℂ) extends Carrier K where
  /-- The map preserves the continuum. -/
  maps : MapsTo f K K
  /-- Continuity in the subspace topology. -/
  cont : ContinuousOn f K
  /-- A real argument of the reversed displacement. -/
  A : ℂ → ℝ
  /-- The argument varies continuously on the continuum. -/
  continuous_arg : ContinuousOn A K
  /-- Agreement in turns. -/
  arg : ∀ x ∈ K, (A x : Turn) = bearing (f x) x
  /-- A length scale controlled by the minimum displacement. -/
  a : ℝ
  /-- The displacement scale is positive. -/
  pos : 0 < a
  /-- The displacement bound is attained. -/
  attained : ∃ p ∈ K, 8 * a = dist p (f p)
  /-- The displacement is uniformly large at this scale. -/
  sep : ∀ x ∈ K, 8 * a ≤ dist x (f x)
  /-- A radius controlling both image variation and angular variation. -/
  R : ℝ
  /-- The radius is positive. -/
  radius_pos : 0 < R
  /-- Stay inside the unit thickening. -/
  radius_unit : R ≤ 1
  /-- A margin for the geometric estimates. -/
  radius_small : 16 * R ≤ a
  /-- The needed uniform estimates. -/
  osc : ∀ x ∈ K, ∀ y ∈ K, dist x y < 2 * R →
    dist (f x) (f y) < a ∧ |A x - A y| < 1 / 4

/-- The scale is exactly one eighth of the least displacement. -/
theorem Displacement.least (D : Displacement K f) :
    IsLeast ((fun x ↦ dist x (f x)) '' K) (8 * D.a) := by
  obtain ⟨p, hp, he⟩ := D.attained
  exact ⟨⟨p, hp, he.symm⟩, forall_mem_image.mpr D.sep⟩

/-- The displacement scale is small compared to the containing disc. -/
theorem Displacement.scale_lt (D : Displacement K f) : D.a < D.radius := by
  linarith [D.sep _ D.base, dist_triangle_right D.q (f D.q) 0,
    mem_ball.mp (D.bounded D.base), mem_ball.mp (D.bounded (D.maps D.base)), D.large]

/-- A fixed-point-free self-map supplies the required displacement data. -/
theorem displacement (C : Nonseparating K) (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (hn : ∀ x ∈ K, f x ≠ x) : Nonempty (Displacement K f) := by
  obtain ⟨A, hc, ha⟩ := C.lift (u := fun x ↦ bearing (f x) x) fun x hx ↦
    (direction_continuousAt (sub_ne_zero.mpr (hn x hx).symm)).comp_continuousWithinAt
      (f := fun z ↦ z - f z) (continuousWithinAt_id.sub (hf x hx))
  have hc' : ContinuousOn (fun z ↦ dist z (f z)) K := by
    simp_rw [dist_eq_norm]
    exact (continuousOn_id.sub hf).norm
  obtain ⟨p, hp, hmin⟩ := C.compact.exists_isMinOn C.conn.nonempty hc'
  let a := dist p (f p) / 8
  have ha' : 0 < a := div_pos (dist_pos.mpr (hn _ hp).symm) (by norm_num)
  obtain ⟨s, hs, hu⟩ := uniformContinuousOn_iff.mp
    (C.compact.uniformContinuousOn_of_continuous hf) _ ha'
  obtain ⟨t, ht, hv⟩ := uniformContinuousOn_iff.mp
    (C.compact.uniformContinuousOn_of_continuous hc) (1 / 4) (by norm_num)
  let R := min (min 1 (a / 16)) (min (s / 2) (t / 2))
  have hr : R ≤ min 1 (a / 16) := min_le_left _ _
  have he : 8 * a = dist p (f p) := by
    unfold a
    linarith
  refine ⟨⟨C.toCarrier, hm, hf, A, hc, ha, a, ha', ⟨p, hp, he⟩, ?_, R, ?_,
    hr.trans (min_le_left _ _), ?_, ?_⟩⟩
  · intro x hx
    have h : dist p (f p) ≤ dist x (f x) := hmin hx
    exact he.trans_le h
  · exact lt_min (lt_min zero_lt_one (by positivity)) (lt_min (by positivity) (by positivity))
  · linarith [hr.trans (min_le_right _ _)]
  · intro x hx y hy hxy
    have h : R ≤ min (s / 2) (t / 2) := min_le_right _ _
    refine ⟨hu _ hx _ hy (by linarith [h.trans (min_le_left _ _)]), ?_⟩
    rw [← Real.dist_eq]
    exact hv _ hx _ hy (by linarith [h.trans (min_le_right _ _)])

end TopologyByExample.PlanarLipschitz
