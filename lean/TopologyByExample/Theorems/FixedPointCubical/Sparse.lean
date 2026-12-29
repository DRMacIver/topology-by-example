/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.DenseSlice
public import TopologyByExample.Theorems.FixedPointCubical.Directions

/-!
# Sparse levels of a planar obstruction

A closed planar set with no relative interior admits a dense choice
of transverse levels where the entire slice has sparse projections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

/-- A compact subset of the horizontal plane with empty relative interior. -/
structure Sparse (D : Set Pt) : Prop where
  compact : IsCompact D
  plane : ∀ x ∈ D, x 2 = 0
  holes : ∀ x ∈ D, ∀ r > 0, ∃ y ∉ D, y 2 = 0 ∧ dist y x < r

namespace Sparse

variable (hD : Sparse D)
include hD

theorem projection (ht : Tri i j 2) :
    Dense ((fun x : Pt ↦ (x i, x j)) '' D)ᶜ := by
  refine Metric.dense_iff.mpr fun p r hr ↦ ?_
  by_cases hp : p ∈ (fun x : Pt ↦ (x i, x j)) '' D
  · obtain ⟨x, hx, rfl⟩ := hp
    obtain ⟨y, hy, hy', hd⟩ := hD.holes x hx r hr
    refine ⟨(y i, y j), ?_, ?_⟩
    · rw [mem_ball, Prod.dist_eq]
      exact (max_le (dist_le_pi_dist y x i) (dist_le_pi_dist y x j)).trans_lt hd
    · rintro ⟨z, hz, he⟩
      exact hy (ht.ext (congrArg Prod.fst he) (congrArg Prod.snd he)
        ((hD.plane z hz).trans hy'.symm) ▸ hz)
  exact ⟨p, mem_ball_self hr, hp⟩

theorem levels (ht : Tri i j 2) : Dense {t | Dust (D ∩ {x | x i = t})} := by
  let F (x : Pt) := (x i, x j)
  have hc : IsClosed (F '' D) :=
    (hD.compact.image (show Continuous F by unfold F; fun_prop)).isClosed
  apply (dense_sections hc.isOpen_compl (hD.projection ht)).mono
  intro t hh
  refine ⟨hD.compact.inter_right (isClosed_eq (continuous_apply _) continuous_const),
    fun k ↦ ?_⟩
  rcases ht.covers k with rfl | rfl | rfl
  · apply (dense_compl_singleton t).mono
    rintro r hr ⟨x, hx, rfl⟩
    exact hr hx.2
  · apply hh.mono
    rintro r hr ⟨x, hx, rfl⟩
    exact hr ⟨x, hx.1, Prod.ext hx.2 rfl⟩
  apply (dense_compl_singleton 0).mono
  rintro r hr ⟨x, hx, rfl⟩
  exact hr (hD.plane _ hx.1)

end Sparse

end TopologyByExample.FixedPointIndex.Cubical
