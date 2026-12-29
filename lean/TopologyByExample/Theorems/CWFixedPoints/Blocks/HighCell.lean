/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Blocks.SingleFiber
public import TopologyByExample.Theorems.FixedPointRadial
public import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# A high-dimensional cell in an ambient space

There is no regularity assumption on the boundary identifications.
The interior embeds, and the attaching sphere is connected and locally
path connected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

/-- A cell of dimension at least two, with its characteristic map extended
to the whole vector space. -/
structure HighCell (X : Type) [TopologicalSpace X] where
  /-- Dimension of the cell. -/
  dim : ℕ
  /-- The dimension bound. -/
  high : 2 ≤ dim
  /-- Characteristic map, used on the closed unit ball. -/
  disk : C((Fin dim → ℝ), X)
  /-- Injectivity on the interior. -/
  inj : InjOn disk (ball 0 1)
  /-- The boundary does not meet the image of the interior. -/
  off : Disjoint (disk '' ball 0 1) (disk '' sphere 0 1)

namespace HighCell

variable {X : Type} [TopologicalSpace X] (D : HighCell X)

/-- Coordinates of this cell. -/
abbrev V := Fin D.dim → ℝ

/-- Attaching sphere. -/
abbrev boundary := sphere (0 : D.V) 1

/-- Open cell. -/
def cell := D.disk '' ball 0 1

/-- Closed cell. -/
def whole := D.disk '' closedBall 0 1

/-- Attaching map. -/
def wall : C(D.boundary, X) := ⟨fun s ↦ D.disk s.val, by fun_prop⟩

/-- Interior chart. -/
def chart : C(D.V, X) := ⟨fun x ↦ D.disk (Homeomorph.unitBall x).val, by fun_prop⟩

theorem range_chart : range D.chart = D.cell := by
  ext x
  constructor
  · rintro ⟨z, rfl⟩
    exact ⟨_, (Homeomorph.unitBall z).property, rfl⟩
  rintro ⟨z, hz, rfl⟩
  exact ⟨Homeomorph.unitBall.symm ⟨z, hz⟩, by simp [chart]⟩

theorem range_wall : range D.wall = D.disk '' sphere 0 1 := by
  ext x
  constructor
  · rintro ⟨s, rfl⟩
    exact ⟨_, s.property, rfl⟩
  rintro ⟨s, hs, rfl⟩
  exact ⟨⟨s, hs⟩, rfl⟩

theorem whole_eq : D.whole = D.cell ∪ range D.wall := by
  rw [whole, ← ball_union_sphere, image_union, D.range_wall, cell]

theorem cell_subset : D.cell ⊆ D.whole := image_mono ball_subset_closedBall

theorem wall_subset : range D.wall ⊆ D.whole := by rw [D.whole_eq]; exact subset_union_right

theorem compact : IsCompact D.whole := (isCompact_closedBall _ _).image D.disk.continuous

theorem pathConnected : IsPathConnected D.whole :=
  (convex_closedBall (0 : D.V) (1 : ℝ)).isPathConnected
    ⟨0, mem_closedBall_self zero_le_one⟩ |>.image D.disk.continuous

theorem unique {x y : D.V} (hx : x ∈ ball 0 1) (hy : y ∈ closedBall 0 1)
    (h : D.disk y = D.disk x) : y = x := by
  rw [← ball_union_sphere] at hy
  rcases hy with hy | hy
  · exact D.inj hy hx h
  exact (disjoint_left.mp D.off (mem_image_of_mem _ hx) ⟨y, hy, h⟩).elim

theorem embedding [T2Space X] :
    IsEmbedding (fun x : ball (0 : D.V) 1 ↦ D.disk x.val) :=
  embedding_on_unique (isCompact_closedBall _ _) ball_subset_closedBall D.disk.continuous
    (fun _ hx _ hy ↦ D.unique hx hy)

theorem chart_embedding [T2Space X] : IsEmbedding D.chart :=
  D.embedding.comp Homeomorph.unitBall.isEmbedding

theorem boundary_connected : PathConnectedSpace D.boundary := by
  have h : 1 < Module.rank ℝ D.V := by
    rw [rank_fin_fun]
    exact_mod_cast D.high
  exact isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_sphere h _ zero_le_one)

theorem boundary_local : LocallyPathConnectedSpace D.boundary := by
  have : NeZero D.dim := ⟨by have := D.high; omega⟩
  let U := ({0} : Set D.V)ᶜ
  have : LocallyPathConnectedSpace U := isClosed_singleton.isOpen_compl.locallyPathConnectedSpace
  let p (x : U) := direction x.val
  let j (x : D.boundary) : U := ⟨x.val, norm_ne_zero_iff.mp
    ((mem_sphere_zero_iff_norm.mp x.property).trans_ne one_ne_zero)⟩
  have hp : Continuous p := continuous_iff_continuousAt.mpr fun x ↦
    (continuousAt_direction (show x.val ≠ 0 from x.property)).comp continuousAt_subtypeVal
  have hj : Continuous j := by unfold j; fun_prop
  have hi (x : D.boundary) : p (j x) = x := direction_unit x
  have hq : IsQuotientMap p := by
    refine isQuotientMap_iff_isClosed.mpr ⟨fun x ↦ ⟨j x, hi x⟩,
      fun S ↦ ⟨fun h ↦ h.preimage hp, fun h ↦ ?_⟩⟩
    have he : j ⁻¹' (p ⁻¹' S) = S := by ext x; simp [hi]
    exact he ▸ h.preimage hj
  exact hq.locallyPathConnectedSpace

end HighCell

end TopologyByExample.FixedPointIndex
