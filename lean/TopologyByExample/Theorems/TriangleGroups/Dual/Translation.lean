/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Boundary
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.Algebra.Group.Conj

/-!
# Translations of the triangle complex

Left multiplication by an even word preserves all labels and the
orientations used in the boundary. A stabilizing element is conjugate
to a power of a rotation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

variable {t : Signature}

/-- Translate a vertex. -/
def tr₀ (d : t.D) (v : Vertex t) : Vertex t := ⟨v.index, d • v.chambers⟩

/-- Translate an edge. -/
def tr₁ (d : t.D) (e : Edge t) : Edge t := ⟨e.index, d * e.pos⟩

/-- Translate a chamber. -/
def tr₂ (d : t.D) (w : t.W) : t.W := d.val * w

@[simp] theorem tr₀_one (x : Vertex t) : tr₀ 1 x = x := by simp [tr₀]
@[simp] theorem tr₁_one (x : Edge t) : tr₁ 1 x = x := by simp [tr₁]
@[simp] theorem tr₂_one (x : t.W) : tr₂ 1 x = x := by simp [tr₂]

@[simp] theorem tr₀_mul (d e : t.D) (x) : tr₀ (d * e) x = tr₀ d (tr₀ e x) := by
  simp only [tr₀, mul_smul]
  rfl

@[simp] theorem tr₁_mul (d e : t.D) (x) : tr₁ (d * e) x = tr₁ d (tr₁ e x) := by
  simp only [tr₁, mul_assoc]

@[simp] theorem tr₂_mul (d e : t.D) (x) : tr₂ (d * e) x = tr₂ d (tr₂ e x) := by
  simp only [tr₂, Subgroup.coe_mul, mul_assoc]

theorem tr₀_vertex (d : t.D) (w : t.W) (i : Fin 3) :
    tr₀ d (vertex w i) = vertex (d.val * w) i := by
  rw [tr₀, vertex, vertex, pos_mul]
  rfl

theorem tr₁_edge (d : t.D) (w : t.W) (i : Fin 3) :
    tr₁ d (edge w i) = edge (d.val * w) i := by
  rw [tr₁, edge, edge, pos_mul]

theorem tr_d₁ (d : t.D) (x) : d₁ t (push (tr₁ d) x) = push (tr₀ d) (d₁ t x) := by
  have e : (d₁ t).comp (push (tr₁ d)) = (push (tr₀ d)).comp (d₁ t) := by
    apply on_atoms
    intro a
    induction a using edge_cases with
    | h w i =>
      simp only [LinearMap.comp_apply, push_atom, tr₁_edge, d₁_edge, map_sub, tr₀_vertex]
  exact DFunLike.congr_fun e x

theorem tr_d₂ (d : t.D) (x) : d₂ t (push (tr₂ d) x) = push (tr₁ d) (d₂ t x) := by
  have e : (d₂ t).comp (push (tr₂ d)) = (push (tr₁ d)).comp (d₂ t) := by
    apply on_atoms
    intro w
    simp only [LinearMap.comp_apply, push_atom, tr₂, d₂_atom, map_add, tr₁_edge]
  exact DFunLike.congr_fun e x

/-- A rotation or one of its conjugates. -/
def AtCorner (d : t.D) : Prop :=
  ∃ (i : Fin 3) (k : ℤ), IsConj ((t.rot i).val ^ k) d.val

theorem tr₀_fixed {d : t.D} {x : Vertex t} (h : tr₀ d x = x) : AtCorner d := by
  induction x using vertex_cases with
  | h w i =>
    rw [tr₀_vertex, ← Subgroup.coe_mul] at h
    obtain ⟨k, hk⟩ := vertex_eq.mp h.symm
    refine ⟨i, k, isConj_iff.mpr ⟨w.val, ?_⟩⟩
    change t.rot i ^ k = _ at hk
    rw [← Subgroup.coe_zpow, hk, Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_mul,
      mul_inv_cancel_left, mul_inv_cancel_right]

theorem tr₂_fixed {d : t.D} {x : t.W} (h : tr₂ d x = x) : AtCorner d := by
  have eq : d.val = 1 := mul_right_cancel (h.trans (one_mul x).symm)
  exact ⟨0, 0, by simp [eq]⟩

theorem tr₁_fixed {d : t.D} {x : Edge t} (h : tr₁ d x = x) : AtCorner d :=
  tr₂_fixed (x := x.pos.val) (congrArg (fun e ↦ e.pos.val) h)

end TopologyByExample.TriangleGroups.Dual
