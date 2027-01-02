/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Extension.Closure
import TopologyByExample.Forcing.Names.Graph
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The axioms of ZFC in a generic extension

The ZF part uses the same theorem as symmetric extensions. To pass from ZF to ZFC,
we use Choice in the ground exactly once to enumerate a set of names.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
The proof using name domains was written by Codex (OpenAI's AI model) working under his direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

variable {M : Set ZFSet.{u}} [TransitiveZF M]

open TransitiveModel

/-- Separation holds in `M[G]`. -/
theorem genericExtension_separation {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ genericExtension M poset.P G) (a : ZFSet.{u})
    (ha : a ∈ genericExtension M poset.P G) :
    ∃ b ∈ genericExtension M poset.P G,
      ∀ x : ZFSet.{u}, x ∈ b ↔
        x ∈ a ∧ Realize (genericExtension M poset.P G) φ (envCons x ρ) :=
  (IsNameDomain.all poset).separation hG φ ρ hρ a ha

/-- Powerset holds in `M[G]` (via nice names + Separation in `M[G]`). -/
theorem genericExtension_powerset {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) {a : ZFSet.{u}} (ha : a ∈ genericExtension M poset.P G) :
    ∃ p ∈ genericExtension M poset.P G,
      ∀ y : ZFSet.{u}, y ∈ p ↔ y ∈ genericExtension M poset.P G ∧ y ⊆ a :=
  (IsNameDomain.all poset).powerset hG ha

/-- Collection holds in `M[G]`. -/
theorem genericExtension_collection {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ genericExtension M poset.P G) (a : ZFSet.{u})
    (ha : a ∈ genericExtension M poset.P G)
    (hex : ∀ x ∈ a, ∃ y ∈ genericExtension M poset.P G,
      Realize (genericExtension M poset.P G) φ (envCons x (envCons y ρ))) :
    ∃ b ∈ genericExtension M poset.P G,
      ∀ x ∈ a, ∃ y ∈ b,
        Realize (genericExtension M poset.P G) φ (envCons x (envCons y ρ)) :=
  (IsNameDomain.all poset).collection hG φ ρ hρ a ha hex

/-- Ordinary forcing preserves the axioms of ZF without assuming Choice. -/
theorem transitiveZF_genericExtension {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) : TransitiveZF (genericExtension M poset.P G) :=
  (IsNameDomain.all poset).model hG

/-- `z = upairName one a b` is definable in `M`. -/
theorem definable3_upairName {one : ZFSet.{u}} (hone : one ∈ M) :
    Definable3 M (fun a b z => z = upairName one a b) := by
  unfold upairName
  zfdef

/-- `z = opairName one a b` is definable in `M`. -/
theorem definable3_opairName {one : ZFSet.{u}} (hone : one ∈ M) :
    Definable3 M (fun a b z => z = opairName one a b) := by
  unfold opairName upairName
  zfdef

private theorem genericExtension_choice_graph {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) {τ α g : ZFSet.{u}}
    (hτName : IsName poset.P τ) (hαM : α ∈ M)
    (hgM : g ∈ M) (hgFunc : ZFSet.IsFunc α (dom τ) g) :
    ∃ h ∈ genericExtension M poset.P G,
      ∀ z, z ∈ h ↔ ∃ ξ σ, ZFSet.pair ξ σ ∈ g ∧ z = ZFSet.pair ξ (val G σ) := by
  have hn : ∀ ξ ∈ α, IsName poset.P (apply g ξ) := by
    intro ξ hξ
    obtain ⟨q, hq⟩ := mem_dom.mp (apply_mem_codomain hgFunc hξ)
    exact (hτName.of_pair_mem hq).1
  refine ⟨_, ⟨_, graphName_mem poset.one_mem (graphEntries_mem poset.one_mem hαM hgM),
    isName_graphName poset.one_mem_P hn, rfl⟩, fun z ↦ ?_⟩
  rw [mem_val_graphName hG.one_mem]
  constructor
  · rintro ⟨ξ, hξ, rfl⟩
    exact ⟨ξ, _, pair_apply_mem_of_isFunc hgFunc hξ, rfl⟩
  · rintro ⟨ξ, σ, h, rfl⟩
    have hξ := (ZFSet.pair_mem_prod.mp (hgFunc.1 h)).1
    exact ⟨ξ, hξ, by rw [(pair_mem_iff_apply_eq hgFunc hξ).mp h]⟩

/-- Turn a functional relation covering `a` into a surjection onto `a`.
Indices with no value in `a` are sent to the given element `y₀`. -/
theorem TransitiveModel.complete_surjection {α a g y₀ : ZFSet.{u}}
    (hα : α ∈ M) (ha : a ∈ M) (hg : g ∈ M) (hy₀ : y₀ ∈ a)
    (hu : ∀ i y z, ZFSet.pair i y ∈ g → ZFSet.pair i z ∈ g → y = z)
    (hs : ∀ y ∈ a, ∃ i ∈ α, ZFSet.pair i y ∈ g) :
    ∃ f ∈ M, ZFSet.IsFunc α a f ∧ ∀ y ∈ a, ∃ i ∈ α, ZFSet.pair i y ∈ f := by
  let R := fun i y ↦ ZFSet.pair i y ∈ g ∨ y = y₀ ∧ ∀ z ∈ a, ZFSet.pair i z ∉ g
  have hy := trans ha hy₀
  have hd : Definable2 M R := by unfold R; zfdef
  refine ⟨_, pairSep_mem hd hα ha, ⟨?_, ?_⟩, ?_⟩
  · intro p hp
    obtain ⟨_, hi, _, hz, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hz⟩
  · intro i hi
    by_cases h : ∃ y ∈ a, ZFSet.pair i y ∈ g
    · obtain ⟨y, hya, hiy⟩ := h
      refine ⟨y, pair_mem_pairSep.mpr ⟨hi, hya, Or.inl hiy⟩, fun z hz ↦ ?_⟩
      rcases (pair_mem_pairSep.mp hz).2.2 with hz | ⟨_, hn⟩
      · exact hu i z y hz hiy
      · exact (hn y hya hiy).elim
    · have hn : ∀ z ∈ a, ZFSet.pair i z ∉ g := fun z hz he ↦ h ⟨z, hz, he⟩
      refine ⟨y₀, pair_mem_pairSep.mpr ⟨hi, hy₀, Or.inr ⟨rfl, hn⟩⟩, fun z hz ↦ ?_⟩
      obtain ⟨_, hz, he | ⟨he, _⟩⟩ := pair_mem_pairSep.mp hz
      · exact (hn z hz he).elim
      · exact he
  · intro y hya
    obtain ⟨i, hi, he⟩ := hs y hya
    exact ⟨i, hi, pair_mem_pairSep.mpr ⟨hi, hya, Or.inl he⟩⟩

end

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Choice holds in `M[G]`. -/
theorem genericExtension_choice {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) {a : ZFSet.{u}} (ha : a ∈ genericExtension M poset.P G) :
    ∃ α ∈ genericExtension M poset.P G, ZFSet.IsOrdinal α ∧
      ∃ f ∈ genericExtension M poset.P G, ZFSet.IsFunc α a f ∧
        ∀ y ∈ a, ∃ ξ ∈ α, ZFSet.pair ξ y ∈ f := by
  let inst := transitiveZF_genericExtension hG
  rcases ZFSet.eq_empty_or_nonempty a with rfl | ⟨y₀, hy₀⟩
  · exact ⟨∅, empty_mem _, ZFSet.isOrdinal_empty, ∅, empty_mem _,
      ⟨ZFSet.empty_subset _, fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨τ, hm, hn, rfl⟩ := ha
  obtain ⟨α, hα, ho, g, hg, hf, hs⟩ := TransitiveModel.choice (dom_mem hm)
  have hα' := subset_genericExtension poset hG.one_mem hα
  obtain ⟨h, hh, he⟩ := genericExtension_choice_graph hG hn hα hg hf
  refine ⟨α, hα', ho, complete_surjection hα' ⟨τ, hm, hn, rfl⟩ hh hy₀ ?_ ?_⟩
  · intro i y z hy hz
    obtain ⟨_, σ, hσ, eq₁⟩ := (he _).mp hy
    obtain ⟨_, τ', hτ', eq₂⟩ := (he _).mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq₂
    exact congrArg (val G) ((isFunction_of_isFunc hf).2 _ _ _ hσ hτ')
  · intro y hy
    obtain ⟨σ, q, hσq, _, rfl⟩ := mem_val.mp hy
    obtain ⟨ξ, hξ, hξσ⟩ := hs σ (mem_dom.mpr ⟨q, hσq⟩)
    exact ⟨ξ, hξ, (he _).mpr ⟨ξ, σ, hξσ, rfl⟩⟩

end TopologyByExample.Forcing
