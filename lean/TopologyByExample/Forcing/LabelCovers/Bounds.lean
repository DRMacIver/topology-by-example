/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Definable
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Bounds for definable families of blocks

A family presented by a formula can be collected in the third relative power set of the set of
countable ordinals. This form lets the block carry a bound for auxiliary parameters as well as
its support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R s k α β ξ : ZFSet.{u}}

/-- A finite set of countable ordinals has a countable bound. -/
theorem bound_fin (hs : s ∈ finSubsetsIn V (aleph1In V)) :
    ∃ β ∈ aleph1In V, s ⊆ β := by
  obtain ⟨-, hs, hf⟩ := (mem_finSubsetsIn aleph1In_mem).mp hs
  exact exists_bound_finite_subset_limit isOrdinal_aleph1In isLimitOrdinal_aleph1In.2.1
    isLimitOrdinal_aleph1In.2.2 hs hf

/-- Enlarge two countable bounds at the same time. -/
theorem bound_pair (hα : α ∈ aleph1In V) (hβ : β ∈ aleph1In V) :
    ∃ γ ∈ aleph1In V, α ∈ γ ∧ β ∈ γ := by
  obtain ⟨γ, hγ, h⟩ := bound_fin (insert_mem_finSubsetsIn aleph1In_mem hα
    (singleton_mem_finSubsetsIn aleph1In_mem hβ))
  exact ⟨γ, hγ, h (ZFSet.mem_insert _ _),
    h (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩

/-- Uniform avoidance in a definable family with arbitrarily high blocks. -/
theorem Blocks.uniform (h : Blocks V R) (hk : k ∈ ZFSet.omega)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hp : Definable2 V P)
    (hh : ∀ α ∈ aleph1In V, ∃ β ∈ aleph1In V, ∃ D ∈ V, P β D ∧ Block V k α β D) :
    ∃ ξ ∈ aleph1In V, ∀ F ∈ finSubsetsIn V (aleph1In V), ∃ β ∈ ξ, ∃ D ∈ V,
      P β D ∧ ∀ A ∈ D, ∃ s ∈ A, Misses R s F := by
  have h1 := aleph1In_mem (M := V)
  have h2 := powersetIn_mem h1
  have h3 := powersetIn_mem h2
  have h4 := powersetIn_mem h3
  obtain ⟨ξ, hξ, hb⟩ := h k hk _ (pairSep_mem hp h1 h4) fun α hα ↦ by
    obtain ⟨β, hβ, D, hD, hd, hh⟩ := hh α hα
    refine ⟨β, hβ, D, hD, pair_mem_pairSep.mpr ⟨hβ, ?_, hd⟩, hh⟩
    refine (mem_powersetIn h3).mpr ⟨hD, fun A hA ↦
      (mem_powersetIn h2).mpr ⟨trans hD hA, fun s hs ↦
      (mem_powersetIn h1).mpr ⟨trans (trans hD hA) hs, ?_⟩⟩⟩
    exact fun _ hi ↦ isOrdinal_aleph1In.isTransitive _ hβ ((hh.2.2.2 A hA s hs).1 hi)
  refine ⟨ξ, hξ, fun F hF ↦ ?_⟩
  obtain ⟨β, hβ, D, hD, hm, hs⟩ := hb F hF
  exact ⟨β, hβ, D, hD, (pair_mem_pairSep.mp hm).2.2, hs⟩

end TopologyByExample.Forcing.LabelCovers
