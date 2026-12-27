/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.PowerMaps

/-!
# Assigning both ends of a homotopy

Use the constant simplicial set on two points to prescribe
the values at the ends of a simplicial interval.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

/-- The discrete pair indexing the ends of the interval. -/
def TwoEnds : SSet.{0} where
  obj _ := Bool
  map _ := 𝟙 _
  map_id _ := rfl
  map_comp _ _ := rfl

namespace TwoEnds

variable {A X Y : SSet.{0}}

/-- Select the value assigned to an endpoint. -/
def side {α : Type} (b : Bool) (u v : α) : α := if b then v else u

/-- The endpoints of the simplicial interval. -/
def incl : TwoEnds ⟶ Simplex 1 where
  app k := ↾fun b ↦ SSet.stdSimplex.const 1 (side b 0 1) k
  naturality _ _ _ := rfl

instance : Mono incl := by
  rw [NatTrans.mono_iff_mono_app]
  rintro ⟨⟨n⟩⟩
  rw [mono_iff_injective]
  intro x y h
  have he := congrArg (fun t : Simplex 1 _⦋n⦌ ↦ t 0) h
  cases x <;> cases y
  · rfl
  · exact (zero_ne_one (α := Fin 2) he).elim
  · exact (one_ne_zero (α := Fin 2) he).elim
  · rfl

/-- Include one endpoint in a product. -/
def atEnd (b : Bool) (X : SSet.{0}) : X ⟶ TwoEnds ⊗ X where
  app _ := ↾fun x ↦ (b, x)
  naturality _ _ _ := rfl

/-- A map out of the disjoint pair. -/
def join (u v : X ⟶ Y) : TwoEnds ⊗ X ⟶ Y where
  app k := ↾fun x ↦ side x.1 (u.app k x.2) (v.app k x.2)
  naturality _ _ t := by
    apply ConcreteCategory.hom_ext
    rintro ⟨b, x⟩
    cases b
    · exact congr_hom (u.naturality t) x
    · exact congr_hom (v.naturality t) x

theorem ext {u v : TwoEnds ⊗ X ⟶ Y}
    (h₀ : atEnd false X ≫ u = atEnd false X ≫ v)
    (h₁ : atEnd true X ≫ u = atEnd true X ≫ v) : u = v := by
  apply NatTrans.ext
  funext n
  apply ConcreteCategory.hom_ext
  rintro ⟨b, x⟩
  cases b
  · exact congr_hom (NatTrans.congr_app h₀ n) x
  · exact congr_hom (NatTrans.congr_app h₁ n) x

theorem zero (u v : X ⟶ Y) : atEnd false X ≫ join u v = u := rfl

theorem one (u v : X ⟶ Y) : atEnd true X ≫ join u v = v := rfl

theorem from_zero (t : Simplex 1 ⊗ X ⟶ Y) :
    atEnd false X ≫ incl ▷ X ≫ t = along (0 : Fin 2) X ≫ t := rfl

theorem from_one (t : Simplex 1 ⊗ X ⟶ Y) :
    atEnd true X ≫ incl ▷ X ≫ t = along (1 : Fin 2) X ≫ t := rfl

theorem join_pre (f : A ⟶ X) (u v : X ⟶ Y) :
    TwoEnds ◁ f ≫ join u v = join (f ≫ u) (f ≫ v) :=
  ext rfl rfl

theorem join_post (u v : A ⟶ X) (f : X ⟶ Y) :
    join u v ≫ f = join (u ≫ f) (v ≫ f) :=
  ext rfl rfl

theorem join_self (u : X ⟶ Y) : join u u = snd _ _ ≫ u :=
  ext rfl rfl

end TwoEnds

end TopologyByExample.CellLike
