/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Relative
public import Mathlib.AlgebraicTopology.SimplicialSet.Horn
public import Mathlib.AlgebraicTopology.SimplicialSet.Boundary

/-!
# Acyclicity relative to the initial horn

Contract the simplex onto its initial vertex, keeping the other coordinate
fixed. The contraction preserves each face through the initial vertex.
Consequently every relative cocycle on the product has a relative primitive,
also in the presence of an arbitrary subcomplex in the second factor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Cell

variable {X : SSet.{0}} {m n p : ℕ}

/-- The subcomplex consisting of the boundary in the first factor and
the specified subcomplex in the second factor. -/
abbrev wall (p : ℕ) (A : X.Subcomplex) := (SSet.boundary p).unionProd A

/-- The analogous subcomplex using the initial horn. -/
abbrev side (p : ℕ) (A : X.Subcomplex) := (SSet.horn (p + 1) 0).unionProd A

/-- During the contraction a vertex either moves to zero or stays fixed. -/
def move (t : Simplex 1 _⦋m⦌) (x : Simplex n _⦋m⦌) : Simplex n _⦋m⦌ := by
  refine SSet.stdSimplex.objMk ⟨fun i ↦ if t i = 0 then 0 else x i, ?_⟩
  intro i j hij
  dsimp only
  by_cases h : t i = 0
  · rw [ite_eq_left h]
    exact Fin.zero_le _
  · have hj : t j ≠ 0 := fun e ↦ h (le_antisymm
      ((SSet.stdSimplex.monotone_apply t hij).trans e.le) (Fin.zero_le _))
    rw [ite_eq_right h, ite_eq_right hj]
    exact SSet.stdSimplex.monotone_apply x hij

theorem move_apply (t : Simplex 1 _⦋m⦌) (x : Simplex n _⦋m⦌) (i : Fin (m + 1)) :
    move t x i = if t i = 0 then 0 else x i := rfl

/-- The homotopy from the constant first coordinate zero to the identity. -/
def sweep (n : ℕ) (X : SSet.{0}) :
    Simplex 1 ⊗ (Simplex n ⊗ X) ⟶ Simplex n ⊗ X where
  app _ := ↾fun z ↦ (move z.1 z.2.1, z.2.2)
  naturality _ _ _ := rfl

theorem sweep_apply (x : (Simplex 1 ⊗ (Simplex n ⊗ X)) _⦋m⦌) :
    (sweep n X).app _ x = (move x.1 x.2.1, x.2.2) := rfl

theorem sweep_zero (n : ℕ) (X : SSet.{0}) :
    along (0 : Fin 2) _ ≫ sweep n X = snd _ _ ≫ along (0 : Fin (n + 1)) X := rfl

theorem sweep_one (n : ℕ) (X : SSet.{0}) :
    along (1 : Fin 2) _ ≫ sweep n X = 𝟙 _ := by
  apply NatTrans.ext
  funext m
  apply ConcreteCategory.hom_ext
  intro z
  refine Prod.ext ?_ rfl
  apply SSet.stdSimplex.ext
  intro i
  exact ite_eq_right (t := (0 : Fin (n + 1))) (show (1 : Fin 2) ≠ 0 from one_ne_zero)

theorem move_side (t : Simplex 1 _⦋m⦌) (x : Simplex (p + 1) _⦋m⦌)
    (h : x ∈ (SSet.horn (p + 1) 0).obj _) :
    move t x ∈ (SSet.horn (p + 1) 0).obj _ := by
  rw [SSet.mem_horn_iff_notMem_range] at h ⊢
  obtain ⟨j, hj, he⟩ := h
  refine ⟨j, hj, ?_⟩
  rintro ⟨i, hi⟩
  rw [move_apply] at hi
  split at hi
  · exact hj hi.symm
  · exact he ⟨i, hi⟩

variable {A : X.Subcomplex} {a : Co (Simplex (p + 1) ⊗ X)}

theorem sweep_rel (h : Rel (side p A) a) :
    Rel ((side p A).preimage (snd (Simplex 1) _)) (pull (sweep _ X) a) := by
  refine rel_iff.mpr fun z hz ↦ rel_iff.mp h (z.map _) ?_
  change z.simplex.2 ∈ (side p A).obj _ at hz
  rw [side, SSet.Subcomplex.mem_unionProd_iff] at hz ⊢
  exact hz.imp_right (move_side _ _)

theorem side_vertex_zero (h : Rel (side p A) a) :
    pull (along (0 : Fin (p + 2)) X) a = 0 := by
  funext t
  refine rel_iff.mp h (t.map _) ?_
  rw [side, SSet.Subcomplex.mem_unionProd_iff]
  right
  rw [SSet.mem_horn_iff_notMem_range]
  refine ⟨1, one_ne_zero, ?_⟩
  rintro ⟨i, hi⟩
  exact zero_ne_one hi

theorem side_acyclic (h : Rel (side p A) a) (ha : d a = 0) :
    ∃ u, Rel (side p A) u ∧ d u = a := by
  refine ⟨_, (sweep_rel h).prism_rel, ?_⟩
  rw [prism_homotopy _ ha, sweep_zero, sweep_one, pull_comp, side_vertex_zero h,
    map_zero, zero_add, pull_id]

end Cell

end TopologyByExample.CellLike
