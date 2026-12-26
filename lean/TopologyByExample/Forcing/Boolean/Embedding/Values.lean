/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Composition
public import TopologyByExample.Forcing.Boolean.Presentation

/-!
# From complete embeddings of posets to complete Boolean homomorphisms

Each complete embedding of posets gives an injective complete homomorphism
of their external regular open algebras. Its action on principal values
determines the map, yielding the identity and composition laws immediately.
A dense embedding gives an isomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open OrderDual

namespace TopologyByExample.Forcing.CompleteEmbedding

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q R : ForcingPoset M}
  (i : CompleteEmbedding P Q)

/-- The underlying map, with both posets given the forcing order. -/
def condition (p : P.Conditionsᵒᵈ) : Q.Conditionsᵒᵈ :=
  Q.cond _ (i.apply_mem_P (ofDual p).property)

theorem condition_mono : Monotone i.condition := fun p q h ↦
  i.mono _ (ofDual p).property _ (ofDual q).property h

theorem presentation : RO.IsPresentation (fun p ↦ RO.principal (i.condition p)) where
  positive := fun _ ↦ RO.principal_ne_bot _
  mono := RO.principal_mono.comp i.condition_mono
  compatible := by
    intro p q h
    obtain ⟨t, htp, htq⟩ := RO.inf_principal_ne_bot.mp h
    obtain ⟨r, hr, hrp, hrq⟩ := i.compat_of_apply (ofDual p).property (ofDual q).property
      ⟨_, (ofDual t).property, htp, htq⟩
    exact ⟨P.cond r hr, hrp, hrq⟩
  reduction := by
    intro b hb
    obtain ⟨q, hq⟩ := RO.ne_bot_iff.mp hb
    obtain ⟨p, hp, hred⟩ := i.reduction _ (ofDual q).property
    refine ⟨P.cond p hp, fun r hr ↦ ?_⟩
    obtain ⟨s, hs, hsr, hsq⟩ := hred _ (ofDual r).property hr
    have h : RO.principal (Q.cond s hs) ≤ RO.principal (i.condition r) ⊓ b :=
      le_inf (RO.principal_mono hsr) (RO.principal_le_iff.mpr (RO.mem_of_le hsq hq))
    exact fun he ↦ RO.principal_ne_bot _ (bot_unique (h.trans he.le))

/-- Induced map of external Boolean completions, preserving arbitrary meets and joins. -/
def values : CompleteLatticeHom P.Values Q.Values := i.presentation.hom

theorem values_injective : Function.Injective i.values := i.presentation.hom_injective

theorem values_le_iff {a b : P.Values} : i.values a ≤ i.values b ↔ a ≤ b :=
  i.presentation.hom_le_iff

theorem values_ne_bot {a : P.Values} (ha : a ≠ ⊥) : i.values a ≠ ⊥ :=
  fun h ↦ ha (i.values_injective (h.trans (map_bot i.values).symm))

@[simp]
theorem values_principal (p : P.Conditionsᵒᵈ) :
    i.values (RO.principal p) = RO.principal (i.condition p) :=
  i.presentation.hom_principal p

theorem values_cond {p : ZFSet.{u}} (hp : p ∈ P.P) :
    i.values (RO.principal (P.cond p hp)) =
      RO.principal (Q.cond (apply i.fn p) (i.apply_mem_P hp)) :=
  i.values_principal _

@[simp]
theorem condition_id (p : P.Conditionsᵒᵈ) : (id P).condition p = p :=
  congrArg toDual (Subtype.ext (id_apply (ofDual p).property))

@[simp]
theorem values_id (P : ForcingPoset M) : (id P).values = CompleteLatticeHom.id P.Values := by
  exact RO.hom_ext fun p ↦ by rw [values_principal, condition_id, CompleteLatticeHom.id_apply]

@[simp]
theorem condition_comp (j : CompleteEmbedding Q R) (p : P.Conditionsᵒᵈ) :
    (j.comp i).condition p = j.condition (i.condition p) :=
  congrArg toDual (Subtype.ext (j.comp_apply i (ofDual p).property))

@[simp]
theorem values_comp (j : CompleteEmbedding Q R) :
    (j.comp i).values = j.values.comp i.values := by
  exact RO.hom_ext fun p ↦ by simp only [CompleteLatticeHom.comp_apply,
    values_principal, condition_comp]

namespace Dense

variable {i} (hi : i.Dense)

include hi in
theorem image_dense (b : Q.Values) (hb : b ≠ ⊥) :
    ∃ p, RO.principal (i.condition p) ≤ b := by
  obtain ⟨q, hq⟩ := RO.ne_bot_iff.mp hb
  obtain ⟨p, hp, hpq⟩ := hi _ (ofDual q).property
  exact ⟨P.cond p hp, RO.principal_le_iff.mpr (RO.mem_of_le hpq hq)⟩

/-- A dense embedding induces an isomorphism of complete Boolean algebras. -/
def valuesIso : P.Values ≃o Q.Values := i.presentation.iso hi.image_dense

theorem valuesIso_apply (a : P.Values) : hi.valuesIso a = i.values a := rfl

end Dense

end TopologyByExample.Forcing.CompleteEmbedding
