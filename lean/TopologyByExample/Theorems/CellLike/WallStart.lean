/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.WallCover
public import TopologyByExample.Theorems.CellLike.AcyclicPairs
public import TopologyByExample.Theorems.CellLike.RelativeProduct

/-!
# The bottom wall and acyclic sides

A simplex of dimension zero adds no parameters. Each relative
horn inside a product with an acyclic second factor is acyclic.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Cell

variable {X : SSet.{0}} (A : X.Subcomplex)

/-- Projection from the wall for a parameter of dimension zero. -/
def projectWall : (wall 0 A : SSet.{0}) ⟶ (A : SSet.{0}) where
  app _ := ↾fun x ↦ ⟨x.val.2, by
    rcases x.property with h | h
    · exact h.2
    · have hx := h.1
      rw [SSet.boundary_zero] at hx
      exact (show False from hx).elim⟩
  naturality _ _ _ := rfl

/-- Inserting the unique parameter value. -/
def inWall : (A : SSet.{0}) ⟶ (wall 0 A : SSet.{0}) where
  app k := ↾fun x ↦ ⟨(SSet.stdSimplex.const 0 0 k, x.val),
    Or.inl ⟨Set.mem_univ _, x.property⟩⟩
  naturality _ _ _ := rfl

theorem projectWall_inWall : projectWall A ≫ inWall A = 𝟙 _ := by
  apply NatTrans.ext
  funext n
  apply ConcreteCategory.hom_ext
  intro x
  refine Subtype.ext (Prod.ext ?_ rfl)
  apply SSet.stdSimplex.ext
  intro i
  exact @Subsingleton.elim (Fin 1) inferInstance _ _

theorem wall_start (x : H (wall 0 A)) : act (projectWall A) (act (inWall A) x) = x := by
  rw [← act_comp, projectWall_inWall, act_id]

theorem side_has_point (p : ℕ) (z : Simplex 0 ⟶ X) :
    Nonempty (Simplex 0 ⟶ (side p A : SSet.{0})) := by
  refine ⟨SSet.yonedaEquiv.symm ⟨(SSet.stdSimplex.const _ 0 _, SSet.yonedaEquiv z), ?_⟩⟩
  rw [side, SSet.Subcomplex.mem_unionProd_iff]
  right
  rw [SSet.mem_horn_iff_notMem_range]
  refine ⟨1, one_ne_zero, ?_⟩
  rintro ⟨i, hi⟩
  exact zero_ne_one hi

theorem side_contracts (hx : Acyclic X) (p : ℕ) : Acyclic (side p A) :=
  (hx.simplex _).relative (side_has_point A p hx.point.some).some fun _ ↦ side_acyclic

end Cell

end TopologyByExample.CellLike
