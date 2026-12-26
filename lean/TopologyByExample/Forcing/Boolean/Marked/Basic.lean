/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Algebra.Presentation
public import TopologyByExample.Forcing.Boolean.Name

/-!
# Marked forcing presentations over a countable ground

The carrier of a mark may be a single tree, a whole family, or any
other named set. An arrow keeps track of the objects by forcing
equality, without requiring the two codes to coincide.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFSet

open CategoryTheory

/-- A ground forcing with a finite labelled family of names. -/
structure Marked (M : CTM.{u}) where
  /-- Ground order. -/
  poset : ForcingPoset M.carrier
  /-- Labels for selected objects. -/
  Label : Type
  [finite : Finite Label]
  /-- A name over this forcing for each selected object. -/
  mark : Label → poset.Name

namespace Marked

attribute [instance] finite

variable {M : CTM.{u}} {X Y Z : Marked M} {G : Set ZFSet.{u}}

/-- Underlying name code, for use with the set-coded forcing relation. -/
def name (X : Marked M) (a : X.Label) : ZFSet.{u} := (X.mark a).code

theorem mem (X : Marked M) (a : X.Label) : X.name a ∈ M.carrier := (X.mark a).mem

theorem valid (X : Marked M) (a : X.Label) : IsName X.poset.P (X.name a) :=
  (X.mark a).isName

/-- A comparison retains each source label up to forced equality.
Additional labels are allowed in the target. -/
structure Hom (X Y : Marked M) where
  /-- Map on conditions. -/
  base : CompleteEmbedding X.poset Y.poset
  /-- The target label used for each source label. -/
  labels : X.Label → Y.Label
  /-- The target forces the corresponding names to denote the same set. -/
  forced : ∀ a, ForcesEq Y.poset Y.poset.one (base.mapName (X.name a)) (Y.name (labels a))

theorem forced_iff (i : CompleteEmbedding X.poset Y.poset) (a : X.Label) (b : Y.Label) :
    ForcesEq Y.poset Y.poset.one (i.mapName (X.name a)) (Y.name b) ↔
      ∀ G, IsGeneric Y.poset G → val (i.preimage G) (X.name a) = val G (Y.name b) := by
  rw [forcesEq_iff_forall_generic M _ Y.poset.one_mem_P
    (i.mapName_mem (X.mem a)) (Y.mem b) (i.isName_mapName (X.valid a)) (Y.valid b)]
  simp only [i.val_mapName (X.valid a)]
  exact ⟨fun h G hg => h G hg hg.one_mem, fun h G hg _ => h G hg⟩

theorem Hom.eval (f : Hom X Y) (hg : IsGeneric Y.poset G) (a : X.Label) :
    val (f.base.preimage G) (X.name a) = val G (Y.name (f.labels a)) :=
  (forced_iff f.base a (f.labels a)).mp (f.forced a) G hg

/-- Construct an arrow from evaluation in all target extensions. -/
def Hom.ofEval (i : CompleteEmbedding X.poset Y.poset) (k : X.Label → Y.Label)
    (h : ∀ G, IsGeneric Y.poset G → ∀ a, val (i.preimage G) (X.name a) = val G (Y.name (k a))) :
    Hom X Y :=
  ⟨i, k, fun a => (forced_iff i a (k a)).mpr fun G hg => h G hg a⟩

@[ext]
theorem Hom.ext {f g : Hom X Y} (hi : f.base = g.base) (hk : f.labels = g.labels) :
    f = g := by
  cases f
  cases g
  congr

/-- Compose the embeddings and the label maps. Both equalities are
tested using the same generic for the last forcing. -/
def Hom.comp (f : Hom X Y) (g : Hom Y Z) : Hom X Z :=
  ofEval (g.base.comp f.base) (g.labels ∘ f.labels) fun G hg a => by
    rw [CompleteEmbedding.preimage_comp]
    exact (f.eval (g.base.preimage_isGeneric hg) a).trans (g.eval hg _)

theorem Hom.eval_comp (f : Hom X Y) (g : Hom Y Z) (hg : IsGeneric Z.poset G) (a : X.Label) :
    val ((g.base.comp f.base).preimage G) (X.name a) = val G (Z.name (g.labels (f.labels a))) :=
  (f.comp g).eval hg a

instance : Category.{u + 1} (Marked M) where
  Hom := Hom
  id X := Hom.ofEval (CompleteEmbedding.id X.poset) id fun G _ a => by
    rw [← CompleteEmbedding.val_mapName _ (X.valid a), CompleteEmbedding.mapName_id (X.valid a)]
    rfl
  comp := Hom.comp
  id_comp f := Hom.ext (CompleteEmbedding.comp_id f.base) rfl
  comp_id f := Hom.ext (CompleteEmbedding.id_comp f.base) rfl
  assoc f g h := Hom.ext (CompleteEmbedding.comp_assoc g.base f.base h.base).symm rfl

/-- Discard the selected names, retaining the complete embeddings. -/
def forget (M : CTM.{u}) : Marked M ⥤ ForcingPoset M.carrier where
  obj := poset
  map := Hom.base

end Marked

end TopologyByExample.Forcing
