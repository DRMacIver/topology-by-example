/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.TowerMaps

/-!
# The simplicial target of the test

Take the limit of the tower, degree by degree. Every
assignment is represented by a map to this target.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Adams.Tower

variable {m : ℕ} (T : Tower m) {X Y : SSet.{0}}

/-- Compatible choices of a simplex at each level. -/
def Threads (k : SimplexCategoryᵒᵖ) :=
  {v : ∀ i, (T.E i).obj k // ∀ i, (T.proj i).app k (v (i + 1)) = v i}

/-- The simplicial inverse limit. -/
def target : SSet.{0} where
  obj := T.Threads
  map f := ↾fun v ↦ ⟨fun i ↦ (T.E i).map f (v.val i), fun i ↦ by
    have e := congr_hom ((T.proj i).naturality f) (v.val (i + 1))
    change (T.proj i).app _ ((T.E (i + 1)).map f (v.val (i + 1))) =
      (T.E i).map f ((T.proj i).app _ (v.val (i + 1))) at e
    rwa [v.property] at e⟩
  map_id n := by
    apply ConcreteCategory.hom_ext
    intro x
    apply Subtype.ext
    funext i
    exact congr_hom ((T.E i).map_id n) (x.val i)
  map_comp f g := by
    apply ConcreteCategory.hom_ext
    intro x
    apply Subtype.ext
    funext i
    exact congr_hom ((T.E i).map_comp f g) (x.val i)

/-- Projection to one floor. -/
def atFloor (i : ℕ) : T.target ⟶ T.E i where
  app _ := ↾fun v ↦ v.val i
  naturality _ _ _ := rfl

theorem atFloor_proj (i : ℕ) : T.atFloor (i + 1) ≫ T.proj i = T.atFloor i := by
  apply NatTrans.ext
  funext n
  exact ConcreteCategory.hom_ext _ _ fun x ↦ x.property i

theorem target_ext {u v : X ⟶ T.target} (h : ∀ i, u ≫ T.atFloor i = v ≫ T.atFloor i) :
    u = v := by
  apply NatTrans.ext
  funext n
  apply ConcreteCategory.hom_ext
  intro x
  exact Subtype.ext (funext fun i ↦ congr_hom (NatTrans.congr_app (h i) n) x)

/-- The compatible assignment of the projections. -/
def canonical : T.Assignment T.target := ⟨T.atFloor, T.atFloor_proj⟩

variable {T}

/-- The map determined by a compatible assignment. -/
def Assignment.desc (a : T.Assignment X) : X ⟶ T.target where
  app n := ↾fun x ↦ ⟨fun i ↦ (a.atLevel i).app n x,
    fun i ↦ congr_hom (NatTrans.congr_app (a.compatible i) n) x⟩
  naturality _ _ t := ConcreteCategory.hom_ext _ _ fun x ↦
    Subtype.ext (funext fun i ↦ congr_hom ((a.atLevel i).naturality t) x)

theorem Assignment.desc_atFloor (a : T.Assignment X) (i : ℕ) :
    a.desc ≫ T.atFloor i = a.atLevel i := rfl

theorem Assignment.desc_pre (a : T.Assignment X) (f : Y ⟶ X) :
    (a.pre f).desc = f ≫ a.desc := rfl

theorem canonical_pre (f : X ⟶ T.target) : (T.canonical.pre f).desc = f :=
  T.target_ext fun _ ↦ rfl

theorem target_low [X.HasDimensionLT m] (u v : X ⟶ T.target) : u = v := by
  apply T.target_ext
  exact fun i ↦ T.unique_low i _ _

end Adams.Tower

end TopologyByExample.CellLike
