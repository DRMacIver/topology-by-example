/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Coefficients
public import TopologyByExample.Theorems.CellLike.BundleDescent

/-!
# Bundles of edge classifiers

An exact coefficient sequence induces a simplicial bundle
on edge classifiers. A trivialization over a simplex takes a
chosen lift and translates it by the kernel variable.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Coefficients

variable {G H' L V W : Type} [AddCommGroup G] [AddCommGroup H'] [AddCommGroup L]
variable {i : G →+ H'} {q : H' →+ L} {p n : ℕ} (D : Coefficients i q)

/-- Product coordinates using an edge lift of a base simplex. -/
def edgeChart (x : KOne L _⦋p⦌) : Simplex p ⊗ KOne G ⟶ KOne H' where
  app _ := ↾fun a ↦ translate i ((D.edges 0 x).choose.read
    (SSet.stdSimplex.objEquiv a.1).toOrderHom) a.2
  naturality _ _ _ := rfl

theorem edge_over (x : KOne L _⦋p⦌) (a : (Simplex p ⊗ KOne G) _⦋n⦌) :
    (KOne.map q).app _ ((D.edgeChart x).app _ a) =
      (KOne L).map (SSet.stdSimplex.objEquiv a.1).op x := by
  let r := (SSet.stdSimplex.objEquiv a.1).toOrderHom
  exact (D.translate_over ((D.edges 0 x).choose.read r) a.2).trans
    (congrArg (fun b ↦ EdgeCycle.read b r) (D.edges 0 x).choose_spec)

/-- The exact sequence of edge classifiers is trivialized over each simplex. -/
def edgeBundle : Charts (KOne.map q) (KOne G) where
  chart x := D.edgeChart x.val
  over x := by
    apply NatTrans.ext
    funext n
    exact ConcreteCategory.hom_ext _ _ (D.edge_over x.val)
  fiber x a y h := by
    let r := (SSet.stdSimplex.objEquiv a).toOrderHom
    exact D.translate_bijective ((D.edges 0 x.val).choose.read r) y
      (h.trans (congrArg (fun b ↦ EdgeCycle.read b r) (D.edges 0 x.val).choose_spec).symm)

include D in
theorem edge_good {Z : SSet.{0}} (h : Moves Z) (hi : Good Z (KOne.pt G))
    (hq : Good Z (KOne.pt L)) (x : Simplex 0 ⟶ KOne H') : Good Z x := by
  have hx : Mono x := ⟨fun _ _ _ ↦ SSet.stdSimplex.ext₀⟩
  apply D.edgeBundle.good hi h
  rwa [KOne.unique (x ≫ KOne.map q)]

end Coefficients

end TopologyByExample.CellLike
