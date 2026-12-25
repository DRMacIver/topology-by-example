/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Marked.Basic

/-!
# Retaining names and factoring marked arrows

After an embedding of the underlying posets, the literal translations
give a canonical family of names. Every subsequent arrow keeping
those marks is determined by its action on the original marks and its
underlying embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Marked

open ZFSet

open CategoryTheory

variable {M : CTM.{u}} (X : Marked M) {Q : ForcingPoset M.carrier}

/-- Reindex the marks. Choosing a subtype retains just a selected family. -/
def reindex {L : Type} [Finite L] (k : L → X.Label) : Marked M where
  poset := X.poset
  Label := L
  name := X.name ∘ k
  mem a := X.mem (k a)
  valid a := X.valid (k a)

/-- The reindexed family is identified with the selected old labels. -/
def selected {L : Type} [Finite L] (k : L → X.Label) : X.reindex k ⟶ X :=
  Hom.ofEval (CompleteEmbedding.id X.poset) k fun _ hg a =>
    Hom.eval (𝟙 X) hg (k a)

variable (i : CompleteEmbedding X.poset Q)

/-- Carry the selected objects to a new forcing by literal translation
of their names. -/
def push : Marked M where
  poset := Q
  Label := X.Label
  name := i.mapName ∘ X.name
  mem a := i.mapName_mem (X.mem a)
  valid a := i.isName_mapName (X.valid a)

/-- Keep all marks along any complete embedding. -/
def retain : X ⟶ X.push i :=
  Hom.ofEval i id fun _ _ a => (i.val_mapName (X.valid a)).symm

variable {X} {Y : Marked M} (f : X ⟶ Y) (j : CompleteEmbedding Q Y.poset)

/-- A factorization of the map on conditions lifts to the retained
marks without any new forcing arguments. -/
def factor (h : j.comp i = Hom.base f) : X.push i ⟶ Y :=
  Hom.ofEval j (fun a => f.labels a) fun G hg a => by
    change val (j.preimage G) (i.mapName (X.name a)) = _
    rw [i.val_mapName (X.valid a), ← CompleteEmbedding.preimage_comp, h]
    exact Hom.eval f hg a

theorem retain_factor (h : j.comp i = Hom.base f) : X.retain i ≫ factor i f j h = f :=
  Hom.ext h rfl

theorem factor_unique (h : j.comp i = Hom.base f) (g : X.push i ⟶ Y)
    (hb : Hom.base g = j) (hf : X.retain i ≫ g = f) : g = factor i f j h :=
  Hom.ext hb (congrArg (@Hom.labels M X Y) hf)

end TopologyByExample.Forcing.Marked
