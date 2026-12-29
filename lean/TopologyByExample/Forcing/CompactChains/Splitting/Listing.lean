/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Splitting.Sequence
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Iteration.Listing

/-!
# A countably compact list of ultrafilters under CH

Enumerate all sequences of countable ordinals, repeating each cofinally
often. The range of such a sequence is bounded. Therefore the recursion
with these nominations eventually takes a cluster point of each sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells.Splitting

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {r : ZFSet.{u}}

/-- An enumeration with the principal points first and closed under taking cluster points. -/
structure ListOf (V : Set ZFSet.{u}) [TransitiveModel V] (r : ZFSet.{u}) : Prop where
  mem : r ∈ V
  ultra : ∀ α ∈ aleph1In V, Joint.IsUltra V (apply r α)
  principal : ∀ n ∈ ZFSet.omega, ∀ A ∈ apply r n, n ∈ A
  cluster : ∀ f ∈ V, ZFSet.IsFunc ZFSet.omega (aleph1In V) f →
    ∃ α ∈ aleph1In V, Clusters r f (apply r α)

/-- Existence of a countably compact list containing all principal ultrafilters. -/
theorem exists_list (hCH : CHIn V) : ∃ r, ListOf V r := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  obtain ⟨f₀, hf₀, hff, -⟩ := exists_selector_of_definable hω h1
    (P := fun _ x ↦ x ∈ ZFSet.omega) (by zfdef) fun _ _ ↦
      ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, ZFSet.omega_zero⟩
  obtain ⟨b, hb, -, hl⟩ := exists_cofinal_listing_of_isCardinalIn h1 isCardinalIn_aleph1In
    omega_subset_aleph1In (funsIn_mem hω h1) ((mem_funsIn hω h1).mpr ⟨hf₀, hff⟩)
    (hasInjectionIn_funsIn_omega_aleph1_of_ch hCH)
  obtain ⟨r, hr, hu, hp, hc⟩ := exists_sequence hCH hb
  refine ⟨r, hr, hu, hp, fun f hf hff ↦ ?_⟩
  obtain ⟨β, hβ, h⟩ := exists_bound_lt_of_regular h1 isRegularCardinalIn_aleph1In
    omega_mem_aleph1In (ran_mem hf) (ran_subset_of_isFunc hff)
    ⟨_, omega_mem_aleph1In, isCountableIn_ran_of_isFunc_omega hf hff⟩
  obtain ⟨γ, hγ, hβγ, hωγ⟩ := exists_aleph1In_upper hβ omega_mem_aleph1In
  obtain ⟨α, hα, hγα, he⟩ := hl f ((mem_funsIn hω h1).mpr ⟨hf, hff⟩) γ hγ
  have hαγ : α ∉ ZFSet.omega := fun h ↦ ZFSet.mem_irrefl _
    ((isOrdinal_aleph1In.mem hα).isTransitive _ hγα (hωγ h))
  refine ⟨α, hα, he ▸ hc α hα hαγ ?_⟩
  rw [he]
  intro n hn
  exact (isOrdinal_aleph1In.mem hα).isTransitive _ hγα
    (hβγ (h _ (mem_ran.mpr ⟨n, pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ hn)⟩)))

end TopologyByExample.Forcing.CompactPoints.Cells.Splitting
