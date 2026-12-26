/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.IndexedSelector
import TopologyByExample.Forcing.FormulaMeta.ElemTactic

/-!
# Choosing witnesses with no prescribed range

Collection supplies a common set of witnesses before choice is applied.
When the index set is larger than the domain of the requests, repeat a
request at unused indices so that every answer is valid.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel


variable {V : Set ZFSet.{u}} [TransitiveModel V] {A I : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Internal choice over all members of a transitive model. -/
theorem exists_selector_in_model (ha : A ∈ V) (hr : Definable2 V R)
    (h : ∀ a ∈ A, ∃ b ∈ V, R a b) :
    ∃ f ∈ V, ∃ B ∈ V, ZFSet.IsFunc A B f ∧ ∀ a ∈ A, R a (apply f a) := by
  obtain ⟨B, hb, hh⟩ := collection_of_definable hr ha h
  obtain ⟨f, hf, hg, hv⟩ := exists_selector_of_definable ha hb hr hh
  exact ⟨f, hf, B, hb, hg, hv⟩

/-- An internal list of answers covering every request, with no unused entries. -/
theorem HasInjectionIn.cover (h : HasInjectionIn V A I) (ha : A ∈ V) (hi : I ∈ V)
    (hne : ∃ a, a ∈ A) (hr : Definable2 V R) (hw : ∀ a ∈ A, ∃ b ∈ V, R a b) :
    ∃ f ∈ V, (∀ i ∈ I, ∃ a ∈ A, R a (apply f i)) ∧ ∀ a ∈ A, ∃ i ∈ I, R a (apply f i) := by
  have he : Definable2 V (fun a b ↦ a = b) := DefinablePred.eq nonempty 0 1
  obtain ⟨g, hg, hf, hs⟩ := h.select ha hi ha hne he
  have hd : Definable2 V (fun i b ↦ R (apply g i) b) :=
    hr.app (FormulaMeta.defTerm_apply (.const hg) (.var 0)) (.var 1)
  obtain ⟨f, hm, _, _, _, hv⟩ :=
    exists_selector_in_model hi hd fun _ hi ↦ hw _ (apply_mem_codomain hf hi)
  refine ⟨f, hm, fun i hi ↦ ⟨_, apply_mem_codomain hf hi, hv i hi⟩, ?_⟩
  intro a ha
  obtain ⟨i, hi, rfl⟩ := hs a ha ⟨a, ha, rfl⟩
  exact ⟨i, hi, hv i hi⟩

end TopologyByExample.Forcing
