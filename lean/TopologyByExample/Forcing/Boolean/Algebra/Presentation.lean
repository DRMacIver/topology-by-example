/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Algebra.Basic
public import TopologyByExample.Forcing.Boolean.Embedding.Naturality
public import Mathlib.CategoryTheory.Functor.Category

/-!
# Presentations over a fixed ground

Use the actual graphs as arrows. Boolean completion as a forcing
order is an endofunctor. The external regular opens give a functor
into the category of complete Boolean algebras and embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open CategoryTheory

namespace ForcingPoset

variable (M : Set ZFSet.{u}) [TransitiveModel M]

instance : Category.{u + 1} (ForcingPoset M) where
  Hom := CompleteEmbedding
  id := CompleteEmbedding.id
  comp f g := CompleteEmbedding.comp g f
  id_comp f := CompleteEmbedding.comp_id f
  comp_id f := CompleteEmbedding.id_comp f
  assoc f g h := (CompleteEmbedding.comp_assoc g f h).symm

/-- Positive part of the completion computed inside the ground. -/
def booleanFunctor : ForcingPoset M ⥤ ForcingPoset M where
  obj := booleanPoset
  map := CompleteEmbedding.onPositive
  map_id := CompleteEmbedding.onPositive_id
  map_comp := CompleteEmbedding.onPositive_comp

/-- Dense map into the positive part, natural for all complete embeddings. -/
def booleanUnit : 𝟭 (ForcingPoset M) ⟶ booleanFunctor M where
  app := booleanEmbedding
  naturality := fun _ _ f => (CompleteEmbedding.naturality f).symm

/-- The external regular open algebra. -/
def regularOpen : ForcingPoset M ⥤ ForcingAlgebra.{u + 1} where
  obj P := by
    letI : Nonempty P.Conditionsᵒᵈ := ⟨P.cond _ P.one_mem_P⟩
    exact ForcingAlgebra.of P.Values
  map f := ⟨CompleteEmbedding.values f, CompleteEmbedding.values_injective f⟩
  map_id P := by
    apply ForcingAlgebra.ext
    intro x
    exact DFunLike.congr_fun (CompleteEmbedding.values_id P) x
  map_comp f g := by
    apply ForcingAlgebra.ext
    intro x
    exact DFunLike.congr_fun (CompleteEmbedding.values_comp f g) x

end ForcingPoset

end TopologyByExample.Forcing
