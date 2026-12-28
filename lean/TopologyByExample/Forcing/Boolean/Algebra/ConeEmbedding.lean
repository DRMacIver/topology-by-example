/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Ambient.Ordinals
public import TopologyByExample.Forcing.Boolean.Embedding.Composition
public import TopologyByExample.Forcing.Boolean.Poset
public import TopologyByExample.Forcing.Boolean.Retraction

/-!
# From a complete Boolean embedding to an embedding of coded positive cones

Incompatibility of positive conditions is a zero meet. For a reduction of
a target condition take its projection under the left adjoint. The result
is a genuine graph in the ambient set universe, so it can subsequently be
collapsed along an elementary submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open OrderDual

namespace TopologyByExample.Forcing.BooleanForcing

variable {A B C : Type u} [CompleteBooleanAlgebra A] [CompleteBooleanAlgebra B]
  [CompleteBooleanAlgebra C] [Nontrivial A] [Nontrivial B] [Nontrivial C]

/-- The code of a positive condition, in the forcing order. -/
def coneCode (a : Positive A) : ZFSet.{u} := preorderCode (toDual a)

theorem coneCode_mem (a : Positive A) : coneCode a ∈ (poset A).P :=
  preorderCode_mem_preorderConditions _

theorem exists_coneCode {p} (hp : p ∈ (poset A).P) : ∃ a : Positive A, coneCode a = p :=
  mem_preorderConditions.mp hp

theorem coneCode_le {a b : Positive A} :
    (poset A).Le (coneCode a) (coneCode b) ↔ val a ≤ val b :=
  univPosetOfPreorder_le_iff

theorem coneCode_compat {a b : Positive A} :
    (poset A).Compat (coneCode a) (coneCode b) ↔ val a ⊓ val b ≠ ⊥ := by
  rw [coneCode, coneCode, poset, univPosetOfPreorder_compat_iff]
  constructor
  · rintro ⟨c, hca, hcb⟩ he
    exact val_ne_bot (ofDual c) (bot_unique ((le_inf hca hcb).trans he.le))
  · intro h
    exact ⟨toDual (⟨_, h⟩ : Positive A), inf_le_left, inf_le_right⟩

variable (f : CompleteLatticeHom A B) (hf : Function.Injective f)

/-- Action of a complete embedding on positive elements. -/
def onCone (a : Positive A) : Positive B :=
  ⟨f (val a), fun h ↦ val_ne_bot a (hf (h.trans (map_bot f).symm))⟩

theorem onCone_top : onCone f hf ⊤ = ⊤ := val_injective (map_top f)

/-- The map on conditions of the coded posets. -/
def coneFunction (p : (poset A).P) : ZFSet.{u} :=
  coneCode (onCone f hf (ofDual ((codeIso (Positive A)ᵒᵈ).symm p)))

omit [Nontrivial B] in
theorem coneFunction_code (a : Positive A) :
    coneFunction f hf ⟨_, coneCode_mem a⟩ = coneCode (onCone f hf a) := by
  unfold coneFunction
  change coneCode (onCone f hf (ofDual ((codeIso (Positive A)ᵒᵈ).symm
    (codeIso (Positive A)ᵒᵈ (toDual a))))) = _
  rw [OrderIso.symm_apply_apply]
  rfl

omit [Nontrivial B] in
theorem coneFunction_apply (a : Positive A) :
    apply (funGraph _ (coneFunction f hf)) (coneCode a) = coneCode (onCone f hf a) :=
  (apply_funGraph _ (coneCode_mem a)).trans (coneFunction_code f hf a)

/-- A complete embedding of coded positive cones. -/
def coneEmbedding : CompleteEmbedding (poset A) (poset B) where
  fn := funGraph _ (coneFunction f hf)
  fn_mem := Set.mem_univ _
  isFunc := isFunc_funGraph (fun _ ↦ coneCode_mem _)
  map_one := (coneFunction_apply f hf ⊤).trans (congrArg coneCode (onCone_top f hf))
  mono := by
    intro p hp q hq h
    obtain ⟨a, rfl⟩ := exists_coneCode hp
    obtain ⟨b, rfl⟩ := exists_coneCode hq
    rw [coneFunction_apply, coneFunction_apply, coneCode_le]
    exact OrderHomClass.mono f (coneCode_le.mp h)
  incompat := by
    intro p hp q hq h hc
    obtain ⟨a, rfl⟩ := exists_coneCode hp
    obtain ⟨b, rfl⟩ := exists_coneCode hq
    rw [coneFunction_apply, coneFunction_apply, coneCode_compat] at hc
    apply h
    refine coneCode_compat.mpr fun he ↦ hc ?_
    change f (val a) ⊓ f (val b) = ⊥
    rw [← map_inf, he, map_bot]
  reduction := by
    intro q hq
    obtain ⟨b, rfl⟩ := exists_coneCode hq
    let a : Positive A := ⟨retract f (val b), retract_ne_bot (val_ne_bot b)⟩
    refine ⟨_, coneCode_mem a, fun p hp h ↦ ?_⟩
    obtain ⟨c, rfl⟩ := exists_coneCode hp
    rw [coneFunction_apply, coneCode_compat]
    exact compatible_of_le_retract (val_ne_bot c) (coneCode_le.mp h)

theorem coneEmbedding_apply (a : Positive A) :
    apply (coneEmbedding f hf).fn (coneCode a) = coneCode (onCone f hf a) :=
  coneFunction_apply f hf a

theorem coneEmbedding_id (A : Type u) [CompleteBooleanAlgebra A] [Nontrivial A]
    (h : Function.Injective (CompleteLatticeHom.id A) := Function.injective_id) :
    coneEmbedding (CompleteLatticeHom.id A) h =
      CompleteEmbedding.id (poset A) := by
  apply CompleteEmbedding.ext
  intro p hp
  obtain ⟨a, rfl⟩ := exists_coneCode hp
  rw [coneEmbedding_apply, CompleteEmbedding.id_apply hp]
  exact congrArg coneCode (val_injective rfl)

theorem coneEmbedding_comp (g : CompleteLatticeHom B C) (hg : Function.Injective g)
    (h : Function.Injective (g.comp f) := hg.comp hf) :
    coneEmbedding (g.comp f) h =
      (coneEmbedding g hg).comp (coneEmbedding f hf) := by
  apply CompleteEmbedding.ext
  intro p hp
  obtain ⟨a, rfl⟩ := exists_coneCode hp
  rw [CompleteEmbedding.comp_apply _ _ hp, coneEmbedding_apply, coneEmbedding_apply,
    coneEmbedding_apply]
  exact congrArg coneCode (val_injective rfl)

end TopologyByExample.Forcing.BooleanForcing
