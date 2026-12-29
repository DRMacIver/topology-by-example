/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Tile
public import TopologyByExample.Theorems.FixedPointCubical.Freedom

/-!
# Viewing a square from one of its sides

An ordered choice of the two varying axes gives the two parallel
edges and two cross edges. The chosen side can be either parallel edge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Steps
open scoped Topology

variable {S O U V B : Set Pt} {a b x y : Pt} {h r t u : ℝ} {i j k : Axis}

namespace Tiling

variable (A : Tiling S h) {C : Set A.E} {e d : A.E} {f : A.F}

/-- The same-axis and cross-axis sides of a square. -/
structure Ruling (f : A.F) (i j : Axis) : Prop where
  axes : Tri f.val.1 i j
  low : A.s.onEdge (i, f.val.2) f.val
  high : A.s.onEdge (i, A.s j f.val.2) f.val
  left : A.s.onEdge (j, f.val.2) f.val
  right : A.s.onEdge (j, A.s i f.val.2) f.val

theorem ruling (he : A.s.onEdge e.val f.val) :
    ∃ j, A.Ruling f (A.axis e) j ∧
      (e.val.2 = f.val.2 ∨ e.val.2 = A.s j f.val.2) := by
  have h : A.Ruling f (nextAxis f.val.1) (prevAxis f.val.1) :=
    ⟨cyclic _, .inr (.inr (.inl rfl)), .inr (.inr (.inr rfl)), .inl rfl, .inr (.inl rfl)⟩
  have h' : A.Ruling f (prevAxis f.val.1) (nextAxis f.val.1) :=
    ⟨h.axes.flip, h.left, h.right, h.low, h.high⟩
  unfold axis
  rcases he with he | he | he | he <;> rw [he]
  · exact ⟨_, h', .inl rfl⟩
  · exact ⟨_, h', .inr rfl⟩
  · exact ⟨_, h, .inl rfl⟩
  exact ⟨_, h, .inr rfl⟩

/-- The lower corner of a marked square. -/
abbrev origin (f : A.F) : Pt := f.val.2.val

theorem face_mem (f : A.F) : A.origin f ∈ S :=
  A.carried.wall.here (e := plane f.val.1) f.property

theorem origin_step (f : A.F) (i) :
    (A.s i f.val.2).val = A.origin f + stride h i :=
  A.coord _ (A.face_mem f) i

theorem tile_inside (hr : A.Ruling f i j) (ht : t ∈ Ioo (0 : ℝ) 1)
    (hu : u ∈ Ioo (0 : ℝ) 1) : tile (A.origin f) h i j t u ∈ S := by
  have hd : dist f.val.2.val (tile (A.origin f) h i j t u) < h :=
    tile_lt _ hr.axes.jk A.pos ⟨ht.1.le, ht.2⟩ ⟨hu.1.le, hu.2⟩
  apply (A.carried.eval hd).mp
  change figure id S _ (dir (A.origin f) (tile (A.origin f) _ _ _ _ _))
  rw [tile_dir _ hr.axes A.pos ht.1 hu.1]
  exact f.property

theorem tile_away (hr : A.Ruling f i j) (ht : t ∈ Ioo (0 : ℝ) 1)
    (hu : u ∈ Ioo (0 : ℝ) 1) (d : A.E) : tile (A.origin f) h i j t u ∉ A.bar d := by
  rw [A.bar_eq]
  rintro ⟨r, -, he⟩
  exact tile_off f.val.2.property.2 (A.lattice _) hr.axes.jk A.pos ht hu _ r he.symm

end Tiling

end TopologyByExample.FixedPointIndex.Cubical
