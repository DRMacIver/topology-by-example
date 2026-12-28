/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Algebra.Presentation
public import TopologyByExample.Forcing.Boolean.Reflector.Localization
public import Mathlib.CategoryTheory.Adjunction.Reflective
public import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory

/-!
# Internal completion is a reflection

Over an arbitrary transitive ground, complete the forcing order by
its internal positive regular opens. This gives the reflector onto
presentations orthogonal to every dense map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open CategoryTheory

namespace ForcingPoset

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- A presentation is local if restriction along dense maps into the domain
gives unique lifts. Equivalently, its own comparison arrow is invertible. -/
def localObjects : ObjectProperty (ForcingPoset M) := CompleteEmbedding.Local

/-- Complete a ground presentation and remember that the result is local. -/
def completionFunctor : ForcingPoset M ⥤ (localObjects M).FullSubcategory :=
  (localObjects M).lift (booleanFunctor M) CompleteEmbedding.local_booleanPoset

/-- Restriction along the unit is a natural bijection. -/
def completionAdjunction : completionFunctor M ⊣ (localObjects M).ι :=
  Adjunction.mkOfHomEquiv
    { homEquiv := fun P Q =>
        { toFun := fun f => CompleteEmbedding.comp f.hom P.booleanEmbedding
          invFun := fun g => ObjectProperty.homMk
            (CompleteEmbedding.descend g ((CompleteEmbedding.local_iff Q.obj).mp Q.property))
          left_inv := fun f => (localObjects M).hom_ext (CompleteEmbedding.descend_restrict f.hom _)
          right_inv := fun g => CompleteEmbedding.descend_comp_unit g _ }
      homEquiv_naturality_left_symm := fun f g =>
        (localObjects M).hom_ext (CompleteEmbedding.descend_precomp f g _)
      homEquiv_naturality_right := fun f g =>
        CompleteEmbedding.comp_assoc f.hom _ g.hom }

instance : Reflective (localObjects M).ι where
  L := completionFunctor M
  adj := completionAdjunction M

theorem completionAdjunction_unit (P : ForcingPoset M) :
    (completionAdjunction M).unit.app P = P.booleanEmbedding :=
  CompleteEmbedding.id_comp P.booleanEmbedding

theorem booleanFunctor_isIso_iff {P Q : ForcingPoset M} (i : CompleteEmbedding P Q) :
    CategoryTheory.IsIso ((booleanFunctor M).map i) ↔ i.RegularDense := by
  rw [← CompleteEmbedding.onPositive_isIso_iff]
  exact ⟨fun h => h.out, fun h => ⟨h⟩⟩

end ForcingPoset

end TopologyByExample.Forcing
