/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Condensed.Light.TopComparison

/-!
# The light condensed comparison on maps

Isomorphisms induced by maps of spaces can be detected on continuous maps from light
profinite spaces. In particular, for a continuous bijection it suffices to lift all such
maps along the inverse function.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open CategoryTheory Opposite

namespace TopologyByExample.CondensedTopology.Light

universe u

/-- Identify a point with its constant section over the one-point light profinite space. -/
noncomputable def pointEquiv (X : Type u) [TopologicalSpace X] :
    X ≃ (TopCat.of X).toLightCondSet.obj.obj (op (LightProfinite.of PUnit.{u + 1})) where
  toFun x := ContinuousMap.const _ x
  invFun f := f.toFun PUnit.unit
  left_inv _ := rfl
  right_inv _ := rfl

variable {Y X : Type u} [TopologicalSpace Y] [TopologicalSpace X]

/-- The section over the one-point light profinite space with value `x`. -/
noncomputable abbrev point (x : X) :
    (TopCat.of X).toLightCondSet.obj.obj (op (LightProfinite.of PUnit.{u + 1})) :=
  pointEquiv X x

/-- A map induces a light condensed isomorphism exactly when postcomposition is bijective
on continuous maps out of each light profinite space. -/
theorem isIso_iff (e : C(Y, X)) :
    IsIso (topCatToLightCondSet.map (TopCat.ofHom e)) ↔
      ∀ K : LightProfinite.{u}, Function.Bijective (fun f : C(K, Y) ↦ e.comp f) := by
  rw [← isIso_iff_of_reflects_iso _ (sheafToPresheaf _ _), NatTrans.isIso_iff_isIso_app,
    op_surjective.forall]
  apply forall_congr'
  intro K
  rw [isIso_iff_bijective]
  rfl

/-- The isomorphism furnished by bijectivity on light profinite tests. -/
noncomputable def iso (e : C(Y, X))
    (h : ∀ K : LightProfinite.{u}, Function.Bijective (fun f : C(K, Y) ↦ e.comp f)) :
    (TopCat.of Y).toLightCondSet ≅ (TopCat.of X).toLightCondSet :=
  @asIso _ _ _ _ (topCatToLightCondSet.map (TopCat.ofHom e)) ((isIso_iff e).mpr h)

/-- On a test space the forward morphism acts by postcomposition. -/
theorem iso_hom_app (e : C(Y, X))
    (h : ∀ K : LightProfinite.{u}, Function.Bijective (fun f : C(K, Y) ↦ e.comp f))
    (K : LightProfinite.{u}) (f : C(K, Y)) :
    (iso e h).hom.hom.app (op K) f = e.comp f :=
  rfl

variable (e : Y ≃ X) (he : Continuous e)
  (hlift : ∀ (K : LightProfinite.{u}) (f : C(K, X)), Continuous (e.symm ∘ f))

/-- A continuous bijection that lifts every light profinite probe induces an isomorphism. -/
noncomputable def isoOfLift :
    (TopCat.of Y).toLightCondSet ≅ (TopCat.of X).toLightCondSet :=
  iso ⟨e, he⟩ fun K ↦ by
    constructor
    · intro f g h
      exact ContinuousMap.ext fun k ↦ e.injective (DFunLike.congr_fun h k)
    · intro f
      exact ⟨⟨e.symm ∘ f, hlift K f⟩, ContinuousMap.ext fun k ↦ e.apply_symm_apply (f k)⟩

/-- The lifted isomorphism sends a test map to its composite with the given bijection. -/
theorem isoOfLift_hom_app (K : LightProfinite.{u}) (f : C(K, Y)) :
    (isoOfLift e he hlift).hom.hom.app (op K) f = (⟨e, he⟩ : C(Y, X)).comp f :=
  rfl

/-- Evaluation at the point sends the constant section at `y` to the one at `e y`. -/
theorem isoOfLift_hom_point (y : Y) :
    (isoOfLift e he hlift).hom.hom.app (op (LightProfinite.of PUnit.{u + 1}))
      (ContinuousMap.const _ y) = ContinuousMap.const _ (e y) :=
  rfl

/-- The inverse morphism acts on each probe by the continuous lift along the inverse
function, whether or not that function is continuous on the whole space. -/
theorem isoOfLift_inv_app (K : LightProfinite.{u}) (f : C(K, X)) :
    (isoOfLift e he hlift).inv.hom.app (op K) f = (⟨e.symm ∘ f, hlift K f⟩ : C(K, Y)) := by
  let i := ((sheafToPresheaf _ _).mapIso (isoOfLift e he hlift)).app (op K)
  apply ContinuousMap.ext
  intro k
  apply e.injective
  have h := congrArg (fun g : C(K, X) ↦ g k) (i.inv_hom_id_apply f)
  exact h.trans (e.apply_symm_apply (f k)).symm

/-- The inverse on points is the inverse of the original bijection. -/
theorem isoOfLift_inv_point (x : X) :
    (isoOfLift e he hlift).inv.hom.app (op (LightProfinite.of PUnit.{u + 1}))
      (ContinuousMap.const _ x) = ContinuousMap.const _ (e.symm x) :=
  isoOfLift_inv_app e he hlift _ _

end TopologyByExample.CondensedTopology.Light
