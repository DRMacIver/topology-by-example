/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Algebra.Presentation
public import TopologyByExample.Forcing.Boolean.Algebra.SmallCompletion
public import TopologyByExample.Forcing.Boolean.Algebra.ConeRecovery
public import Mathlib.CategoryTheory.NatIso

/-!
# Functorial positive cones

An external algebra in the smaller universe can be coded over the
whole universe of sets. Completion of that presentation recovers the
original algebra by an isomorphism natural in all complete embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open CategoryTheory

namespace ForcingPoset

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- The same external regular opens, resized into the smaller universe. -/
def smallCompletion : ForcingPoset M ⥤ ForcingAlgebra.{u} where
  obj P := by
    letI := P.nontrivial_smallValues
    exact ForcingAlgebra.of P.SmallValues
  map f := ⟨CompleteEmbedding.smallValues f, CompleteEmbedding.smallValues_injective f⟩
  map_id P := by
    apply ForcingAlgebra.ext
    intro x
    exact DFunLike.congr_fun (CompleteEmbedding.smallValues_id P) x
  map_comp f g := by
    apply ForcingAlgebra.ext
    intro x
    exact DFunLike.congr_fun (CompleteEmbedding.smallValues_comp f g) x

end ForcingPoset

namespace ForcingAlgebra

open BooleanForcing ForcingPoset

/-- The coded positive cone, over the ambient universe. -/
def positive : ForcingAlgebra.{u} ⥤ ForcingPoset (Set.univ : Set ZFSet.{u}) where
  obj A := poset A
  map f := coneEmbedding (hom f) (inj f)
  map_id A := coneEmbedding_id A
  map_comp f g := coneEmbedding_comp (hom f) (inj f) (hom g) (inj g)

/-- Round trip through the positive cone and back to Boolean values. -/
def recover (A : ForcingAlgebra.{u}) : (positive ⋙ smallCompletion _).obj A ≅ A where
  hom := ⟨(smallIso A : CompleteLatticeHom (poset A).SmallValues A), (smallIso A).injective⟩
  inv := ⟨((smallIso A).symm : CompleteLatticeHom A (poset A).SmallValues),
    (smallIso A).symm.injective⟩
  hom_inv_id := ext fun x => (smallIso A).symm_apply_apply x
  inv_hom_id := ext fun x => (smallIso A).apply_symm_apply x

theorem recover_apply (A : ForcingAlgebra.{u}) (x : (poset A).SmallValues) :
    hom (recover A).hom x = smallIso A x := rfl

theorem roundtrip_apply {A B : ForcingAlgebra.{u}} (f : A ⟶ B)
    (x : (poset A).SmallValues) :
    hom ((positive ⋙ smallCompletion _).map f) x =
      (coneEmbedding (hom f) (inj f)).smallValues x := rfl

/-- Recover an algebra together with its embeddings. -/
def recovery : positive.{u} ⋙ smallCompletion _ ≅ 𝟭 _ :=
  NatIso.ofComponents recover fun {A B} f => by
    apply ext
    intro x
    rw [comp_apply, comp_apply]
    erw [recover_apply B, recover_apply A, roundtrip_apply f]
    dsimp only [Functor.id_map]
    exact coneEmbedding_smallValues (hom f) (inj f) x

end ForcingAlgebra

end TopologyByExample.Forcing
