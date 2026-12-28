/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Book
public import TopologyByExample.Forcing.FilledTowers.Orbit.Config
import TopologyByExample.Forcing.FilledTowers.Hechler.Bits
import TopologyByExample.Forcing.Iteration.Listing
import TopologyByExample.Forcing.Model.Ordinals

/-!
# Choosing a cofinal schedule

The fixed enumeration in the ground model suffices for the two late
tasks. Every nice name for a subset of the first uncountable ordinal
can be presented on a row of a name for a binary relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open Hechler

theorem exists_config (M : CTM.{u}) (hch : CHIn M.carrier) (hgch : GCHIn M.carrier) :
    ∃ c : Config.{u}, c.Valid M ∧ c.D.T = limitStages M.carrier := by
  obtain ⟨D, ht, ok, full⟩ := exists_code hch limitStages_mem limitStages_subset
    (fun _ ↦ exists_limitStage_above) fun _ ↦ exists_prev
  obtain ⟨A, ha⟩ := Hechler.exists_listing hch
  obtain ⟨f, hf, hi, hs⟩ := WithHechler.coordinates M
  obtain ⟨L, hl, hv, e⟩ := Layout.exists_layout hf hi
  obtain ⟨C, hc, E, he, hu, hb⟩ := exists_table (M := M.carrier)
  obtain ⟨raw, hr, tag, hq, -, -, hall⟩ := exists_tagged_listing
    fsNicePreorders_mem FSBook.empty_nice (hasInjectionIn_fsNicePreorders_aleph2_of_gch hgch)
    omega_mem ZFSet.omega_zero (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2))
  refine ⟨⟨D, L, A, C, E, raw, tag, fsDomain M.carrier (aleph2In M.carrier)⟩,
    ⟨ok, full, ha, hl, hv, ?_, hc, hb, he, hu, hr, hq, rfl, ?_⟩, ht⟩
  · simpa only [ht, e] using hs
  intro F hF t hτ α hα
  obtain ⟨δ, hδ, hαδ, ho⟩ : ∃ δ ∈ aleph2In M.carrier, α ∈ insert δ δ ∧
      δ ∉ aleph1In M.carrier := by
    by_cases h : α ∈ aleph1In M.carrier
    · exact ⟨_, aleph1In_mem_aleph2In, ZFSet.mem_insert_of_mem _ h, ZFSet.mem_irrefl _⟩
    exact ⟨_, hα, ZFSet.mem_insert _ _, h⟩
  obtain ⟨γ, hγ, hδγ, hr, hq⟩ := hall _ hF _ hτ _ hδ
  have hαγ : α ∈ γ := (ZFSet.mem_insert_iff.mp hαδ).elim (fun h ↦ h.symm ▸ hδγ)
    (fun h ↦ (isOrdinal_aleph2In.mem hγ).isTransitive _ hδγ h)
  refine ⟨_, isLimitOrdinal_aleph2In.2.2 γ hγ, ZFSet.mem_insert_of_mem _ hαγ,
    ht ▸ insert_notMem_limitStages _, fun h ↦ ho (isOrdinal_aleph1In.isTransitive _ h
      (ZFSet.mem_insert_of_mem _ hδγ)), ?_⟩
  simpa only [Config.proposal, sUnion_insert_self (isOrdinal_aleph2In.mem hγ)] using And.intro hr hq

end TopologyByExample.Forcing.MixedTower.Orbit
