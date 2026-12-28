/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.CategoryTheory.IsConnected
public import Mathlib.CategoryTheory.Limits.HasLimits
public import TopologyByExample.Forcing.Boolean.Algebra.Basic
public import TopologyByExample.Forcing.Boolean.Subalgebra

/-!
# Connected limits of forcing algebras

A coherent tuple is determined by any one of its entries because
agreement travels in both directions along an embedding. This is
exactly what makes the coordinate projections arrows of the category.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

universe v w

open CategoryTheory CategoryTheory.Limits

namespace ForcingAlgebra

variable {J : Type v} [Category.{w} J] (F : J ⥤ ForcingAlgebra.{max u v})

/-- Coherent sections are closed under complements and arbitrary joins. -/
def sections : CompleteSubalgebra (∀ j, F.obj j) :=
  .ofSup {x | ∀ {i j} (f : i ⟶ j), hom (F.map f) (x i) = x j}
    (by
      intro x hx i j f
      change hom (F.map f) (x i)ᶜ = (x j)ᶜ
      rw [map_compl', hx f])
    (by
      intro s hs i j f
      rw [sSup_eq_iSup, iSup_apply, iSup_apply, map_iSup]
      exact iSup_congr fun x => by
        rw [iSup_apply, iSup_apply, map_iSup]
        exact iSup_congr fun h => hs h f)

theorem coherent (x : sections F) {i j} (f : i ⟶ j) :
    hom (F.map f) (x.val i) = x.val j := x.property f

variable [IsConnected J]

theorem section_ext (j : J) {x y : sections F} (h : x.val j = y.val j) : x = y := by
  apply Subtype.ext
  funext i
  have he := constant_of_preserves_morphisms (fun t => x.val t = y.val t)
    (fun _ _ f => propext (by
      rw [← coherent F x f, ← coherent F y f, (inj (F.map f)).eq_iff])) j i
  exact he.mp h

/-- Coherent tuples form a nontrivial forcing algebra. -/
abbrev sectionAlgebra : ForcingAlgebra.{max u v} := by
  letI : Nontrivial (∀ j, F.obj j) :=
    ⟨⊥, ⊤, fun h => bot_ne_top (α := F.obj (Classical.arbitrary J))
      (congrFun h (Classical.arbitrary J))⟩
  exact of (sections F)

/-- Evaluation at any one coordinate. -/
def projection (j : J) : sectionAlgebra F ⟶ F.obj j :=
  ⟨{ toFun := fun x => x.val j
     map_sSup' := fun s => by
       change (sections F).incl (sSup s) j = sSup ((fun x : sections F => x.val j) '' s)
       rw [map_sSup, sSup_image, sSup_image, iSup_apply]
       exact iSup_congr fun _ => iSup_apply
     map_sInf' := fun s => by
       change (sections F).incl (sInf s) j = sInf ((fun x : sections F => x.val j) '' s)
       rw [map_sInf, sInf_image, sInf_image, iInf_apply]
       exact iInf_congr fun _ => iInf_apply }, fun _ _ h => section_ext F j h⟩

/-- The limit cone with projections given by evaluation. -/
def sectionCone : Cone F where
  pt := sectionAlgebra F
  π :=
    { app := projection F
      naturality := fun _ _ f => ext fun x => (coherent F x f).symm }

/-- Map a cone point to the tuple of its images. -/
def intoSections (s : Cone F) : s.pt ⟶ sectionAlgebra F :=
  let e (x : s.pt) : sections F :=
    ⟨fun j => hom (s.π.app j) x, fun f =>
      congrArg (fun k => hom k x) (s.w f)⟩
  ⟨{ toFun := e
     map_sSup' := fun t => by
       apply (sections F).incl_injective
       funext j
       rw [map_sSup, Set.image_image, sSup_image, iSup_apply]
       change hom (s.π.app j) (sSup t) = _
       rw [map_sSup, sSup_image]
       exact iSup_congr fun _ => by rw [iSup_apply]; rfl
     map_sInf' := fun t => by
       apply (sections F).incl_injective
       funext j
       rw [map_sInf, Set.image_image, sInf_image, iInf_apply]
       change hom (s.π.app j) (sInf t) = _
       rw [map_sInf, sInf_image]
       exact iInf_congr fun _ => by rw [iInf_apply]; rfl },
    fun _ _ h => inj (s.π.app (Classical.arbitrary J))
      (congrArg (fun x : sections F => x.val (Classical.arbitrary J)) h)⟩

/-- Coherent tuples give the limit among complete embeddings. -/
def sectionConeIsLimit : IsLimit (sectionCone F) where
  lift := intoSections F
  fac _ _ := ext fun _ => rfl
  uniq _ _ h := (cancel_mono ((sectionCone F).π.app (Classical.arbitrary J))).mp
    ((h (Classical.arbitrary J)).trans (ext fun _ => rfl))

instance : HasLimitsOfShape J ForcingAlgebra.{max u v} where
  has_limit F := HasLimit.mk ⟨_, sectionConeIsLimit F⟩

end ForcingAlgebra

end TopologyByExample.Forcing
