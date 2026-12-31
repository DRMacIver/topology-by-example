/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Assembly.Piece
public import TopologyByExample.Theorems.CWFixedPoints.Blocks.Skeleton
public import TopologyByExample.Theorems.CWFixedPoints.Blocks.HighCell

/-!
# Characteristic maps of vertices and edges

Reparametrize the one-dimensional disk from minus one to one by the
unit interval. The same conversion works in both directions, allowing
edge paths to be read from and written into cell structures.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

namespace Line

local notation "V" => Fin 1 → ℝ

/-- Change coordinates from the one-dimensional disk to the unit interval. -/
def coord : V ≃ₜ ℝ where
  toFun x := (x 0 + 1) / 2
  invFun t := fun _ ↦ 2 * t - 1
  left_inv x := by
    ext i
    rw [Fin.eq_zero i]
    dsimp
    ring
  right_inv t := by dsimp; ring
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

theorem norm (x : V) : ‖x‖ = |x 0| := by
  rw [← Real.norm_eq_abs]
  apply le_antisymm
  · exact (pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr fun i ↦ by rw [Fin.eq_zero i]
  exact norm_le_pi_norm x 0

theorem ball_iff (x : V) : x ∈ ball 0 1 ↔ coord x ∈ Ioo 0 1 := by
  rw [mem_ball_zero_iff, norm, abs_lt, mem_Ioo]
  change _ ↔ 0 < (x 0 + 1) / 2 ∧ (x 0 + 1) / 2 < 1
  constructor <;> rintro ⟨h, h'⟩ <;> constructor <;> linarith

theorem closed_iff (x : V) : x ∈ closedBall 0 1 ↔ coord x ∈ I := by
  rw [mem_closedBall_zero_iff, norm, abs_le]
  change _ ↔ 0 ≤ (x 0 + 1) / 2 ∧ (x 0 + 1) / 2 ≤ 1
  constructor <;> rintro ⟨h, h'⟩ <;> constructor <;> linarith

theorem sphere_iff (x : V) : x ∈ sphere 0 1 ↔ coord x = 0 ∨ coord x = 1 := by
  rw [mem_sphere_zero_iff_norm, norm, abs_eq (by norm_num : (0 : ℝ) ≤ 1)]
  change _ ↔ (x 0 + 1) / 2 = 0 ∨ (x 0 + 1) / 2 = 1
  constructor <;> rintro (h | h)
  · right; linarith
  · left; linarith
  · right; linarith
  left; linarith

theorem image_ball : coord '' ball 0 1 = Ioo 0 1 := by
  ext t
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact (ball_iff _).mp hx
  intro ht
  exact ⟨coord.symm t, (ball_iff _).mpr (by simpa using ht), coord.apply_symm_apply _⟩

theorem image_closed : coord '' closedBall 0 1 = I := by
  ext t
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact (closed_iff _).mp hx
  intro ht
  exact ⟨coord.symm t, (closed_iff _).mpr (by simpa using ht), coord.apply_symm_apply _⟩

end Line

namespace Piece

variable {X : Type} [TopologicalSpace X]

/-- One cell at a vertex. -/
def vertex (x : X) : Piece X :=
  ⟨0, ContinuousMap.const _ x, fun _ _ _ _ _ ↦ Subsingleton.elim _ _⟩

theorem vertex_cell (x : X) : (vertex x).cell = {x} := by
  ext y
  constructor
  · rintro ⟨v, -, rfl⟩
    rfl
  rintro (rfl : y = x)
  exact ⟨0, mem_ball_self zero_lt_one, rfl⟩

theorem vertex_whole (x : X) : (vertex x).whole = {x} := by
  ext y
  constructor
  · rintro ⟨v, -, rfl⟩
    rfl
  rintro (rfl : y = x)
  exact ⟨0, mem_closedBall_self zero_le_one, rfl⟩

theorem vertex_rim (x : X) : (vertex x).rim = ∅ := by
  apply eq_empty_of_forall_notMem
  rintro _ ⟨v, hv, -⟩
  have he : v = 0 := @Subsingleton.elim (Fin 0 → ℝ) _ _ _
  have hn := mem_sphere_zero_iff_norm.mp hv
  rw [he, norm_zero] at hn
  exact zero_ne_one hn

/-- One cell of the graph. -/
def line (G : Skeleton X) (e : G.E) : Piece X where
  dim := 1
  disk := (G.edge e).comp ⟨Line.coord, Line.coord.continuous⟩
  unique := fun _ hx _ hy he ↦ Line.coord.injective
    (G.unique ((Line.ball_iff _).mp hx) ((Line.closed_iff _).mp hy) he.symm).2.symm

theorem line_cell (G : Skeleton X) (e : G.E) :
    (line G e).cell = G.edge e '' Ioo 0 1 := by
  rw [← Line.image_ball, image_image]
  rfl

theorem line_whole (G : Skeleton X) (e : G.E) :
    (line G e).whole = G.edge e '' I := by
  rw [← Line.image_closed, image_image]
  rfl

theorem line_rim (G : Skeleton X) (e : G.E) : (line G e).rim ⊆ G.points := by
  rintro _ ⟨x, hx, rfl⟩
  change G.edge e (Line.coord x) ∈ G.points
  rcases (Line.sphere_iff _).mp hx with h | h
  · rw [h]; exact G.left e
  rw [h]; exact G.right e

/-- The characteristic map of a high cell. -/
def high (D : HighCell X) : Piece X :=
  ⟨D.dim, D.disk, fun _ hx _ hy ↦ D.unique hx hy⟩

end Piece

end TopologyByExample.FixedPointIndex
