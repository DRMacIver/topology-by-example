/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceTopology

/-!
# Density is unchanged by the analytic refinement

A basic patch contains an ordinary open piece avoiding the closures of all deletions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem inside {W : Set (Space r)} (hw : IsOpen W) (hn : W.Nonempty) :
    ∃ V : Set ℝ, IsOpen V ∧ V.Nonempty ∧ out ⁻¹' V ⊆ W := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨U, hu, h, E, he, -, hs⟩ := open_iff.mp hw x hx
  refine ⟨U \ closure E, hu.sdiff isClosed_closure, ?_,
    fun y hy ↦ hs (a := y) ⟨hy.1, fun hh ↦ hy.2 (subset_closure hh)⟩⟩
  by_contra! ht
  have hi := interior_maximal (sdiff_eq_empty.mp ht) hu h
  rw [he.nowhere] at hi
  exact hi

theorem dense_iff {D : Set (Space r)} : Dense D ↔ Dense (out '' D) := by
  constructor
  · intro hd
    exact out.surjective.denseRange.dense_image continuous_out hd
  intro hd
  rw [dense_iff_inter_open]
  intro W hw hne
  obtain ⟨V, hv, hnv, hs⟩ := inside hw hne
  obtain ⟨_, hx, x, hxd, rfl⟩ := hd.inter_open_nonempty V hv hnv
  exact ⟨x, hs hx, hxd⟩

theorem separable : SeparableSpace (Space r) := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense ℝ
  refine ⟨_, hc.preimage out.injective, dense_iff.mpr ?_⟩
  rwa [image_preimage_eq _ out.surjective]

end TopologyByExample.RankedTrace
