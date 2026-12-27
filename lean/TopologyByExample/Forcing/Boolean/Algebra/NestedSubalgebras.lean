/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Algebra.ConeEmbedding
public import TopologyByExample.Forcing.Boolean.Subalgebra

/-!
# Inclusions of nested complete subalgebras

In a family of complete subalgebras the comparison maps are literally
inclusions. Taking the coded positive cones sends every inclusion triangle
to a commuting triangle of complete embeddings of forcing posets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteSubalgebra

open BooleanForcing

variable {B : Type u} [CompleteBooleanAlgebra B] {A D E : CompleteSubalgebra B}

/-- The complete Boolean embedding determined by an inclusion. -/
def inclusion (h : A ≤ D) : CompleteLatticeHom A D where
  toFun a := ⟨a.val, h a.property⟩
  map_sSup' S := by
    apply D.incl_injective
    change A.incl (sSup S) = D.incl (sSup _)
    rw [map_sSup, map_sSup, Set.image_image]
    rfl
  map_sInf' S := by
    apply D.incl_injective
    change A.incl (sInf S) = D.incl (sInf _)
    rw [map_sInf, map_sInf, Set.image_image]
    rfl

theorem inclusion_injective (h : A ≤ D) : Function.Injective (inclusion h) :=
  fun _ _ he ↦ A.incl_injective (congrArg D.incl he)

theorem incl_inclusion (h : A ≤ D) : D.incl.comp (inclusion h) = A.incl :=
  CompleteLatticeHom.ext fun _ ↦ rfl

theorem inclusion_comp (h : A ≤ D) (k : D ≤ E) :
    (inclusion k).comp (inclusion h) = inclusion (h.trans k) :=
  CompleteLatticeHom.ext fun _ ↦ rfl

variable [Nontrivial B]

/-- Embed the coded cone into that of the original algebra. -/
def toAmbient (A : CompleteSubalgebra B) : CompleteEmbedding (poset A) (poset B) :=
  coneEmbedding A.incl A.incl_injective

/-- Embed the coded cone into that of a larger subalgebra. -/
def toLarger (h : A ≤ D) : CompleteEmbedding (poset A) (poset D) :=
  coneEmbedding (inclusion h) (inclusion_injective h)

theorem toLarger_id (A : CompleteSubalgebra B) :
    toLarger (le_refl A) = CompleteEmbedding.id (poset A) := by
  apply CompleteEmbedding.ext
  intro p hp
  obtain ⟨a, rfl⟩ := exists_coneCode hp
  rw [toLarger, coneEmbedding_apply, CompleteEmbedding.id_apply hp]
  exact congrArg coneCode (val_injective rfl)

theorem toLarger_comp (h : A ≤ D) (k : D ≤ E) :
    (toLarger k).comp (toLarger h) = toLarger (h.trans k) := by
  apply CompleteEmbedding.ext
  intro p hp
  obtain ⟨a, rfl⟩ := exists_coneCode hp
  rw [CompleteEmbedding.comp_apply _ _ hp]
  unfold toLarger
  rw [coneEmbedding_apply, coneEmbedding_apply, coneEmbedding_apply]
  exact congrArg coneCode (val_injective rfl)

theorem toAmbient_comp (h : A ≤ D) : D.toAmbient.comp (toLarger h) = A.toAmbient := by
  apply CompleteEmbedding.ext
  intro p hp
  obtain ⟨a, rfl⟩ := exists_coneCode hp
  rw [CompleteEmbedding.comp_apply _ _ hp]
  unfold toAmbient toLarger
  rw [coneEmbedding_apply, coneEmbedding_apply, coneEmbedding_apply]
  exact congrArg coneCode (val_injective rfl)

end TopologyByExample.Forcing.CompleteSubalgebra
