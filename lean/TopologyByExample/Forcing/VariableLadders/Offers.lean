/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Elementary
public import TopologyByExample.Forcing.VariableLadders.Finite
import TopologyByExample.Forcing.Definability.Choice

/-!
# Choosing stronger conditions in a family

For each condition and each request, choose a strengthening which
meets the request if possible. A family used as a quotient will be
closed under finite assignments on the free strips.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q X I : ZFSet.{u}}

/-- A family of countable assignments with free finite extensions on I. -/
structure FreeOn (V : Set ZFSet.{u}) [TransitiveModel V] (Q X I : ZFSet.{u}) : Prop where
  /-- Set of assignments in the model. -/
  mem : Q ∈ V
  /-- Ambient strips. -/
  all_mem : X ∈ V
  /-- Strips where finite changes are allowed. -/
  free_mem : I ∈ V
  /-- Free strips are among the ambient strips. -/
  free : I ⊆ X
  /-- The entries have the specified types. -/
  typed : ∀ p ∈ Q, p ⊆ entries V X
  /-- Each assignment is countable. -/
  count : ∀ p ∈ Q, IsCountableIn V p
  /-- Each assignment is a function. -/
  fn : ∀ p ∈ Q, IsFunction p
  /-- Compatible finite additions on free strips stay in the family. -/
  add : ∀ p ∈ Q, ∀ s, {z | z ∈ s}.Finite → s ⊆ entries V I →
    IsFunction (p ∪ s) → p ∪ s ∈ Q

/-- Density for reverse inclusion in Q. -/
def DenseFor (Q A : ZFSet.{u}) : Prop := A ⊆ Q ∧ ∀ p ∈ Q, ∃ q ∈ A, p ⊆ q

/-- A choice of responses to all dense requests. -/
structure Offers (V : Set ZFSet.{u}) [TransitiveModel V] (Q F : ZFSet.{u}) : Prop where
  /-- The responses are coded by a set of the model. -/
  mem : F ∈ V
  /-- A response extends the given condition and meets the request if it is dense. -/
  extends_in : ∀ p ∈ Q, ∀ A ∈ powersetIn V Q, let q := apply F (ZFSet.pair p A)
    q ∈ Q ∧ p ⊆ q ∧ (DenseFor Q A → q ∈ A)

theorem FreeOn.offers (h : FreeOn V Q X I) : ∃ F, Offers V Q F := by
  have hm := h.mem
  have hs := powersetIn_mem hm
  obtain ⟨F, hf, hfn, he⟩ := exists_selector_of_definable (prod_mem hm hs) hm
    (P := fun z q ↦ ∀ p ∈ Q, ∀ A ∈ powersetIn V Q, z = ZFSet.pair p A →
      p ⊆ q ∧ (DenseFor Q A → q ∈ A)) (by unfold DenseFor; zfdef) fun z hz ↦ by
      obtain ⟨p, hp, A, -, rfl⟩ := ZFSet.mem_prod.mp hz
      suffices ∃ q ∈ Q, p ⊆ q ∧ (DenseFor Q A → q ∈ A) by
        obtain ⟨q, hq, hw⟩ := this
        refine ⟨q, hq, fun _ _ _ _ he ↦ ?_⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact hw
      by_cases hd : DenseFor Q A
      · obtain ⟨q, hq, hs⟩ := hd.2 _ hp
        exact ⟨q, hd.1 hq, hs, fun _ ↦ hq⟩
      · exact ⟨p, hp, fun _ hx ↦ hx, fun h ↦ (hd h).elim⟩
  refine ⟨F, hf, fun p hp A hA ↦ ?_⟩
  have hz := ZFSet.pair_mem_prod.mpr ⟨hp, hA⟩
  exact ⟨apply_mem_codomain hfn hz, he _ hz _ hp _ hA rfl⟩

end TopologyByExample.Forcing.VariableLadders
