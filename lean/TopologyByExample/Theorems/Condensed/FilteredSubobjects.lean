/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.CategoryTheory.Filtered.Basic
public import Mathlib.CategoryTheory.Sites.Subsheaf
public import TopologyByExample.Theorems.Condensed.QcqsSubobjects
public import TopologyByExample.Theorems.Condensed.FiniteCovers

/-!
# Finite unions inside a quasiseparated condensed set

Take the image of the map from the coproduct of a finite family of qcqs subobjects.
The family covers this image, so it is quasicompact. If the ambient object is
quasiseparated then so is the image, giving an upper bound in the qcqs subobject poset.
The empty family gives nonemptiness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory Limits

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

variable {X : CondensedSet.{u}}

private theorem jointlyEpi_image {ι : Type (u + 1)} {Y : ι → CondensedSet.{u}}
    (f : ∀ i, Y i ⟶ X) :
    JointlyEpi (Y := Y) (fun i ↦ Sigma.ι Y i ≫ factorThruImage (Sigma.desc f)) := by
  intro Z a b h
  apply (cancel_epi (factorThruImage (Sigma.desc f))).mp
  apply Sigma.hom_ext
  intro i
  simpa only [Category.assoc] using h i

/-- A finite family of qcqs subobjects in a quasiseparated condensed set has a qcqs
upper bound, namely the image of the map from the coproduct. -/
theorem Quasiseparated.exists_qcqs_upper_bound (hX : Quasiseparated X)
    {ι : Type (u + 1)} [Finite ι] (S : ι → QcqsSubobject X) :
    ∃ T : QcqsSubobject X, ∀ i, S i ≤ T := by
  let Y (i : ι) : CondensedSet.{u} := (S i).val
  let f : ∀ i, Y i ⟶ X := fun i ↦ (S i).val.arrow
  have hc : Quasicompact (image (Sigma.desc f)) :=
    Quasicompact.of_finite_cover (jointlyEpi_image f) (fun i ↦ (S i).property.1)
  refine ⟨QcqsSubobject.mk (image.ι (Sigma.desc f)) hc (hX.of_mono (image.ι (Sigma.desc f))),
    fun i ↦ ?_⟩
  apply Subobject.le_mk_of_comm (X := (S i).val) (f := image.ι (Sigma.desc f))
    (Sigma.ι Y i ≫ factorThruImage (Sigma.desc f))
  rw [Category.assoc, image.fac, Sigma.ι_comp_desc]

/-- The poset of qcqs subobjects of any quasiseparated condensed set is filtered. -/
theorem Quasiseparated.isFiltered_qcqsSubobject (hX : Quasiseparated X) :
    IsFiltered (QcqsSubobject X) := by
  have : Nonempty (QcqsSubobject X) :=
    (hX.exists_qcqs_upper_bound (fun i : PEmpty.{u + 2} ↦ i.elim)).nonempty
  have : IsDirectedOrder (QcqsSubobject X) := by
    refine ⟨fun S T ↦ ?_⟩
    obtain ⟨U, hU⟩ := hX.exists_qcqs_upper_bound
      (fun i : ULift.{u + 1} Bool ↦ if i.down then T else S)
    exact ⟨U, hU ⟨false⟩, hU ⟨true⟩⟩
  infer_instance

end TopologyByExample.CondensedTopology.Ordinary
