/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.TriangleSpace
public import TopologyByExample.Theorems.CellLike.IntegralTest

/-!
# Each piece retracts from a product

Over a nonempty face the correction of triangle assignments
gives a simplicial retraction from the product of the face with
an integral cocycle classifier. This makes every point of the
piece good for the tower test.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace TriangleSpace

open ChainData

variable {P : Type} [PartialOrder P] [Fintype P] {s : Finset P} {o : P}

/-- Retain the flag and remember the cocycle without its constraints. -/
def into (s : Finset P) :
    (piece s : SSet.{0}) ⟶ (Flags.small s : SSet.{0}) ⊗ KTwo (Triangles P) where
  app _ := ↾fun x ↦ ((forget s).app _ x, data x.val)
  naturality _ _ _ := rfl

/-- Correct the cocycle to satisfy the support and boundary conditions. -/
def retract (hs : Flags.Face s) (ho : o ∈ s) :
    (Flags.small s : SSet.{0}) ⊗ KTwo (Triangles P) ⟶ (piece s : SSet.{0}) where
  app _ := ↾fun z ↦
    let x := Flags.list z.1.val
    let y := ChainData.correct s o x z.2
    have hi : Inside s x y := correct_inside ho z.1.property
    ⟨⟨(x, y), correct_fills, s, hs, hi⟩, hi⟩
  naturality _ _ _ := rfl

theorem into_retract (hs : Flags.Face s) (ho : o ∈ s) :
    into s ≫ retract hs ho = 𝟙 _ := by
  apply NatTrans.ext
  funext n
  apply ConcreteCategory.hom_ext
  intro x
  exact Subtype.ext (Subtype.ext (Prod.ext rfl (correct_eq (o := o) x.property (fills x.val))))

theorem point (hs : Flags.Face s) (ho : o ∈ s) :
    Nonempty (Simplex 0 ⟶ (piece s : SSet.{0})) := by
  let p := Flags.pt (⟨o, ho⟩ : s) ≫ (Flags.smallIso s).hom
  exact ⟨lift p (KTwo.pt _) ≫ retract hs ho⟩

variable {m : ℕ} (T : Adams.Tower m) (hm : 2 ≤ m)

include hm in
theorem good (hs : Flags.Face s) (ho : o ∈ s) (p : Simplex 0 ⟶ (piece s : SSet.{0})) :
    Good T.target p := by
  have hp := point_mono (p ≫ into s)
  apply Good.retract (e := p) (g := into s) _ _ (into_retract hs ho)
  apply (joint_product _ _).charts.good (T.triangle_power hm (KTwo.pt _)) (T.moves hm)
  exact hs.good ⟨o, ho⟩ T hm _

end TriangleSpace

end TopologyByExample.CellLike
