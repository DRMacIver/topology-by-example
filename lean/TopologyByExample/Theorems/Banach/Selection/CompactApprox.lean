/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.LocalPoint
public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Topology.Semicontinuity.Hemicontinuity
import Mathlib.Topology.Compactness.LocallyFinite
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Approximate selections on relatively compact fibres

A locally finite cover of the range gives a point-finite family of
lower inverses wherever the fibres have compact closure. Labels can
be chosen to approximate the values without increasing the norm.
This permits pointwise radius constraints even without a continuous
radius function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {ε : ℝ}

/-- Every vector has a neighborhood with a constant approximation of
any given positive accuracy and of norm at most that of every vector
in the neighborhood. -/
theorem exists_norm_controlled_label (hε : 0 < ε) (y : E) :
    ∃ U : Set E, IsOpen U ∧ y ∈ U ∧ ∃ u : E, ∀ z ∈ U, dist u z < ε ∧ ‖u‖ ≤ ‖z‖ := by
  by_cases hy : y = 0
  · subst y
    exact ⟨ball 0 ε, isOpen_ball, mem_ball_self hε, 0,
      fun z hz ↦ ⟨(dist_comm _ _).trans_lt hz, (norm_zero.trans_le (norm_nonneg _))⟩⟩
  have hy' := norm_pos_iff.mpr hy
  have hcl : y ∈ closure (ball (0 : E) ‖y‖) := by
    rw [closure_ball _ hy'.ne']
    exact mem_closedBall_zero_iff.mpr le_rfl
  obtain ⟨u, hu, hd⟩ := mem_closure_iff.mp hcl _ hε
  refine ⟨ball u ε ∩ {z | ‖u‖ < ‖z‖},
    isOpen_ball.inter (isOpen_lt continuous_const continuous_norm),
    ⟨mem_ball.mpr hd, mem_ball_zero_iff.mp hu⟩, u, fun z hz ↦ ?_⟩
  exact ⟨(dist_comm _ _).trans_lt hz.1, (show ‖u‖ < ‖z‖ from hz.2).le⟩

variable [CollectionwiseNormalSpace X] {F G : X → Set E} {s : Set X}

/-- Lower inverses of a locally finite cover give enough constant
labels on any closed piece where the source field has compact closures. -/
theorem HasLocalSelection.of_compact_closure (hs : IsClosed s)
    (hcv : ∀ x, Convex ℝ (F x)) (hG : LowerHemicontinuous G)
    (hne : ∀ x ∈ s, (G x).Nonempty) (hk : ∀ x ∈ s, IsCompact (closure (G x)))
    (hl : ∀ y : E, ∃ U : Set E, IsOpen U ∧ y ∈ U ∧
      ∃ u : E, ∀ x, ∀ z ∈ G x, z ∈ U → u ∈ F x) : HasLocalSelection F s := by
  choose U ho hu a ha using hl
  obtain ⟨V, hv, hcov, hf, hsub⟩ := precise_refinement U ho
    (iUnion_eq_univ_iff.mpr fun y ↦ ⟨y, hu y⟩)
  let W (i : E) := {x | (G x ∩ V i).Nonempty}
  refine HasLocalSelection.of_pointFinite (U := W) hs hcv (fun i ↦
    ⟨lowerHemicontinuous_iff_isOpen_inter_nonempty.mp hG _ (hv i),
      fun _ ↦ a i, continuousOn_const, ?_⟩) ?_ ?_
  · rintro x ⟨z, hz, hz'⟩
    exact ha i x z hz (hsub _ hz')
  · intro x hx
    refine (hf.finite_nonempty_inter_compact (hk x hx)).subset ?_
    rintro i ⟨z, hz, hz'⟩
    exact ⟨z, hz', subset_closure hz⟩
  · intro x hx
    obtain ⟨y, hy⟩ := hne x hx
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hcov y
    exact mem_iUnion.mpr ⟨i, y, hy, hi⟩

/-- Continuous approximate selection near a closed set of relatively
compact fibres. -/
theorem hasLocalSelection_thickening (hs : IsClosed s) (hε : 0 < ε)
    (hG : LowerHemicontinuous G) (hcv : ∀ x, Convex ℝ (G x))
    (hne : ∀ x ∈ s, (G x).Nonempty) (hk : ∀ x ∈ s, IsCompact (closure (G x))) :
    HasLocalSelection (fun x ↦ thickening ε (G x)) s := by
  refine HasLocalSelection.of_compact_closure hs (fun x ↦ (hcv x).thickening _)
    hG hne hk fun y ↦ ⟨ball y ε, isOpen_ball, mem_ball_self hε, y, ?_⟩
  exact fun x z hz hd ↦ mem_thickening_iff.mpr ⟨z, hz, (dist_comm _ _).trans_lt hd⟩

/-- Continuous approximate selection that stays inside the given
pointwise open balls. -/
theorem hasLocalSelection_thickening_inter_ball (hs : IsClosed s) (hε : 0 < ε)
    (hG : LowerHemicontinuous G) (hcv : ∀ x, Convex ℝ (G x))
    (hne : ∀ x ∈ s, (G x).Nonempty) (hk : ∀ x ∈ s, IsCompact (closure (G x)))
    {r : X → ℝ} (hr : ∀ x, G x ⊆ ball 0 (r x)) :
    HasLocalSelection (fun x ↦ thickening ε (G x) ∩ ball 0 (r x)) s := by
  refine HasLocalSelection.of_compact_closure hs
    (fun x ↦ ((hcv x).thickening _).inter (convex_ball _ _)) hG hne hk fun y ↦ ?_
  obtain ⟨U, ho, hy, u, hu⟩ := exists_norm_controlled_label hε y
  refine ⟨U, ho, hy, u, fun x z hz hU ↦ ?_⟩
  exact ⟨mem_thickening_iff.mpr ⟨z, hz, (hu z hU).1⟩,
    mem_ball_zero_iff.mpr ((hu z hU).2.trans_lt (mem_ball_zero_iff.mp (hr x hz)))⟩

end TopologyByExample.Banach
