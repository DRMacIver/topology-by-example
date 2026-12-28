/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Tiling

/-!
# From a rectangular decomposition to its patches

Forgetting the rectangular coordinates gives the families used
to prepare intersections. At the endpoints of a one-dimensional
rectangle lie zero-dimensional rectangles of the decomposition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Tiling

variable {m : ℕ} {P : Tiling m} {A B C : Panel m} {x : V m}

/-- Closed faces in a prescribed dimension. -/
def patches (P : Tiling m) (k : ℕ) :=
  {D : Set (V m) | ∃ A ∈ P.faces, A.dim = k ∧ A.region = D}

theorem patches_finite (P : Tiling m) (k : ℕ) : (P.patches k).Finite := by
  apply (P.finite.image Panel.region).subset
  rintro _ ⟨A, ha, _, rfl⟩
  exact mem_image_of_mem _ ha

/-- The grid underlying a rectangular decomposition. -/
def grid (P : Tiling m) : Grid m where
  cell := P.patches
  finite := P.patches_finite
  dim := by
    rintro _ _ ⟨A, _, rfl, rfl⟩
    exact A.dim_le
  compact := by
    rintro _ _ ⟨A, _, _, rfl⟩
    exact A.region_compact
  bound := by
    rintro _ _ ⟨A, ha, _, rfl⟩
    exact fun _ hx ↦ P.bound ha hx
  flats := by
    rintro _ _ ⟨A, _, rfl, rfl⟩
    exact A.flats
  edge := by
    rintro _ ⟨A, ha, hd, rfl⟩
    obtain ⟨hne, hs⟩ := Panel.segment_of_dim_one hd
    exact ⟨_, _, hne, hs, bottom ha A.lo_mem (fun _ ↦ .inl rfl),
      bottom ha A.hi_mem (fun _ ↦ .inr rfl)⟩
  lower := by
    rintro k _ _ ⟨A, ha, hA, rfl⟩ ⟨B, hb, hB, rfl⟩ hn x hx hy
    obtain ⟨C, hc, hz⟩ := P.cover x (P.bound ha hx)
    refine ⟨C.dim, ?_, C.region, ⟨C, hc, rfl, rfl⟩, hz.1⟩
    by_contra! h
    have he := eq_of_le hc ha (P.touch hc ha hz hx) (hA.le.trans h)
    have hf := eq_of_le hc hb (P.touch hc hb hz hy) (hB.le.trans h)
    exact hn (congrArg Panel.region (he.symm.trans hf))

theorem patch (ha : A ∈ P.faces) : A.region ∈ P.grid.cell A.dim :=
  ⟨A, ha, rfl, rfl⟩

/-- A strict upper bound on the diameter of every face. -/
def Fine (P : Tiling m) (δ : ℝ) : Prop :=
  ∀ A ∈ P.faces, ∀ x ∈ A.region, ∀ y ∈ A.region, dist x y < δ

end Tiling

end TopologyByExample.FixedPointIndex.Sweep
