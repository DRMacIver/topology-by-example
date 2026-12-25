/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Marked.Boolean
public import TopologyByExample.Forcing.Boolean.ChangeGround.Replay
public import TopologyByExample.Forcing.Boolean.ChangeGround.Naturality

/-!
# Changing the ground of a marked presentation

The old name codes survive the change of ground even if the
internal completion acquires additional regular opens.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Marked

open ZFSet

open CategoryTheory

variable {M N : CTM.{u}} (h : M.carrier ⊆ N.carrier)

/-- Keep the same objects and arrows over a larger transitive ground.
Each larger-ground generic is also generic over the original ground. -/
def over : Marked M ⥤ Marked N where
  obj X := {
    poset := X.poset.over h
    Label := X.Label
    name := X.name
    mem a := h (X.mem a)
    valid := X.valid }
  map f := Hom.ofEval (f.base.over h) (fun a => f.labels a) fun _ hg a =>
    f.eval (IsGeneric.ground (h := h) hg) a
  map_id _ := rfl
  map_comp _ _ := rfl

theorem recompletion_name (X : Marked M) (a : X.Label) :
    ((boolean M ⋙ over h).obj X).name a = ((over h ⋙ boolean N).obj X).name a := by
  change X.poset.booleanEmbedding.mapName (X.name a) =
    (X.poset.over h).booleanEmbedding.mapName (X.name a)
  rw [← X.poset.recompletion_unit h, CompleteEmbedding.mapName_comp,
    CompleteEmbedding.over_mapName, ForcingPoset.recompletion_mapName h
      (X.poset.booleanEmbedding.isName_mapName (X.valid a))]

/-- Completing before enlarging the ground admits a dense comparison
to completing afterwards. The names are literally unchanged. -/
def recompletion : boolean M ⋙ over h ⟶ over h ⋙ boolean N where
  app X := Hom.ofEval (X.poset.recompletion h) id fun G _ a => by
    change val ((X.poset.recompletion h).preimage G) (((boolean M ⋙ over h).obj X).name a) =
      val G (((over h ⋙ boolean N).obj X).name a)
    rw [← recompletion_name h X a]
    exact (ForcingPoset.recompletion_val h
      (X.poset.booleanEmbedding.isName_mapName (X.valid a)) G).symm
  naturality _ _ f := Hom.ext (f.base.recompletion_naturality h) rfl

theorem recompletion_dense (X : Marked M) :
    (Hom.base ((recompletion h).app X)).Dense := X.poset.recompletion_dense h

end TopologyByExample.Forcing.Marked
