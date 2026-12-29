/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Paving
import Mathlib.Topology.MetricSpace.Isometry

/-!
# Cartesian products of finite cell structures

Concatenating coordinates identifies the product of two closed unit cubes
isometrically with the closed unit cube in the sum of the dimensions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open FixedPointIndex

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {d : X → ℕ} {e : Y → ℕ}

/-- The cell dimensions in a product. -/
def prodLevel (d : X → ℕ) (e : Y → ℕ) (z : X × Y) := d z.1 + e z.2

namespace Tile

/-- Split Euclidean coordinates into two blocks. -/
def blocks (m n : ℕ) : (Fin (m + n) → ℝ) ≃ᵢ (Fin m → ℝ) × (Fin n → ℝ) :=
  (Fin.appendIsometry m n).symm

theorem blocks_zero (m n : ℕ) : blocks m n 0 = (0, 0) := rfl

theorem blocks_ball (m n : ℕ) (x : Fin (m + n) → ℝ) :
    x ∈ ball 0 1 ↔ blocks m n x ∈ ball 0 1 ×ˢ ball 0 1 := by
  rw [ball_prod_same, ← blocks_zero, mem_ball, mem_ball, IsometryEquiv.dist_eq]

theorem blocks_closed (m n : ℕ) (x : Fin (m + n) → ℝ) :
    x ∈ closedBall 0 1 ↔ blocks m n x ∈ closedBall 0 1 ×ˢ closedBall 0 1 := by
  rw [closedBall_prod_same, ← blocks_zero, mem_closedBall, mem_closedBall, IsometryEquiv.dist_eq]

theorem blocks_sphere (m n : ℕ) (x : Fin (m + n) → ℝ) :
    x ∈ sphere 0 1 ↔ blocks m n x ∈
      sphere 0 1 ×ˢ closedBall 0 1 ∪ closedBall 0 1 ×ˢ sphere 0 1 := by
  rw [mem_sphere, ← (blocks m n).dist_eq x 0, ← mem_sphere, blocks_zero, sphere_prod]

variable (p : Tile d) (q : Tile e)

/-- Cartesian product of two cells. -/
def prod : Tile (prodLevel d e) where
  piece :=
    { dim := p.piece.dim + q.piece.dim
      disk := (p.piece.disk.prodMap q.piece.disk).comp
        (blocks p.piece.dim q.piece.dim).toHomeomorph.toContinuousMap
      unique := by
        intro x hx y hy he
        obtain ⟨hx₁, hx₂⟩ := (blocks_ball _ _ _).mp hx
        obtain ⟨hy₁, hy₂⟩ := (blocks_closed _ _ _).mp hy
        apply (blocks p.piece.dim q.piece.dim).injective
        exact Prod.ext (p.piece.unique _ hx₁ _ hy₁ (congrArg Prod.fst he))
          (q.piece.unique _ hx₂ _ hy₂ (congrArg Prod.snd he)) }
  level := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨hx₁, hx₂⟩ := (blocks_ball _ _ _).mp hx
    exact congrArg₂ Nat.add (p.level _ ⟨_, hx₁, rfl⟩) (q.level _ ⟨_, hx₂, rfl⟩)
  lower := by
    rintro _ ⟨x, hx, rfl⟩
    rcases (blocks_sphere _ _ _).mp hx with ⟨hx₁, hx₂⟩ | ⟨hx₁, hx₂⟩
    · exact Nat.add_lt_add_of_lt_of_le (p.lower _ ⟨_, hx₁, rfl⟩) (q.bound ⟨_, hx₂, rfl⟩)
    exact Nat.add_lt_add_of_le_of_lt (p.bound ⟨_, hx₁, rfl⟩) (q.lower _ ⟨_, hx₂, rfl⟩)

theorem prod_cell : (p.prod q).piece.cell = p.piece.cell ×ˢ q.piece.cell := by
  ext ⟨x, y⟩
  constructor
  · rintro ⟨t, ht, he⟩
    obtain ⟨h₁, h₂⟩ := (blocks_ball _ _ _).mp ht
    exact ⟨⟨_, h₁, congrArg Prod.fst he⟩, ⟨_, h₂, congrArg Prod.snd he⟩⟩
  rintro ⟨⟨u, hu, rfl⟩, ⟨v, hv, rfl⟩⟩
  obtain ⟨t, ht⟩ := (blocks p.piece.dim q.piece.dim).surjective (u, v)
  refine ⟨t, (blocks_ball _ _ _).mpr (by rw [ht]; exact ⟨hu, hv⟩), ?_⟩
  exact congrArg (p.piece.disk.prodMap q.piece.disk) ht


theorem prod_rim : (p.prod q).piece.rim ⊆ p.piece.rim ×ˢ q.piece.whole ∪
    p.piece.whole ×ˢ q.piece.rim := by
  rintro _ ⟨t, ht, rfl⟩
  rcases (blocks_sphere _ _ _).mp ht with h | h
  · exact .inl ⟨⟨_, h.1, rfl⟩, ⟨_, h.2, rfl⟩⟩
  exact .inr ⟨⟨_, h.1, rfl⟩, ⟨_, h.2, rfl⟩⟩

end Tile

theorem Paved.prod (hx : Paved d) (hy : Paved e) : Paved (prodLevel d e) := by
  obtain ⟨ι, hι, t, ht⟩ := hx
  obtain ⟨κ, hκ, u, hu⟩ := hy
  refine ⟨ι × κ, inferInstance, fun p ↦ (t p.1).prod (u p.2), fun z ↦ ?_⟩
  obtain ⟨i, hi, hi'⟩ := ht z.1
  obtain ⟨j, hj, hj'⟩ := hu z.2
  simp only [Tile.prod_cell, mem_prod]
  exact ⟨(i, j), ⟨hi, hj⟩, fun _ h ↦ Prod.ext (hi' _ h.1) (hj' _ h.2)⟩

end TopologyByExample.CWOctagon
