/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ChainCorrection
public import TopologyByExample.Theorems.CellLike.FaceTest

/-!
# A simplicial resolution carrying triangle assignments

A simplex consists of an ordered list of vertices and a triangle
cocycle with prescribed boundaries. A single chain of the poset
must carry the whole list and all the triangle coefficients.
Intersections of the resulting pieces are given by intersections
of their carriers.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open ChainData

/-- The subcomplex of admissible triangle assignments. -/
def triangleLocus (P : Type) [PartialOrder P] [Fintype P] :
    (Flags P ⊗ KTwo (Triangles P)).Subcomplex where
  obj n := {z : (Vtx n →o P) × TriangleCycle (Triangles P) (Vtx n) |
    Fills z.1 z.2 ∧ ∃ s : Finset P, Flags.Face s ∧ Inside s z.1 z.2}
  map d z h := by
    obtain ⟨ha, s, hs, hi⟩ := h
    exact ⟨ha.read d.unop.toOrderHom, s, hs, hi.read d.unop.toOrderHom⟩

/-- The resolution of a finite order complex. -/
abbrev TriangleSpace (P : Type) [PartialOrder P] [Fintype P] : SSet.{0} :=
  (triangleLocus P : SSet.{0})

namespace TriangleSpace

variable {P : Type} [PartialOrder P] [Fintype P] {n : SimplexCategoryᵒᵖ}

/-- Forget the cocycle. -/
def proj (P : Type) [PartialOrder P] [Fintype P] : TriangleSpace P ⟶ Flags P :=
  (triangleLocus P).ι ≫ fst _ _

/-- The flag of an admissible simplex. -/
abbrev flag (x : (TriangleSpace P).obj n) : Vtx n →o P := x.val.1

/-- The triangle assignment of an admissible simplex. -/
abbrev data (x : (TriangleSpace P).obj n) : TriangleCycle (Triangles P) (Vtx n) := x.val.2

theorem fills (x : (TriangleSpace P).obj n) : Fills (flag x) (data x) := x.property.1

theorem carried (x : (TriangleSpace P).obj n) :
    ∃ s : Finset P, Flags.Face s ∧ Inside s (flag x) (data x) := x.property.2

/-- The subcomplex carried by s. -/
def piece (s : Finset P) : (TriangleSpace P).Subcomplex where
  obj _ := {x | Inside s (flag x) (data x)}
  map d _ h := h.read d.unop.toOrderHom

theorem piece_inf [DecidableEq P] (s t : Finset P) :
    piece (s ⊓ t) = piece s ⊓ piece t := by
  ext k x
  change Inside (s ∩ t) (flag x) (data x) ↔ Inside s _ _ ∧ Inside t _ _
  exact ⟨fun h ↦ ⟨h.mono Finset.inter_subset_left, h.mono Finset.inter_subset_right⟩,
    fun h ↦ h.1.inter h.2⟩

theorem piece_cover (P : Type) [PartialOrder P] [Fintype P] :
    (Flags.faces P).sup piece = ⊤ := by
  rw [← top_le_iff]
  intro k x _
  obtain ⟨s, hs, hi⟩ := carried x
  exact (Finset.le_sup (f := piece) (Flags.mem_faces.mpr hs)) k
    (show x ∈ (piece s).obj k from hi)

/-- Forget the cocycle over a specified carrier. -/
def forget (s : Finset P) : (piece s : SSet.{0}) ⟶ (Flags.small s : SSet.{0}) where
  app _ := ↾fun x ↦ ⟨flag x.val, x.property.vertices⟩
  naturality _ _ _ := rfl

theorem forget_ι (s : Finset P) :
    forget s ≫ (Flags.small s).ι = (piece s).ι ≫ proj P := rfl

end TriangleSpace

end TopologyByExample.CellLike
