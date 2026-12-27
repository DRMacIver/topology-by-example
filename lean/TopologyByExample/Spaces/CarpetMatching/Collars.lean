/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetMatching.Native
public import TopologyByExample.Spaces.CarpetMotions.Disjoint
import Mathlib.Tactic.Linarith

/-!
# Thin movable neighbourhoods of unallocated holes

A thin enough collar stays in the movable region and costs at most twice the
current bound on ambient diameters. For a family of holes with a common lower
bound on side length, one width bound already ensures disjointness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMatching

open Metric CarpetPlane CarpetPolygon CarpetHoles

/-- Open enlargement by the given width. -/
def collar (D : Square) (d : ℝ) : Set P := ball D.c (D.r + d)

variable {M : Set P} {A : Native M} {D E : Square} {d e b ε : ℝ}
  {H : P ≃ₜ P} {x : P}

theorem collar_eq (D : Square) (hd : 0 < d) :
    collar D d = thickening d D.disk := by
  rw [collar, Square.disk, thickening_closedBall hd D.positive.le, add_comm]

theorem disk_in_collar (D : Square) (hd : 0 < d) : D.disk ⊆ collar D d :=
  closedBall_subset_ball (lt_add_of_pos_right _ hd)

theorem collar_narrow (hd : d ≤ D.r / 16) : collar D d ⊆ narrow D := by
  rw [narrow_eq]
  exact ball_subset_ball (add_le_add_right hd _)

theorem disjoint_collars (hD : D ∈ holes) (hE : E ∈ holes) (hne : D ≠ E)
    (hb : b ≤ 2 * D.r) (hb' : b ≤ 2 * E.r)
    (hd : 0 < d) (he : 0 < e) (h : d + e ≤ b) :
    Disjoint (collar D d) (collar E e) := by
  rw [collar_eq D hd, collar_eq E he]
  apply disjoint_left.mpr
  intro x hx hx'
  obtain ⟨u, hu, hu'⟩ := mem_thickening_iff.mp hx
  obtain ⟨v, hv, hv'⟩ := mem_thickening_iff.mp hx'
  have h₀ := (le_min hb hb').trans (separated hD hE hne hu hv)
  linarith [dist_triangle u x v, dist_comm x u]

/-- A thin supporting collar with small ambient diameter and any additional upper
bound on its width. -/
theorem Native.small_collar (hs : A.Small H ε) (hε : 0 < ε)
    (hD : D ∈ A.todo) (hb : 0 < b) :
    ∃ d > 0, d < b ∧ d < D.r / 16 ∧ collar D d ⊆ A.region ∧
      ∀ x ∈ collar D d, ∀ y ∈ collar D d, dist (H x) (H y) ≤ 2 * ε := by
  obtain ⟨η, hη, hu⟩ := D.compact_disk.exists_thickening_subset_open A.open_region (A.free hD)
  obtain ⟨δ, hδ, hv⟩ := Metric.uniformContinuousOn_iff.mp
    (outer.compact_disk.uniformContinuousOn_of_continuous H.continuous.continuousOn)
    _ (half_pos hε)
  let d := min (min b (D.r / 16)) (min η δ) / 2
  have hpos := lt_min (lt_min hb (by linarith [D.positive] : 0 < D.r / 16)) (lt_min hη hδ)
  have hd : 0 < d := half_pos hpos
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp (half_lt_self hpos)
  obtain ⟨h₃, h₄⟩ := lt_min_iff.mp h₂
  have hin : collar D d ⊆ A.region := by
    rw [collar_eq _ hd]
    intro z hz
    obtain ⟨t, ht, ht'⟩ := mem_thickening_iff.mp hz
    exact hu (mem_thickening_iff.mpr ⟨t, ht, ht'.trans h₃⟩)
  refine ⟨d, hd, (lt_min_iff.mp h₁).1, (lt_min_iff.mp h₁).2, hin, ?_⟩
  have hnear (z) (hz : z ∈ collar D d) : ∃ t ∈ D.disk, dist (H z) (H t) < ε / 2 := by
    obtain ⟨t, ht, ht'⟩ := mem_thickening_iff.mp (show z ∈ thickening d D.disk from
      (collar_eq D hd) ▸ hz)
    exact ⟨t, ht, hv _ (A.subset (A.region_subset (hin hz))) _
      (A.subset (A.region_subset (A.free hD ht))) (ht'.trans h₄)⟩
  intro x hx y hy
  obtain ⟨u, hu, hu'⟩ := hnear x hx
  obtain ⟨v, hv, hv'⟩ := hnear y hy
  linarith [hs _ hD _ hu _ hv, dist_triangle (H x) (H u) (H y),
    dist_triangle (H u) (H v) (H y), dist_comm (H y) (H v)]

theorem support_walk {g : P ≃ₜ P} (hD : D ∈ A.todo)
    (hd : d ≤ D.r / 16) (hs : Supported (collar D d) g) (x : P) : Walk A.todo x (g x) := by
  by_cases h : x ∈ collar D d
  · exact .move hD (collar_narrow hd h) (collar_narrow hd (hs.maps h))
  rw [hs x h]
  exact .refl _

end TopologyByExample.CarpetMatching
