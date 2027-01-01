/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.CategoryTheory.Filtered.Basic
public import TopologyByExample.Theorems.Condensed.QcqsSubobjects
import TopologyByExample.Theorems.Condensed.EpiDescent

/-!
# Quasiseparatedness from a filtered cover by qcqs subobjects

Pull a covering family back to a quasicompact source and choose a finite subcover.
Any upper bound of the corresponding subobjects contains the image of the original map.
Two such maps then factor through a single quasiseparated subobject, in which their
pullback can be computed.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory Limits

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

variable {X : CondensedSet.{u}} [IsFiltered (QcqsSubobject X)]
  {ι : Type (u + 1)} (S : ι → QcqsSubobject X)
  (h : JointlyEpi (Y := fun i ↦ (S i).val) (fun i ↦ (S i).val.arrow))

include h

/-- If the qcqs subobjects are filtered and cover the target, every map from a
quasicompact source factors through a qcqs subobject. -/
theorem exists_qcqs_factor_of_filtered_cover {Y : CondensedSet.{u}} (f : Y ⟶ X)
    (hY : Quasicompact Y) :
    ∃ (T : QcqsSubobject X) (a : Y ⟶ (T.val : CondensedSet.{u})), a ≫ T.val.arrow = f := by
  classical
  obtain ⟨s, hs⟩ := hY ι (fun i ↦ pullback f (S i).val.arrow) _ (h.pullback f)
  obtain ⟨T, hT⟩ := IsFiltered.sup_objs_exists (s.image S)
  have he : Epi (pullback.fst f T.val.arrow) := by
    refine ⟨fun a b hab ↦ hs a b fun i ↦ ?_⟩
    have hi : S i.val ≤ T := leOfHom (hT (Finset.mem_image_of_mem S i.property)).some
    let j := Subobject.ofLE (S i.val).val T.val hi
    let k := pullback.lift (pullback.fst f (S i.val).val.arrow)
      (pullback.snd f (S i.val).val.arrow ≫ j)
      (show _ ≫ f = _ ≫ T.val.arrow by
        rw [Category.assoc, Subobject.ofLE_arrow, pullback.condition])
    simpa only [k, ← Category.assoc, pullback.lift_fst] using congrArg (k ≫ ·) hab
  have := isIso_of_mono_of_epi (pullback.fst f T.val.arrow)
  refine ⟨T, inv (pullback.fst f T.val.arrow) ≫ pullback.snd f T.val.arrow, ?_⟩
  rw [Category.assoc, ← pullback.condition, IsIso.inv_hom_id_assoc]

/-- A condensed set is quasiseparated if its qcqs subobjects form a filtered
poset and a family of them is jointly epimorphic. -/
theorem quasiseparated_of_filtered_cover : Quasiseparated X := by
  intro Y Z f g hY hZ
  obtain ⟨A, a, ha⟩ := exists_qcqs_factor_of_filtered_cover S h f hY
  obtain ⟨B, b, hb⟩ := exists_qcqs_factor_of_filtered_cover S h g hZ
  obtain ⟨T, hA, hB⟩ := (IsFiltered.isDirectedOrder _).directed A B
  let i := a ≫ Subobject.ofLE A.val T.val hA
  let j := b ≫ Subobject.ofLE B.val T.val hB
  have hi : i ≫ T.val.arrow = f := by
    simp only [i, Category.assoc, Subobject.ofLE_arrow, ha]
  have hj : j ≫ T.val.arrow = g := by
    simp only [j, Category.assoc, Subobject.ofLE_arrow, hb]
  rw [← hi, ← hj]
  exact (T.property.2 i j hY hZ).of_iso
    (limit.isoLimitCone ⟨_, pullbackIsPullbackOfCompMono i j T.val.arrow⟩).symm

end TopologyByExample.CondensedTopology.Ordinary
