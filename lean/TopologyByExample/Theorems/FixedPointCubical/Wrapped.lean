/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.SampleEdge
public import TopologyByExample.Theorems.FixedPointCubical.Widen

/-!
# Sample labels in a distorted shell

Take parameter labels by rounding within a mesh step. If the blocks
cover the images of neighbouring samples and are small enough in
physical coordinates, these choices give a collar.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Rim

open Metric Set Filter
open scoped Topology

variable {n : ℤ} {h t : ℝ} {u v : Site} {a b : Pt}

variable {J : Pt ≃ₜ Pt} {O : Set Pt} {P : Sample n → Block} {i j : Sample n}

/-- The open test region. -/
def core (J : Pt ≃ₜ Pt) : Set Pt := J.symm ⁻¹' ball 0 3

theorem open_core (J : Pt ≃ₜ Pt) : IsOpen (core J) := isOpen_ball.preimage J.symm.continuous

theorem compact_core (J : Pt ≃ₜ Pt) : IsCompact (closure (core J)) := by
  apply ((isCompact_closedBall (0 : Pt) 3).image J.continuous).of_isClosed_subset
    isClosed_closure
  intro x hx
  exact ⟨_, closure_ball_subset_closedBall
    (J.symm.continuous.closure_preimage_subset _ hx), J.apply_symm_apply x⟩

theorem edge_middle (J : Pt ≃ₜ Pt) : frontier (core J) ⊆ J.symm ⁻¹' middle := by
  intro x hx
  have hh : J.symm x ∈ sphere 0 3 :=
    frontier_ball_subset_sphere (J.symm.continuous.frontier_preimage_subset _ hx)
  rw [mem_sphere_zero_iff_norm] at hh
  exact ⟨by linarith, by linarith⟩

/-- Possible labels throughout the middle collar. -/
def choice (J : Pt ≃ₜ Pt) (h : ℝ) (i : Sample n) : Set Pt :=
  {x | J.symm x ∈ middle ∧ dist (place h i) (J.symm x) < h}

/-- Blocks covering nearby parameters, thin across the middle collar. -/
structure Wrapped (J : Pt ≃ₜ Pt) (n : ℤ) (h : ℝ) (P : Sample n → Block) : Prop
    extends Scale n h where
  near (i : Sample n) ⦃z : Pt⦄ : ‖z‖ ≤ 5 → dist (place h i) z ≤ h →
    J z ∈ interior (P i).region
  thin (i : Sample n) ⦃a : Pt⦄ : a ∈ frontier (core J) → a ∈ (P i).region →
    (P i).region ⊆ J.symm ⁻¹' middle

namespace Wrapped

variable (w : Wrapped J n h P)

include w

theorem sample (i : Sample n) : J (place h i) ∈ (P i).region :=
  interior_subset (w.near i (w.sample_bounds i).2 (by rw [dist_self]; exact w.pos.le))

theorem contact_le : grid n (5 * n) ≤ contact P :=
  fun _ j he ↦ ⟨_, interior_subset (w.near _ (w.sample_bounds j).2 (w.toScale.dist he)),
    w.sample j⟩

theorem chosen (ha : J.symm a ∈ middle) : ∃ i : Sample n, a ∈ choice J h i := by
  obtain ⟨i, hi⟩ := w.nearby ha
  exact ⟨_, ha, hi⟩

theorem collar : Collar (grid n (5 * n)) P (choice J h) (core J) := by
  refine ⟨fun _ ↦ (open_middle.preimage J.symm.continuous).inter
    (isOpen_lt (continuous_const.dist J.symm.continuous) continuous_const), ?_,
    fun _ _ _ hx hy ↦ w.edge hx.1 hx.2 hy.2, fun _ hx ↦ w.chosen (edge_middle J hx), ?_⟩
  · intro i x hx
    have hh := w.near i (show ‖J.symm x‖ ≤ 5 by linarith [hx.1.2]) hx.2.le
    rwa [J.apply_symm_apply] at hh
  intro x i hx hx'
  have hh := w.thin i hx hx'
  refine ⟨⟨J (place h i), hh (w.sample i), ?_⟩, fun _ hy ↦ mem_iUnion.mpr (w.chosen (hh hy))⟩
  rw [J.symm_apply_apply, dist_self]
  exact w.pos

end Wrapped

end TopologyByExample.FixedPointIndex.Cubical.Rim
