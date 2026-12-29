/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Maps.Basic
public import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.Normed.Module.Connected
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Deleting a closed chart ball

An embedded sphere of dimension at least one is connected. In a separation
of the complement of a closed chart ball, one can therefore fill a slightly
larger ball into the side containing its boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {X : Type} [TopologicalSpace X] [T2Space X]
  {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E] {e : E → X}

omit [T2Space X] [NormedSpace ℝ E] [ProperSpace E] in
private theorem larger_radius (he : IsOpenEmbedding e)
    {x : X} (hx : x ∉ e '' closedBall 0 1) :
    ∃ r : ℝ, 1 < r ∧ x ∉ e '' ball 0 r := by
  by_cases h : x ∈ range e
  · obtain ⟨y, rfl⟩ := h
    rw [he.injective.mem_set_image, mem_closedBall_zero_iff, not_le] at hx
    exact ⟨‖y‖, hx, fun h ↦ (mem_ball_zero_iff.mp
      (he.injective.mem_set_image.mp h)).false⟩
  exact ⟨2, one_lt_two, fun he ↦ h (image_subset_range _ _ he)⟩

omit [NormedSpace ℝ E] in
private theorem fill_separation (he : IsOpenEmbedding e) {W : Set X} (hc : IsPreconnected W)
    {u v : Set X} (hu : IsOpen u) (hv : IsOpen v) {r : ℝ} (hr : 1 < r)
    (hcov : W \ e '' closedBall 0 1 ⊆ u ∪ v)
    (hs : e '' sphere 0 r ⊆ u)
    {x : X} (hx : x ∈ W ∩ v) (hx' : x ∉ e '' ball 0 r)
    {y : X} (hy : y ∈ W ∩ u) :
    ((W \ e '' closedBall 0 1) ∩ (u ∩ v)).Nonempty := by
  by_cases h : x ∈ e '' closedBall 0 r
  · obtain ⟨a, ha, rfl⟩ := h
    have hle := mem_closedBall_zero_iff.mp ha
    have hge : r ≤ ‖a‖ := le_of_not_gt fun h ↦ hx' ⟨a, mem_ball_zero_iff.mpr h, rfl⟩
    refine ⟨_, ⟨hx.1, ?_⟩, hs ⟨a, mem_sphere_zero_iff_norm.mpr (hle.antisymm hge), rfl⟩,
      hx.2⟩
    rw [he.injective.mem_set_image, mem_closedBall_zero_iff, not_le]
    exact hr.trans_le hge
  have hb : IsClosed (e '' closedBall 0 r) :=
    ((isCompact_closedBall _ _).image he.continuous).isClosed
  have hcov' : W ⊆ (u ∪ e '' ball 0 r) ∪ (v \ e '' closedBall 0 r) := by
    intro z hz
    by_cases h' : z ∈ e '' closedBall 0 r
    · rcases h' with ⟨a, ha, rfl⟩
      rcases (mem_closedBall_zero_iff.mp ha).eq_or_lt with heq | hlt
      · exact Or.inl (Or.inl (hs ⟨a, mem_sphere_zero_iff_norm.mpr heq, rfl⟩))
      exact Or.inl (Or.inr ⟨a, mem_ball_zero_iff.mpr hlt, rfl⟩)
    rcases hcov ⟨hz, fun h ↦ h' (image_mono (closedBall_subset_closedBall hr.le) h)⟩
      with hu | hv
    · exact Or.inl (Or.inl hu)
    exact Or.inr ⟨hv, h'⟩
  obtain ⟨z, hz, hz', hzv, hn⟩ := hc _ _ (hu.union (he.isOpenMap _ isOpen_ball))
    (hv.sdiff hb) hcov' ⟨y, hy.1, Or.inl hy.2⟩ ⟨x, hx.1, hx.2, h⟩
  exact ⟨z, ⟨hz, fun h ↦ hn (image_mono (closedBall_subset_closedBall hr.le) h)⟩,
    hz'.resolve_right (fun h ↦ hn (image_mono ball_subset_closedBall h)), hzv⟩

/-- Removing a closed ball in a chart of dimension at least two leaves a
connected set connected, provided there is room around the ball. -/
theorem connected_sdiff_chart (hd : 1 < Module.rank ℝ E) (he : IsOpenEmbedding e)
    {W : Set X} (hc : IsConnected W) (hW : e '' closedBall 0 2 ⊆ W) :
    IsConnected (W \ e '' closedBall 0 1) := by
  have hs (r : ℝ) (hr : 1 < r) (hr' : r ≤ 2) :
      e '' sphere 0 r ⊆ W \ e '' closedBall 0 1 := by
    rintro _ ⟨a, ha, rfl⟩
    have h := mem_sphere_zero_iff_norm.mp ha
    refine ⟨hW ⟨a, mem_closedBall_zero_iff.mpr (h.trans_le hr'), rfl⟩, ?_⟩
    rw [he.injective.mem_set_image, mem_closedBall_zero_iff, h, not_le]
    exact hr
  refine ⟨((isConnected_sphere hd (0 : E) (by norm_num : (0 : ℝ) ≤ 2)).nonempty.image e).mono
    (hs _ one_lt_two le_rfl), ?_⟩
  rintro u v hu hv hcov ⟨x, hx, hx'⟩ ⟨y, hy, hy'⟩
  obtain ⟨a, ha, hax⟩ := larger_radius he hx.2
  obtain ⟨b, hb, hby⟩ := larger_radius he hy.2
  let r := min 2 (min a b)
  have hr : 1 < r := lt_min one_lt_two (lt_min ha hb)
  have hsub := hs r hr (min_le_left _ _)
  have hcov' := hsub.trans hcov
  have hxv : x ∉ e '' ball 0 r := fun h ↦ hax (image_mono (ball_subset_ball
    ((min_le_right _ _).trans (min_le_left _ _))) h)
  have hyv : y ∉ e '' ball 0 r := fun h ↦ hby (image_mono (ball_subset_ball
    ((min_le_right _ _).trans (min_le_right _ _))) h)
  by_cases h : e '' sphere 0 r ⊆ u
  · exact fill_separation he hc.isPreconnected hu hv hr hcov h ⟨hy.1, hy'⟩ hyv
      ⟨hx.1, hx'⟩
  by_cases h' : e '' sphere 0 r ⊆ v
  · rw [inter_comm u v]
    exact fill_separation he hc.isPreconnected hv hu hr ((union_comm u v) ▸ hcov) h'
      ⟨hx.1, hx'⟩ hxv ⟨hy.1, hy'⟩
  obtain ⟨a, ha, hau⟩ := not_subset.mp h
  obtain ⟨b, hb, hbv⟩ := not_subset.mp h'
  obtain ⟨z, hz, hz'⟩ := ((isPreconnected_sphere hd (0 : E) r).image e he.continuous.continuousOn)
    u v hu hv hcov' ⟨b, hb, (hcov' hb).resolve_right hbv⟩ ⟨a, ha, (hcov' ha).resolve_left hau⟩
  exact ⟨z, hsub hz, hz'⟩

assert_standard_axioms connected_sdiff_chart

end TopologyByExample.FixedPointIndex
