/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPlane.Radial
public import Mathlib.Analysis.Normed.Module.RCLike.Real

/-!
# Disjoint square holes and their residual domain

Work with the maximum metric so that disks are axis-aligned squares. Holes are open
disks with pairwise disjoint closures lying strictly inside an outer square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPolygon

open Metric CarpetPlane

/-- A nondegenerate axis-aligned square. -/
structure Square where
  /-- Centre. -/
  c : P
  /-- Radius, half the side length. -/
  r : ℝ
  positive : 0 < r

namespace Square

variable (D : Square)

/-- The open square. -/
def hole : Set P := ball D.c D.r

/-- The closed square. -/
def disk : Set P := closedBall D.c D.r

/-- The boundary of the square. -/
def rim : Set P := sphere D.c D.r

theorem open_hole : IsOpen D.hole := isOpen_ball

theorem closed_disk : IsClosed D.disk := isClosed_closedBall

theorem compact_disk : IsCompact D.disk := isCompact_closedBall _ _

theorem compact_rim : IsCompact D.rim := isCompact_sphere _ _

theorem centre : D.c ∈ D.hole := mem_ball_self D.positive

theorem hole_subset : D.hole ⊆ D.disk := ball_subset_closedBall

theorem rim_subset : D.rim ⊆ D.disk := sphere_subset_closedBall

theorem closure_hole : closure D.hole = D.disk := closure_ball _ D.positive.ne'

theorem interior_disk : interior D.disk = D.hole := interior_closedBall _ D.positive.ne'

theorem disk_sdiff : D.disk \ D.hole = D.rim := closedBall_sdiff_ball

theorem frontier_hole : frontier D.hole = D.rim := frontier_ball _ D.positive.ne'

theorem frontier_disk : frontier D.disk = D.rim := frontier_closedBall _ D.positive.ne'

theorem diameter {x y : P} (hx : x ∈ D.disk) (hy : y ∈ D.disk) : dist x y ≤ 2 * D.r := by
  rw [two_mul]
  exact (dist_triangle x D.c y).trans (add_le_add hx ((dist_comm _ _).le.trans hy))

end Square

variable {W D E : Square} {I J : Set Square} {x : P}

/-- The domain obtained by deleting open square holes. -/
def domain (W : Square) (I : Set Square) : Set P :=
  {x | x ∈ W.disk ∧ ∀ D ∈ I, x ∉ D.hole}

theorem subset_disk : domain W I ⊆ W.disk := fun _ h ↦ h.1

theorem domain_anti (h : I ⊆ J) : domain W J ⊆ domain W I :=
  fun _ hx ↦ ⟨hx.1, fun _ hd ↦ hx.2 _ (h hd)⟩

theorem domain_empty (W : Square) : domain W ∅ = W.disk := by
  ext
  simp [domain]

theorem domain_insert (W D : Square) (I : Set Square) :
    domain W (insert D I) = domain W I \ D.hole := by
  ext
  simp only [domain, mem_ofPred_eq, forall_mem_insert, Set.mem_sdiff]
  tauto

theorem compact_domain (W : Square) (I : Set Square) : IsCompact (domain W I) := by
  have h : domain W I = W.disk \ ⋃ D ∈ I, D.hole := by
    ext
    simp [domain]
  rw [h]
  exact W.compact_disk.inter_right (isOpen_biUnion fun D _ ↦ D.open_hole).isClosed_compl

/-- A collection of open square holes with pairwise disjoint closures strictly
inside the outer square. -/
structure Configuration (W : Square) (I : Set Square) : Prop where
  /-- All hole closures lie inside the outer open square. -/
  nested : ∀ D ∈ I, D.disk ⊆ W.hole
  /-- Distinct closed squares are disjoint. -/
  disjoint : I.PairwiseDisjoint Square.disk

namespace Configuration

theorem empty (W : Square) : Configuration W ∅ :=
  ⟨by simp, Set.pairwiseDisjoint_empty⟩

variable (H : Configuration W I)

include H

theorem mono (h : J ⊆ I) : Configuration W J :=
  ⟨fun _ hd ↦ H.nested _ (h hd), H.disjoint.subset h⟩

theorem outer : W.rim ⊆ domain W I := by
  intro x hx
  have h := (show x ∈ W.disk \ W.hole by rwa [W.disk_sdiff])
  exact ⟨h.1, fun D hd hx' ↦ h.2 (H.nested _ hd (D.hole_subset hx'))⟩

theorem inner (hD : D ∈ I) : D.rim ⊆ domain W I := by
  intro x hx
  have h := (show x ∈ D.disk \ D.hole by rwa [D.disk_sdiff])
  refine ⟨W.hole_subset (H.nested D hD h.1), ?_⟩
  intro E hE hx'
  by_cases he : D = E
  · subst E
    exact h.2 hx'
  exact disjoint_left.mp (H.disjoint hD hE he) h.1 (E.hole_subset hx')

theorem reserved (hD : D ∈ I) (hj : J ⊆ I) (hne : D ∉ J) : D.disk ⊆ domain W J := by
  intro z hz
  refine ⟨W.hole_subset (H.nested D hD hz), ?_⟩
  intro E hE he
  have h : D ≠ E := fun h ↦ hne (h.symm ▸ hE)
  exact disjoint_left.mp (H.disjoint hD (hj hE) h) hz (E.hole_subset he)

end Configuration

end TopologyByExample.CarpetPolygon
