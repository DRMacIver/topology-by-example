/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Tails
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Closing a countable ordinal under choices for finite sets

The parameters used to find a bound are a finite set of vertices and a natural number. We
choose an ordinal so that parameters below it already have a suitable bound below it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {α δ : ZFSet.{u}}
  {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A bound on choices for a countable set of parameters. -/
theorem bound_over_fin (hδ : δ ∈ aleph1In V) (hQ : Definable3 V Q)
    (h : ∀ r ∈ finSubsetsIn V (aleph1In V), r ⊆ δ →
      ∀ k ∈ ZFSet.omega, ∃ η ∈ aleph1In V, Q r k η) :
    ∃ β ∈ aleph1In V, ∀ r ∈ finSubsetsIn V (aleph1In V), r ⊆ δ →
      ∀ k ∈ ZFSet.omega, ∃ η ∈ β, Q r k η := by
  have hδV := trans aleph1In_mem hδ
  have hF := finSubsetsIn_mem hδV
  have hcnt := isCountableIn_finSubsetsIn hδV (isCountableIn_of_mem_aleph1In hδ)
  obtain ⟨β, hβ, hw⟩ := exists_countable_bound (prod_mem hF omega_mem)
    (isCountableIn_prod hF omega_mem hcnt isCountableIn_omega)
    (R := fun z η ↦ ∃ r ∈ finSubsetsIn V δ, ∃ k ∈ ZFSet.omega, z = ZFSet.pair r k ∧ Q r k η)
    (by zfdef [hQ]) fun z hz ↦ by
      obtain ⟨r, hr, k, hk, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff hδV).mp hr
      obtain ⟨η, hη, hq⟩ := h r (mem_finSubsetsIn_of_finite aleph1In_mem hf
        fun _ hx ↦ mem_aleph1_trans (hs hx) hδ) hs k hk
      exact ⟨η, hη, r, hr, k, hk, rfl, hq⟩
  refine ⟨β, hβ, fun r hr hs k hk ↦ ?_⟩
  obtain ⟨η, hη, r', -, k', -, he, hq⟩ := hw _ (ZFSet.pair_mem_prod.mpr
    ⟨mem_finSubsetsIn_of_finite hδV (finite_of_mem_finSubsetsIn aleph1In_mem hr) hs, hk⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨η, hη, hq⟩

/-- A countable ordinal closed under witness choices for all its finite subsets. -/
theorem closed_over_fin (hα : α ∈ aleph1In V) (hQ : Definable3 V Q)
    (h : ∀ r ∈ finSubsetsIn V (aleph1In V),
      ∀ k ∈ ZFSet.omega, ∃ η ∈ aleph1In V, Q r k η) :
    ∃ δ ∈ aleph1In V, α ∈ δ ∧ ∀ r ∈ finSubsetsIn V (aleph1In V), r ⊆ δ →
      ∀ k ∈ ZFSet.omega, ∃ η ∈ δ, Q r k η := by
  have hfin := finSubsetsIn_mem (aleph1In_mem (M := V))
  obtain ⟨C, -, hc, hh⟩ := exists_club_closed (M := V)
    (R := fun γ β ↦ ∀ r ∈ finSubsetsIn V (aleph1In V), r ⊆ γ →
      ∀ k ∈ ZFSet.omega, ∃ η ∈ β, Q r k η)
    (by zfdef [hQ]) fun _ hγ ↦ bound_over_fin hγ hQ fun r hr _ ↦ h r hr
  obtain ⟨δ, hδ, hαδ⟩ := hc.2.1 α hα
  obtain ⟨h0, hw⟩ := hh δ hδ
  refine ⟨δ, hc.1 hδ, hαδ, fun r hr hs k hk ↦ ?_⟩
  obtain ⟨γ, hγ, hrg⟩ := exists_bound_of_finite (finite_of_mem_finSubsetsIn aleph1In_mem hr)
    hs (hc.1 hδ) h0 fun γ hγ ↦ by
      obtain ⟨β, hβ, hγβ, -⟩ := hw γ hγ
      exact ⟨β, hβ, hγβ⟩
  obtain ⟨β, hβ, -, ξ, hξ, he⟩ := hw γ hγ
  obtain ⟨η, hη, hq⟩ := he r hr hrg k hk
  exact ⟨η, mem_aleph1In_trans (hc.1 hδ) hη (mem_aleph1In_trans (hc.1 hδ) hξ hβ), hq⟩

end TopologyByExample.Forcing.LabelCovers
