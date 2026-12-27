/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.PrismModels
public import TopologyByExample.Theorems.CellLike.Locality

/-!
# Homotopy invariance

Construct a natural prism operator for the simplicial interval. Naturality
keeps the primitive zero on any subspace on which the homotopy cochain
was zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X Y Z : SSet.{0}} {m p : ℕ}

/-- A copy of X over one vertex of a simplex. -/
def along (i : Fin (p + 1)) (X : SSet.{0}) : X ⟶ Simplex p ⊗ X where
  app n := ↾fun x ↦ (SSet.stdSimplex.const _ i n, x)
  naturality _ _ _ := rfl

theorem along_apply (i : Fin (p + 1)) (x : X _⦋m⦌) :
    (along i X).app _ x = (SSet.stdSimplex.const _ i _, x) := rfl

theorem along_snd (i : Fin (p + 1)) : along i X ≫ snd _ X = 𝟙 X := rfl

theorem along_map (i : Fin (p + 1)) (f : X ⟶ Y) :
    along i X ≫ Simplex p ◁ f = f ≫ along i Y := rfl

/-- The operation comparing the two ends of the interval. -/
def ends : Op (Prism.test 1) where
  app := pull (along (0 : Fin 2) _) + pull (along (1 : Fin 2) _)
  natural _ _ := rfl

theorem ends_reduced : ends.Reduced := by
  intro Y
  exact twice_zero (unitCo Y)

theorem ends_closed : ends.Closed := by
  intro Y t
  change d (pull _ t + pull _ t) = pull _ (d t) + pull _ (d t)
  rw [map_add, d_pull, d_pull]

/-- The prism operator. -/
def prism : Co (Simplex 1 ⊗ X) →ₗ[F] Co X := ends.primitive.app

theorem prism_pull (f : X ⟶ Y) (a : Co (Simplex 1 ⊗ Y)) :
    prism (pull (Simplex 1 ◁ f) a) = pull f (prism a) :=
  ends.primitive.natural f a

theorem prism_identity (a : Co (Simplex 1 ⊗ X)) :
    d (prism a) + prism (d a) =
      pull (along (0 : Fin 2) X) a + pull (along (1 : Fin 2) X) a :=
  ends.primitive_boundary ends_reduced ends_closed a

theorem d_prism {a : Co (Simplex 1 ⊗ X)} (ha : d a = 0) :
    d (prism a) = pull (along (0 : Fin 2) X) a + pull (along (1 : Fin 2) X) a := by
  simpa only [ha, map_zero, add_zero] using prism_identity a

theorem prism_zero (f : X ⟶ Y) {a : Co (Simplex 1 ⊗ Y)}
    (ha : pull (Simplex 1 ◁ f) a = 0) : pull f (prism a) = 0 := by
  rw [← prism_pull, ha, map_zero]

theorem prism_homotopy (f : Simplex 1 ⊗ X ⟶ Y) {a : Co Y} (ha : d a = 0) :
    d (prism (pull f a)) =
      pull (along (0 : Fin 2) X ≫ f) a + pull (along (1 : Fin 2) X ≫ f) a :=
  d_prism (by rw [d_pull, ha, map_zero])

theorem act_homotopy (f : Simplex 1 ⊗ X ⟶ Y) (x : H Y) :
    act (along (0 : Fin 2) X ≫ f) x = act (along (1 : Fin 2) X ≫ f) x := by
  apply eq_of_sum_zero
  rw [act_def, act_def, ← map_add, ← prism_homotopy f x.d_val, cl_d]

end TopologyByExample.CellLike
