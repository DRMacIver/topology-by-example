/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.IntegralRemainder
public import TopologyByExample.Theorems.CellLike.BundleDescent

/-!
# Passing from a quotient to a kernel classifier

The total space of chosen quotient primitives fibres over
the triangle classifier of the middle group with fibre
the edge classifier of the quotient group. It contains
the kernel classifier as a retract.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {G H' L V W : Type} [AddCommGroup G] [AddCommGroup H'] [AddCommGroup L]
variable {i : G →+ H'} {q : H' →+ L} {p : ℕ}

/-- Trivialize by taking the cone primitive over the original simplex. -/
def linkedChart (q : H' →+ L) (x : KTwo H' _⦋p⦌) : Simplex p ⊗ KOne L ⟶ WithPrimitive q where
  app _ := ↾fun a ↦ ((Linked.cone q 0 x).read
    (SSet.stdSimplex.objEquiv a.1).toOrderHom).translate a.2
  naturality _ _ _ := rfl

/-- The bundle of quotient primitives. -/
def primitiveBundle (q : H' →+ L) : Charts (forgetPrimitive q) (KOne L) where
  chart x := linkedChart q x.val
  over _ := rfl
  fiber x a y h :=
    Linked.unique ((Linked.cone q 0 x.val).read (SSet.stdSimplex.objEquiv a).toOrderHom) y h

namespace Coefficients

variable (D : Coefficients i q)

/-- Embed the kernel classifier. -/
def intoBundle : KTwo G ⟶ WithPrimitive q where
  app _ := ↾fun a ↦ D.embed a
  naturality _ _ _ := rfl

/-- Remove the lifted coboundary. -/
def outBundle : WithPrimitive q ⟶ KTwo G where
  app _ := ↾fun a ↦ D.extract a
  naturality n m u := by
    apply ConcreteCategory.hom_ext
    intro a
    exact D.read_extract (V := Vtx n) (W := Vtx m) a u.unop.toOrderHom

theorem bundle_retract : D.intoBundle ≫ D.outBundle = 𝟙 _ := by
  apply NatTrans.ext
  funext n
  apply ConcreteCategory.hom_ext
  intro a
  exact D.extract_embed (V := Vtx n) a

include D in
theorem triangle_good {Z : SSet.{0}} (h : Moves Z) (hi : Good Z (KOne.pt L))
    (hq : Good Z (KTwo.pt H')) (x : Simplex 0 ⟶ KTwo G) : Good Z x := by
  have hm : Mono (x ≫ D.intoBundle) := ⟨fun _ _ _ ↦ SSet.stdSimplex.ext₀⟩
  apply Good.retract (g := D.intoBundle) _ D.outBundle D.bundle_retract
  apply (primitiveBundle q).good hi h
  rwa [KTwo.unique ((x ≫ D.intoBundle) ≫ forgetPrimitive q)]

end Coefficients

end TopologyByExample.CellLike
