/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Offers
import TopologyByExample.Forcing.TreePoset.Promise
import TopologyByExample.Forcing.Definability.Choice

/-!
# Heights bounding responses to finite additions

For a fixed request and a finite set of active strips, find a
height β such that any finite addition on the active strips below
β can be followed by a response entirely below β. Use the height of
an elementary submodel containing the response function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q X I F p A J H s : ZFSet.{u}}

/-- The response to any allowed finite addition below β is itself below β. -/
def BoundFor (Q X S F p A J β : ZFSet.{u}) : Prop :=
  ∀ s ∈ S, s ⊆ ZFSet.prod (ZFSet.prod J β) ZFSet.omega → p ∪ s ∈ Q →
    apply F (ZFSet.pair (p ∪ s) A) ⊆ ZFSet.prod (ZFSet.prod X β) ZFSet.omega

theorem FreeOn.bound (h : FreeOn V Q X I) (hf : Offers V Q F)
    (hp : p ∈ Q) (ha : A ∈ powersetIn V Q) (hj : J ∈ finSubsetsIn V I) :
    ∃ β ∈ aleph1In V, BoundFor Q X (finSubsetsIn V (entries V X)) F p A J β := by
  obtain ⟨θ, K, hK, hk⟩ := TreePoset.exists_model_list (V := V) [F, p, A, J] (by
    simp only [List.forall_mem_cons]
    exact ⟨hf.mem, trans h.mem hp, ((mem_powersetIn h.mem).mp ha).1,
      mem_of_mem_finSubsetsIn h.free_mem hj, fun _ hx ↦ nomatch hx⟩)
  simp only [List.forall_mem_cons] at hk
  obtain ⟨hfK, hpK, haK, hjK, -⟩ := hk
  have hj' := finite_of_mem_finSubsetsIn h.free_mem hj
  have hsub := hK.countable_subset hjK (isCountableIn_of_finite (hK.trans hjK) hj')
  refine ⟨_, hK.height_mem, fun s hs ht hu ↦ ?_⟩
  have hsK := marks_in_model hK hsub hpK (fun _ hx ↦ hx)
    (finite_of_mem_finSubsetsIn (entries_mem h.all_mem) hs) ht
  have hqK := lookup hK hfK (hK.pair (union_in_model hK hpK hsK) haK)
  have hq := (hf.extends_in _ hu _ ha).1
  exact below_height hK hqK (h.count _ hq) (h.typed _ hq)

/-- A choice of bounds on all finite modifications. -/
structure Heights (V : Set ZFSet.{u}) [TransitiveModel V] (Q X I F H : ZFSet.{u}) : Prop where
  /-- The set of choices belongs to the model. -/
  mem : H ∈ V
  /-- The chosen ordinal has the required bound. -/
  bound : ∀ p ∈ Q, ∀ A ∈ powersetIn V Q, ∀ J ∈ finSubsetsIn V I,
    let β := apply H (mark p A J)
    β ∈ aleph1In V ∧ BoundFor Q X (finSubsetsIn V (entries V X)) F p A J β

theorem FreeOn.heights (h : FreeOn V Q X I) (hf : Offers V Q F) :
    ∃ H, Heights V Q X I F H := by
  have hm := h.mem
  have hx := h.all_mem
  have hF := hf.mem
  have hu := powersetIn_mem hm
  have hv := finSubsetsIn_mem h.free_mem
  have hs := finSubsetsIn_mem (entries_mem hx)
  obtain ⟨H, hh, hhf, he⟩ := exists_selector_of_definable (prod_mem (prod_mem hm hu) hv)
    aleph1In_mem (P := fun z β ↦ ∀ p ∈ Q, ∀ A ∈ powersetIn V Q, ∀ J ∈ finSubsetsIn V I,
      z = mark p A J → BoundFor Q X (finSubsetsIn V (entries V X)) F p A J β)
    (by unfold BoundFor; zfdef) fun z hz ↦ by
      obtain ⟨y, hy, J, hj, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨p, hp, A, ha, rfl⟩ := ZFSet.mem_prod.mp hy
      obtain ⟨β, hβ, hb⟩ := h.bound hf hp ha hj
      refine ⟨β, hβ, fun _ _ _ _ _ _ he ↦ ?_⟩
      obtain ⟨rfl, rfl, rfl⟩ := LadderPoset.tri_inj.mp he
      exact hb
  refine ⟨H, hh, fun p hp A ha J hj ↦ ?_⟩
  have hz := ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ha⟩, hj⟩
  exact ⟨apply_mem_codomain hhf hz, he _ hz _ hp _ ha _ hj rfl⟩

end TopologyByExample.Forcing.VariableLadders
