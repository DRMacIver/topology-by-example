/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Marked.Push

/-!
# Boolean completion of marked presentations

The underlying functor and unit are the ordinary completion and
dense comparison. On labels they act by the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Marked

open ZFSet

open CategoryTheory

variable (M : CTM.{u})

/-- The empty family recovers ordinary forcing orders. -/
def unmarked : ForcingPoset M.carrier ⥤ Marked M where
  obj P := {
    poset := P
    Label := Empty
    name := Empty.elim
    mem a := Empty.elim a
    valid a := Empty.elim a }
  map i := ⟨i, id, fun a => Empty.elim a⟩

theorem unmarked_forget : unmarked M ⋙ forget M = 𝟭 _ := rfl

/-- Positive Boolean completion retains every marked name. -/
def boolean : Marked M ⥤ Marked M where
  obj X := X.push X.poset.booleanEmbedding
  map {X Y} f := factor X.poset.booleanEmbedding (f ≫ Y.retain Y.poset.booleanEmbedding)
    f.base.onPositive f.base.naturality
  map_id X := Hom.ext (CompleteEmbedding.onPositive_id X.poset) rfl
  map_comp f g := Hom.ext (CompleteEmbedding.onPositive_comp f.base g.base) rfl

theorem boolean_forget :
    boolean M ⋙ forget M = forget M ⋙ ForcingPoset.booleanFunctor M.carrier := rfl

/-- A natural comparison into the completed presentation, with the
identity map on labels. -/
def unit : 𝟭 (Marked M) ⟶ boolean M where
  app X := X.retain X.poset.booleanEmbedding
  naturality X Y f := (retain_factor X.poset.booleanEmbedding
    (f ≫ Y.retain Y.poset.booleanEmbedding) _ f.base.naturality).symm

theorem unit_dense (X : Marked M) :
    (Hom.base ((unit M).app X)).Dense := X.poset.booleanEmbedding_dense

end TopologyByExample.Forcing.Marked
