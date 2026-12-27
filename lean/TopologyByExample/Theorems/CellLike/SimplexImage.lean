/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Affine
public import TopologyByExample.Theorems.CellLike.Cells
public import TopologyByExample.Theorems.CellLike.EnumerateFace
public import TopologyByExample.Theorems.CellLike.EdgeMass

/-!
# Simplex images and their positive vertices

A strict tuple realizes its simplex injectively. Its image
consists of all probability vectors carried by its vertices.
The interior realizes precisely the vectors with all those
vertices positive.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord McCord.Realization

open Weights Flags

variable {P : Type} [PartialOrder P] [Fintype P] {n : ℕ} {a : Fin n →o P}
  {x : Weights P} {z : Geo n}

namespace Cells

theorem simplex_on (a : Fin n →o P) (z : Geo n) : On (vertices a) (affine a z) :=
  affine_on fun i _ ↦ mem_vertices.mpr ⟨i, rfl⟩

theorem simplex_mem (a : Fin n →o P) (z : Geo n) : affine a z ∈ Cells P n :=
  from_skel (face_vertices a) (affine_skel (fun i ↦ mem_vertices.mpr ⟨i, rfl⟩) z)

theorem simplex_boundary (a : Fin (n + 1) →o P) {z : Geo (n + 1)} (hz : Geo.Boundary z) :
    affine a z ∈ Cells P n :=
  from_skel (face_vertices a) (affine_boundary (fun i ↦ mem_vertices.mpr ⟨i, rfl⟩) hz)

omit [PartialOrder P] [Fintype P] in
theorem affine_at {a : Fin n → P} (ha : Injective a) (z : Geo n) (i : Fin n) :
    affine a z (a i) = z.weight i := by
  classical
  rw [affine, Finset.sum_eq_single i]
  · exact ite_eq_left rfl
  · exact fun j _ h ↦ ite_eq_right (fun e ↦ h (ha e))
  · simp

omit [Fintype P] in
theorem simplex_injective (ha : StrictMono a) : Injective (affine a) := by
  intro u v h
  apply Geo.ext
  intro i
  rw [← affine_at ha.injective u, ← affine_at ha.injective v, h]

theorem simplex_body (ha : StrictMono a) (hz : ¬Geo.Boundary z) :
    body (affine a z) = vertices a := by
  apply Finset.Subset.antisymm (simplex_on a z).body_subset
  intro p hp
  obtain ⟨i, rfl⟩ := mem_vertices.mp hp
  rw [mem_body, affine_at ha.injective]
  exact fun he ↦ hz ⟨i, he⟩

theorem simplex_range (ha : StrictMono a) (hx : On (vertices a) x) :
    ∃ z : Geo n, affine a z = x := by
  classical
  have hs : ∑ i, x (a i) = 1 := by
    have h := hx.mass_on
    rwa [vertices, Finset.sum_image ha.injective.injOn] at h
  let z := Geo.ofArray (fun i ↦ x (a i)) (fun _ ↦ hx.nonneg _) hs
  refine ⟨z, ?_⟩
  funext p
  by_cases h : p ∈ vertices a
  · obtain ⟨i, rfl⟩ := mem_vertices.mp h
    exact affine_at ha.injective z _
  · rw [(simplex_on a z).zero h, hx.zero h]

end Cells

end TopologyByExample.CellLike
