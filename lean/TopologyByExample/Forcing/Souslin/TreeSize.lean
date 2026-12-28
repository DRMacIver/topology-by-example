/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Souslin.Levels
import TopologyByExample.Forcing.Cardinals.Regular
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Souslin.Antichains

/-!
# The size of a Souslin tree

A binary Souslin tree of a transitive model has size at most `ℵ₁` there, since it is the union of
its `ℵ₁` countable levels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A Souslin tree has size at most `ℵ₁`. -/
theorem IsBinarySouslinTreeIn.hasInjectionIn_aleph1 {M : Set ZFSet.{u}} [TransitiveModel M]
    {S : ZFSet.{u}} (hT : IsBinarySouslinTreeIn M S) (hS : S ∈ M) :
    HasInjectionIn M S (aleph1In M) := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hPS : powersetIn M S ∈ M := powersetIn_mem hS
  have hdom : Definable2 M (fun p η : ZFSet.{u} ↦ dom p = η) :=
    (pureDelta0_dom_eq 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨f, hf, hff, hfL⟩ := exists_selector_of_definable
    (P := fun α L ↦ ∀ t ∈ S, t ∈ L ↔ dom t = α) h1 hPS (by zfdef [hdom]) fun α hα ↦ by
      have hαM := trans h1 hα
      exact ⟨ZFSet.sep (fun t ↦ dom t = α) S, (mem_powersetIn hS).mpr
        ⟨sep_mem_of_definable (by zfdef [hdom]) hS, ZFSet.sep_subset⟩,
          fun t ht ↦ by rw [ZFSet.mem_sep, and_iff_right ht]⟩
  have hU := hasInjectionIn_sUnion_of_indexed_card h1 isCardinalIn_aleph1In
    omega_subset_aleph1In h1 (hasInjectionIn_of_subset h1 fun _ h ↦ h) hf
    (isFunction_of_isFunc hff) (dom_eq_of_isFunc hff) fun α hα ↦ by
      have he : apply f α = ZFSet.sep (fun t ↦ dom t = α) S := by
        ext t
        rw [ZFSet.mem_sep]
        constructor
        · intro ht
          have htS := ((mem_powersetIn hS).mp (apply_mem_codomain hff hα)).2 ht
          exact ⟨htS, (hfL α hα t htS).mp ht⟩
        · exact fun ht ↦ (hfL α hα t ht.1).mpr ht.2
      have hm := ((mem_powersetIn hS).mp (apply_mem_codomain hff hα)).1
      exact hasInjectionIn_trans hm omega_mem h1 (he ▸ isCountableIn_treeLevel hS hT hα)
        (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  refine hasInjectionIn_trans hS (sUnion_mem (ran_mem hf)) h1
    (hasInjectionIn_of_subset hS fun t ht ↦ ?_) hU
  have hα := hT.isOrdinal_dom ht
  exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff hα⟩,
    (hfL _ hα t ht).mpr rfl⟩

end TopologyByExample.Forcing
