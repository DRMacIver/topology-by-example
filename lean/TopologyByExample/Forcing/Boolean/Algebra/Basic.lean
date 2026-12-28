/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.CategoryTheory.Category.Basic
public import Mathlib.Order.Hom.CompleteLattice
public import TopologyByExample.Forcing.Boolean.Subalgebra

/-!
# The category of forcing algebras

Completeness here is external. A fixed ground gives a concrete source
of arrows via the regular open functor. Morphisms preserve arbitrary
joins and meets and are injective, so every arrow is monic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open CategoryTheory

/-- A nontrivial complete Boolean algebra in the ambient universe. -/
structure ForcingAlgebra where
  /-- The type of truth values. -/
  carrier : Type u
  [complete : CompleteBooleanAlgebra carrier]
  [nontrivial : Nontrivial carrier]

namespace ForcingAlgebra

instance : CoeSort ForcingAlgebra (Type u) := ⟨carrier⟩

attribute [instance] complete nontrivial

/-- Bundle a complete Boolean algebra as a forcing algebra. -/
abbrev of (B : Type u) [CompleteBooleanAlgebra B] [Nontrivial B] : ForcingAlgebra := ⟨B⟩

/-- An embedding preserving all meets and joins. -/
structure Embedding (A B : ForcingAlgebra.{u}) where
  /-- Underlying complete Boolean homomorphism. -/
  hom : CompleteLatticeHom A B
  /-- A positive Boolean value stays positive. -/
  inj : Function.Injective hom

instance : Category.{u} ForcingAlgebra.{u} where
  Hom := Embedding
  id A := ⟨CompleteLatticeHom.id A, Function.injective_id⟩
  comp f g := ⟨g.hom.comp f.hom, g.inj.comp f.inj⟩

variable {A B C : ForcingAlgebra.{u}}

/-- Forget the injectivity proof. -/
abbrev hom (f : A ⟶ B) : CompleteLatticeHom A B := Embedding.hom f

theorem inj (f : A ⟶ B) : Function.Injective (hom f) := Embedding.inj f

@[ext]
theorem ext {f g : A ⟶ B} (h : ∀ a, hom f a = hom g a) : f = g := by
  obtain ⟨_, _⟩ := f
  obtain ⟨_, _⟩ := g
  congr 1
  exact CompleteLatticeHom.ext h

@[simp]
theorem id_apply (a : A) : hom (𝟙 A) a = a := rfl

@[simp]
theorem comp_apply (f : A ⟶ B) (g : B ⟶ C) (a : A) :
    hom (f ≫ g) a = hom g (hom f a) := rfl

instance (f : A ⟶ B) : Mono f where
  right_cancellation _ _ e := ext fun a => inj f (congrArg (fun k => hom k a) e)

end ForcingAlgebra

end TopologyByExample.Forcing
