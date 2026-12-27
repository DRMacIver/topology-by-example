/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.SimplexImage

/-!
# Identifying the new points of a skeleton

A point outside the previous layer has exactly one presentation
as the image of a point of a strict simplex of the given size.
A point on the old layer is represented only by boundary points.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Flags Weights

namespace Cells

variable {P : Type} [PartialOrder P] [Fintype P] {n k : ℕ} {x : Weights P}

theorem present (hx : x ∈ Cells P k) (he : (body x).card = n) :
    ∃ a : Fin n →o P, StrictMono a ∧ vertices a = body x ∧ ∃ z, affine a z = x := by
  obtain ⟨a, ha, e⟩ := (face hx).enumerate he
  exact ⟨a, ha, e, simplex_range ha (e.symm ▸ body_on hx)⟩

theorem present_new (hx : x ∈ Cells P (n + 1)) (hn : x ∉ Cells P n) :
    ∃ a : Fin (n + 1) →o P, StrictMono a ∧ ∃ z, affine a z = x := by
  have h : n < (body x).card := lt_of_not_ge fun he ↦ hn (recognize.mpr ⟨face hx, he, body_on hx⟩)
  obtain ⟨a, ha, _, e⟩ := present hx (le_antisymm (card hx) h)
  exact ⟨a, ha, e⟩

theorem old_iff {a : Fin (n + 1) →o P} (ha : StrictMono a) {z : Geo (n + 1)} :
    affine a z ∈ Cells P n ↔ Geo.Boundary z := by
  refine ⟨fun h ↦ ?_, simplex_boundary a⟩
  by_contra hn
  have hc := card h
  rw [simplex_body ha hn, vertices_card ha] at hc
  exact Nat.not_succ_le_self _ hc

theorem presentation_eq {a b : Fin (n + 1) →o P} (ha : StrictMono a) (hb : StrictMono b)
    {z w : Geo (n + 1)} (e : affine a z = affine b w) (hn : affine a z ∉ Cells P n) :
    a = b ∧ z = w := by
  have he : vertices a ⊆ vertices b := by
    rw [← simplex_body ha (mt (old_iff ha).mpr hn), e]
    exact (simplex_on b w).body_subset
  have h := strict_unique ha hb he
  subst b
  exact ⟨rfl, simplex_injective ha e⟩

end Cells

end TopologyByExample.CellLike
