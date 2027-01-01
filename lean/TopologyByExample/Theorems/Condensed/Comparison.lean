/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Condensed.TopCatAdjunction

/-!
# Testing isomorphisms of ordinary condensed sets

A continuous map induces an isomorphism precisely when it acts bijectively on maps
from every compact Hausdorff test space. The test spaces live in universe `u`,
both for Mathlib's functor on `TopCat.{u + 1}` and for its restriction to spaces
in `Type u` by lifting the target of each probe.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open CategoryTheory Opposite

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

/-- At the native sizes of Mathlib's functor, postcomposition on every compact Hausdorff
probe detects precisely the continuous maps that become isomorphisms. -/
theorem isIso_topCatToCondensedSet_map_iff {Y X : TopCat.{u + 1}} (e : Y ⟶ X) :
    IsIso (topCatToCondensedSet.map e) ↔
      ∀ K : CompHaus.{u}, Function.Bijective (fun f : C(K, Y) ↦ e.hom.comp f) := by
  rw [← isIso_iff_of_reflects_iso _ (sheafToPresheaf _ _), NatTrans.isIso_iff_isIso_app,
    op_surjective.forall]
  exact forall_congr' fun K ↦ isIso_iff_bijective _

variable (X : Type u) [TopologicalSpace X]

/-- The ordinary condensed set of a small space. The universe lift affects only the target
of each probe. -/
noncomputable abbrev obj : CondensedSet.{u} :=
  topCatToCondensedSet.obj (TopCat.of (ULift.{u + 1} X))

/-- A section over `K` is exactly a continuous map from `K` to the original small space. -/
noncomputable def sectionEquiv (K : CompHaus.{u}) : C(K, X) ≃ (obj X).obj.obj (op K) where
  toFun f := Homeomorph.ulift.symm.toContinuousMap.comp f
  invFun f := Homeomorph.ulift.toContinuousMap.comp f
  left_inv _ := rfl
  right_inv _ := rfl

/-- Compact generation of a small space transfers to its lift with the same test universe. -/
theorem uCompactlyGeneratedSpace_ulift [CompactlyGeneratedSpace X] :
    UCompactlyGeneratedSpace.{u} (ULift.{u + 1} X) := by
  apply uCompactlyGeneratedSpace_of_continuous_maps
  intro Z _ f h
  have h' : Continuous (f ∘ ULift.up) :=
    continuous_from_uCompactlyGeneratedSpace.{u} _ fun K g ↦ h K (sectionEquiv X K g)
  exact h'.comp continuous_uliftDown

/-- Identifying a point with the constant section on the one-point space. -/
noncomputable def pointEquiv : X ≃ (obj X).obj.obj (op (CompHaus.of PUnit.{u + 1})) :=
  Equiv.ulift.symm.trans
    (CondensedSet.topCatAdjunctionCounitEquiv (TopCat.of (ULift.{u + 1} X))).symm

variable {X} {Y : Type u} [TopologicalSpace Y]

/-- The section on the one-point space with value `x`. -/
noncomputable abbrev point (x : X) : (obj X).obj.obj (op (CompHaus.of PUnit.{u + 1})) :=
  pointEquiv X x

/-- The ordinary condensed map induced by a continuous map between small spaces. -/
noncomputable def map (e : C(Y, X)) : obj Y ⟶ obj X :=
  topCatToCondensedSet.map (TopCat.ofHom
    (Homeomorph.ulift.symm.toContinuousMap.comp (e.comp Homeomorph.ulift.toContinuousMap)))

/-- Under the section identifications, the map acts by postcomposition. -/
theorem map_sectionEquiv (e : C(Y, X)) (K : CompHaus.{u}) (f : C(K, Y)) :
    (map e).hom.app (op K) (sectionEquiv Y K f) = sectionEquiv X K (e.comp f) :=
  rfl

/-- Evaluation on the one-point space recovers the given map. -/
theorem map_point (e : C(Y, X)) (y : Y) :
    (map e).hom.app _ (point y) = point (e y) :=
  rfl

/-- The comparison for small spaces tests only compact Hausdorff spaces in their universe. -/
theorem isIso_map_iff (e : C(Y, X)) :
    IsIso (map e) ↔ ∀ (K : Type u) [TopologicalSpace K] [CompactSpace K] [T2Space K],
      Function.Bijective (fun f : C(K, Y) ↦ e.comp f) := by
  have aux (K : CompHaus.{u}) :
      Function.Bijective ((map e).hom.app (op K)) ↔
        Function.Bijective (fun f : C(K, Y) ↦ e.comp f) :=
    (Function.Bijective.of_comp_iff _ (sectionEquiv Y K).bijective).symm.trans
      ((sectionEquiv X K).bijective.of_comp_iff' (fun f : C(K, Y) ↦ e.comp f))
  unfold map
  rw [isIso_topCatToCondensedSet_map_iff]
  exact ⟨fun h K _ _ _ ↦ (aux (CompHaus.of K)).mp (h (CompHaus.of K)),
    fun h K ↦ (aux K).mpr (h K)⟩

variable (e : Y ≃ X) (he : Continuous e)
  (hlift : ∀ (K : Type u) [TopologicalSpace K] [CompactSpace K] [T2Space K]
    (f : C(K, X)), Continuous (e.symm ∘ f))

/-- The isomorphism from a continuous bijection whose inverse lifts compact Hausdorff probes. -/
noncomputable def isoOfLift : obj Y ≅ obj X := by
  let m : C(Y, X) := ⟨e, he⟩
  have : IsIso (map m) := by
    apply (isIso_map_iff m).mpr
    intro K _ _ _
    refine ⟨fun f g h ↦ ContinuousMap.ext fun k ↦ e.injective ?_, fun f ↦ ?_⟩
    · exact DFunLike.congr_fun h k
    · exact ⟨⟨e.symm ∘ f, hlift K f⟩, ContinuousMap.ext fun k ↦ e.apply_symm_apply (f k)⟩
  exact asIso (map m)

/-- The forward map of the comparison isomorphism induces the specified bijection on points. -/
theorem isoOfLift_hom_point (y : Y) :
    (isoOfLift e he hlift).hom.hom.app _ (point y) = point (e y) :=
  rfl

/-- The comparison isomorphism is induced by the original continuous map. -/
theorem isoOfLift_hom :
    (isoOfLift e he hlift).hom = map ⟨e, he⟩ :=
  rfl

/-- On points the inverse is the inverse of the original bijection, even if that inverse is
discontinuous. -/
theorem isoOfLift_inv_point (x : X) :
    (isoOfLift e he hlift).inv.hom.app _ (point x) = point (e.symm x) := by
  have h := isoOfLift_hom_point e he hlift (e.symm x)
  rw [e.apply_symm_apply] at h
  rw [← h]
  exact congrArg (fun f : obj Y ⟶ obj Y ↦ f.hom.app _ (point (e.symm x)))
    (isoOfLift e he hlift).hom_inv_id

end TopologyByExample.CondensedTopology.Ordinary
