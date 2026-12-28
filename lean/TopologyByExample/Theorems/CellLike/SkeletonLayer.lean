/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CellLayer
public import TopologyByExample.Theorems.CellLike.Charts

/-!
# Layers of the skeletal filtration

Every new nondegenerate simplex attaches along its boundary,
and a charted simplicial bundle attaches its inverse image
along the product of that boundary with the fibre.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {E B X : SSet.{0}} {f : E ⟶ B} {p n : ℕ}

/-- The identity bundle with fibre a point. -/
def identityCharts (B : SSet.{0}) : Charts (𝟙 B) (Simplex 0) where
  chart x := fst _ _ ≫ SSet.yonedaEquiv.symm x.val
  over _ := rfl
  fiber x u y h := by
    refine ⟨SSet.stdSimplex.const 0 0 _, h.symm, fun t _ ↦ ?_⟩
    apply SSet.stdSimplex.ext
    exact fun _ ↦ @Subsingleton.elim (Fin 1) inferInstance _ _

theorem simplex_hits_layer (x : B _⦋n⦌) (h : x ∈ (B.skeleton (p + 1)).obj _) :
    x ∈ (B.skeleton p).obj _ ∨ ∃ (i : B.nonDegenerate p) (u : Simplex p _⦋n⦌),
      (SSet.yonedaEquiv.symm i.val).app _ u = x := by
  rw [B.skeleton_succ] at h
  rcases h with h | h
  · exact Or.inl h
  rw [Subfunctor.iSup_obj, Set.mem_iUnion] at h
  obtain ⟨i, hi⟩ := h
  obtain ⟨g, hg⟩ := (SSet.Subcomplex.mem_ofSimplex_obj_iff _ _).mp hi
  refine Or.inr ⟨i, SSet.stdSimplex.objEquiv.symm g, ?_⟩
  change B.map (SSet.stdSimplex.objEquiv.{0} (SSet.stdSimplex.objEquiv.symm g)).op i.val = x
  rwa [SSet.stdSimplex.objEquiv.apply_symm_apply]

theorem simplex_layer_boundary (x : B.nonDegenerate p) (u : Simplex p _⦋n⦌) :
    (SSet.yonedaEquiv.symm x.val).app _ u ∈ (B.skeleton p).obj _ ↔
      u ∈ (SSet.boundary p).obj _ :=
  (identityCharts B).skeleton_iff_boundary x (u, SSet.stdSimplex.const 0 0 _)

/-- The attachment of all base simplices of a prescribed dimension. -/
def skeletonLayer (B : SSet.{0}) (p : ℕ) :
    CellLayer (B.skeleton p) (B.skeleton (p + 1)) (SSet.boundary p).ι (B.nonDegenerate p) where
  le := B.skeleton.monotone (Nat.le_succ _)
  map i := SSet.yonedaEquiv.symm i.val
  inside i x := (B.skeleton _).map (SSet.stdSimplex.objEquiv x).op
    (B.mem_skeleton i.val (Nat.lt_succ_self _))
  cover := simplex_hits_layer
  boundary i x := by
    rw [simplex_layer_boundary]
    exact ⟨fun hx ↦ ⟨⟨x, hx⟩, rfl⟩, by rintro ⟨y, rfl⟩; exact y.property⟩
  unique i k x y hx he := by
    rename_i n
    let pt : Simplex 0 _⦋n⦌ := SSet.stdSimplex.const 0 0 _
    obtain ⟨e, h⟩ := (identityCharts B).chart_unique i k (x, pt) (y, pt)
      (fun h ↦ hx ((simplex_layer_boundary _ _).mpr h)) he
    exact ⟨e, congrArg Prod.fst h⟩

/-- Inverse image of the base skeleton. -/
abbrev overLayer (f : E ⟶ B) (p : ℕ) := (B.skeleton p).preimage f

/-- The product attachments over nondegenerate base simplices. -/
def Charts.layer (C : Charts f X) (p : ℕ) :
    CellLayer (overLayer f p) (overLayer f (p + 1))
      ((SSet.boundary p).ι ▷ X) (B.nonDegenerate p) where
  le _ _ h := B.skeleton.monotone (Nat.le_succ _) _ h
  map := C.chart
  inside i x := by
    change f.app _ ((C.chart i).app _ x) ∈ (B.skeleton (p + 1)).obj _
    rw [C.over_apply]
    exact (skeletonLayer B p).inside i x.1
  cover x h := by
    rcases simplex_hits_layer (f.app _ x) h with h' | ⟨i, y, he⟩
    · exact Or.inl h'
    obtain ⟨z, hz, _⟩ := C.fiber i y x he.symm
    exact Or.inr ⟨i, (y, z), hz⟩
  boundary i x := by
    change f.app _ ((C.chart i).app _ x) ∈ (B.skeleton p).obj _ ↔ _
    rw [C.skeleton_iff_boundary]
    exact ⟨fun hx ↦ ⟨(⟨x.1, hx⟩, x.2), rfl⟩, by rintro ⟨y, rfl⟩; exact y.1.property⟩
  unique i k x y hx := C.chart_unique i k x y
    (fun h ↦ hx ((C.skeleton_iff_boundary _ _).mpr h))

end TopologyByExample.CellLike
