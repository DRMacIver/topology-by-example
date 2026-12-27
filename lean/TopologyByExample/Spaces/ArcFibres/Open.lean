/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArcFibres.Lifts

/-!
# Openness of height and control by a single late coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ArcFibres

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open SequentialInverseLimit

theorem close_eventually {V : Set Space} (hV : IsOpen V) {x : Space} (hx : x ∈ V) :
    ∀ᶠ n in atTop, ∀ y : Space, dist (coord n y) (coord n x) ≤ 16 * radius (n + 1) → y ∈ V := by
  have h : x ∉ Vᶜ := notMem_compl_iff.mpr hx
  rw [mem_compact_iff_projections (X := fun _ ↦ I) bond hV.isClosed_compl.isCompact x] at h
  obtain ⟨k, hk⟩ := not_forall.mp h
  have ho := (hV.isClosed_compl.isCompact.image (coord k).continuous).isClosed.isOpen_compl
  obtain ⟨δ, hδ, hsub⟩ := Metric.isOpen_iff.mp ho (coord k x) hk
  filter_upwards [eventually_ge_atTop k, tendsto_one_div_add_atTop_nhds_zero_nat.eventually
    (gt_mem_nhds hδ)] with n hn hε y hy
  by_contra h
  exact hsub (Metric.mem_ball.mpr ((earlier hn hy).trans hε)) (mem_image_of_mem _ h)

theorem height_open : IsOpenMap height := by
  intro V hV
  rw [Metric.isOpen_iff]
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨n, hn⟩ := (close_eventually hV hx).exists
  refine ⟨radius (n + 1), rad_pos _, ?_⟩
  intro t ht
  rw [Metric.mem_ball, dist_comm] at ht
  obtain ⟨b, hb, hs⟩ := (fold n).slide (coord (n + 1) x) t
  obtain ⟨y, hy, he⟩ := lift_level (n + 1) t b hb
  refine ⟨y, hn y ?_, he⟩
  rw [← hy, bond_coord, bond_coord] at hs
  linarith [dist_triangle (coord (n + 1) x) (height x) t, dist_height x (n + 1), rad_pos (n + 1)]

end TopologyByExample.ArcFibres
