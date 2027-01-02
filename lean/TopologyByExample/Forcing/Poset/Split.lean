/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Functions
public import TopologyByExample.Forcing.Model.Naturals
public import TopologyByExample.Forcing.Poset.Basic

/-!
# Separating two rows by extending partial functions

This lemma, originally in `Preservation.AddSubsets`, also works over ZF.

This file was written by Gemini (Google's AI model), Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

section Split

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M} {κ ν p ξ ξ' : ZFSet.{u}}

/-- If a condition can be extended by a value at any new argument, and some `α ∈ ν` is new for both
`ξ` and `ξ'`, then the condition has an extension with value `1` at `(ξ, α)` and value `0` at
`(ξ', α)`. -/
theorem exists_split_of_insert (hle : ∀ {p q}, P.Le p q ↔ p ∈ P.P ∧ q ∈ P.P ∧ q ⊆ p)
    (hi : ∀ p ∈ P.P, ∀ x ∈ ZFSet.prod κ ν, x ∉ dom p → ∀ b ∈ zfNat 2,
      insert (ZFSet.pair x b) p ∈ P.P)
    (hn : ∃ α ∈ ν, ZFSet.pair ξ α ∉ dom p ∧ ZFSet.pair ξ' α ∉ dom p) (hp : p ∈ P.P)
    (hξ : ξ ∈ κ) (hξ' : ξ' ∈ κ) (hne : ξ ≠ ξ') :
    ∃ q, P.Le q p ∧ ∃ α ∈ ν, ZFSet.pair (ZFSet.pair ξ α) (zfNat 1) ∈ q ∧
      ZFSet.pair (ZFSet.pair ξ' α) (zfNat 0) ∈ q := by
  obtain ⟨α, hα, h1, h2⟩ := hn
  have hq := hi p hp _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hα⟩) h1 (zfNat 1)
    (zfNat_mem_iff.mpr (by omega))
  have hr := hi _ hq _ (ZFSet.pair_mem_prod.mpr ⟨hξ', hα⟩) (fun h ↦ ?_) (zfNat 0)
    (zfNat_mem_iff.mpr (by omega))
  · exact ⟨_, hle.mpr ⟨hr, hp, fun z hz ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz)⟩,
      α, hα, ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _), ZFSet.mem_insert _ _⟩
  · rw [dom_insert_pair, ZFSet.mem_insert_iff] at h
    exact h.elim (fun h ↦ hne (ZFSet.pair_inj.mp h).1.symm) h2

end Split

end TopologyByExample.Forcing
