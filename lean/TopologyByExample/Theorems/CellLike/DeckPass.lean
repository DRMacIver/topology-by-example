/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.DeckCells
public import TopologyByExample.Theorems.CellLike.UnionPass

/-!
# Reduction of the subdivision test to standard simplices

A finite-dimensional object is exhausted by the corresponding
finite skeleton. Thus induction first covers the boundaries used
at the next stage, and finally an arbitrary simplicial set by
countable exhaustion.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Deck

variable {X Y Z : SSet.{0}} {n : ℕ}

/-- Isomorphic simplicial sets have isomorphic decorated subdivisions. -/
def mapIso (f : X ≅ Y) : Deck X ≅ Deck Y where
  hom := map f.hom
  inv := map f.inv
  hom_inv_id := by rw [map_comp, f.hom_inv_id]; rfl
  inv_hom_id := by rw [map_comp, f.inv_hom_id]; rfl

theorem top_skeleton (X : SSet.{0}) (n : ℕ) [X.HasDimensionLT n] :
    X.skeleton n = ⊤ := by
  rw [← top_le_iff, SSet.Subcomplex.le_iff_contains_nonDegenerate]
  intro m x _
  exact X.mem_skeleton x.val (X.dim_lt_of_nonDegenerate x n)

theorem of_skeleton [X.HasDimensionLT n] (h : Passes Z (last (X.skeleton n))) :
    Passes Z (last X) := by
  rw [top_skeleton] at h
  exact h.of_iso (mapIso (SSet.Subcomplex.topIso X).symm) (SSet.Subcomplex.topIso X).symm
    (natural _)

variable (hz : Moves Z) (hp : ∀ n, Passes Z (last (Simplex n)))

include hz hp

theorem skeleton (n : ℕ) (X : SSet.{0}) : Passes Z (last (X.skeleton n)) := by
  induction n generalizing X with
  | zero =>
    rw [X.skeleton_zero]
    exact Passes.of_empty (fun _ ↦ ⟨fun x ↦ x.property⟩)
  | succ n ih =>
    exact (aligned (skeletonLayer X n).attach).passes hz
      (of_skeleton (ih (SSet.boundary n))) (hp n) (ih X)

theorem passes (X : SSet.{0}) : Passes Z (last X) :=
  Passes.exhaustion (stages (baseStages X)) (baseStages X)
    (fun n ↦ last ((baseStages X).obj n)) (fun _ ↦ natural _) hz
    (fun n ↦ skeleton hz hp n X)

end Deck

end TopologyByExample.CellLike
