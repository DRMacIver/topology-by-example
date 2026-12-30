/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LineBridges.Earring
public import TopologyByExample.Theorems.LineBridges.Feeble
public import TopologyByExample.Theorems.GridProperties

/-!
# Regular open sets on the bridged earring

A regular open set containing both endpoints must contain their bridge.
In the earring every open neighbourhood of the common point contains
both endpoints of a bridge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

/-- A regular open set cannot omit a bridge when both endpoints are present. -/
theorem regular_joint (b : I × ℕ) {U : Set D.Space} (hu : IsRegularOpen U)
    (hl : D.point b ∈ U) (hr : D.point (step b) ∈ U) : D.joint b ∈ U := by
  have hu' := hu.isOpen.preimage D.open_base.continuous
  have hh := D.both b (U := D.base ⁻¹' U) (hu'.mem_nhds hl) (hu'.mem_nhds hr)
  have hc : D.joint b ∈ closure U := by
    apply mem_closure_iff_nhds.mpr
    intro V hv
    by_contra he
    exact (D.previous b).2 (Filter.disjoint_iff.mpr
      ⟨U, hu.isOpen.mem_nhds hl, V, hv, disjoint_left.mpr fun x hx hy ↦ he ⟨x, hy, hx⟩⟩)
  rw [← hu, mem_interior_iff_mem_nhds]
  exact mem_of_superset hh (insert_subset hc ((image_preimage_subset _ _).trans subset_closure))

end Rows

namespace BridgedEarring

open scoped _root_.OnePoint

private theorem high_points {U : Set Space} (hu : IsOpen U)
    (ho : row.base (HomeoGroups.earringHomeomorph ∞) ∈ U) :
    ∃ n : ℕ, ∀ p : ℕ × ℝ, n < p.1 → row.base (coord p) ∈ U := by
  have hc := (_root_.OnePoint.isOpen_def.mp (hu.preimage
    (row.open_base.continuous.comp HomeoGroups.earringHomeomorph.continuous))).1 ho
  obtain ⟨n, hn⟩ := (hc.image continuous_fst).finite_of_discrete.bddAbove
  refine ⟨n, fun p hp ↦ ?_⟩
  by_contra hm
  exact hp.not_ge (hn (mem_image_of_mem _ hm))

theorem not_semiregular : ¬ SemiregularSpace Space := by
  intro h
  obtain ⟨U, hu, ho, hs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (mem_range_self (f := row.base) (HomeoGroups.earringHomeomorph ∞)) row.open_base.isOpen_range
  have hr : IsRegularOpen U := hu
  obtain ⟨n, hn⟩ := high_points hr.isOpen ho
  obtain ⟨k, hk⟩ := scan.surjective (n + 1, 0)
  have hk' : n < request k := by rw [request, hk]; exact lt_add_one _
  have hl : row.point ((), 2 * k) ∈ U := by
    change row.base (chart (2 * k) 0) ∈ U
    rw [chart_zero, even]
    exact hn _ hk'
  have hm : row.point (step ((), 2 * k)) ∈ U := by
    change row.base (chart (2 * k + 1) 0) ∈ U
    rw [chart_zero, odd]
    exact hn _ ((hk'.trans_le (request_le k)).trans_le (Nat.le_add_right _ _))
  obtain ⟨y, hy⟩ := hs (row.regular_joint _ hr hl hm)
  exact row.apart _ _ hy

end BridgedEarring

end TopologyByExample.LineBridges
