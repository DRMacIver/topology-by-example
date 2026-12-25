/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.SmallChange.Exact
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# The first uncountable cardinal is determined by the reals

A model extension without new reals has no new countable enumerations
of Baire points. A ground injection of the first uncountable ordinal
into Baire space then prevents its collapse. Thus no separate
preservation hypothesis is needed even at this endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFSet

namespace Reflection.SameReals

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]

theorem countable_baire (h : SameReals M N) {D : ZFSet.{u}} (hd : D ∈ M)
    (hs : D ⊆ omegaFunsIn M) : IsCountableIn N D ↔ IsCountableIn M D := by
  refine ⟨fun hi => ?_, fun ⟨f, hf, he⟩ => ⟨f, h.subset hf, he⟩⟩
  by_cases hn : ∃ g, g ∈ D
  · have hN : D ⊆ omegaFunsIn N := h.space ▸ hs
    obtain ⟨T, ht, he⟩ := enumeration TransitiveModel.omega_mem (h.subset hd) hn hi hN
    obtain ⟨C, hc, hj, hs', hv⟩ := (h.family ht).range TransitiveModel.omega_mem
    refine isCountableIn_of_subset hd hc ?_ hj
    intro f hf
    obtain ⟨x, _, hx⟩ := readsReal_inside (hs hf)
    obtain ⟨i, hi, hr⟩ := he f hf x hx
    obtain ⟨g, hg, hy⟩ := hv i hi x hr
    rw [hx.eq hy (mem_omegaFunsIn.mp (hs hf)).2 (mem_omegaFunsIn.mp (hs' hg)).2]
    exact hg
  · exact isCountableIn_of_subset hd TransitiveModel.omega_mem
      (fun f hf => (hn ⟨f, hf⟩).elim) isCountableIn_omega

theorem aleph1 (h : SameReals M N) : aleph1In N = aleph1In M := by
  have hw : omega ∈ M := TransitiveModel.omega_mem
  have ha : aleph1In M ∈ M := aleph1In_mem
  have hp := TransitiveModel.powersetIn_mem hw
  have hi : HasInjectionIn M (aleph1In M) (omegaFunsIn M) :=
    hasInjectionIn_trans ha hp omegaFunsIn_mem
      (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hp hw not_isCountableIn_powersetIn_omega)
      power_to_baire
  apply Eq.symm
  refine eq_aleph1In_of_char (h.subset ha) isOrdinal_aleph1In (fun hc => ?_) ?_
  · obtain ⟨f, hf, hg, hu⟩ := hi
    have hs : ran f ⊆ omegaFunsIn M := by
      intro g he
      obtain ⟨x, hx⟩ := mem_ran.mp he
      exact (pair_mem_prod.mp (hg.1 hx)).2
    have hf' := ran_mem hf
    have hr := surjection_ran hg
    have hd := isCountableIn_of_hasSurjectionIn (h.subset hf') (h.subset ha)
      ⟨f, h.subset hf, hr⟩ hc
    refine not_isCountableIn_aleph1In (isCountableIn_of_hasInjectionIn ha hf'
      ⟨f, hf, hr.1, fun x hx y hy g hg' => hu x hx y hy g (hs hg')⟩ ?_)
    exact (h.countable_baire hf' hs).mp hd
  · intro a hm
    obtain ⟨f, hf, he⟩ := isCountableIn_of_mem_aleph1In hm
    exact ⟨f, h.subset hf, he⟩

end Reflection.SameReals

open Reflection

/-- Exact preservation using only the size bound and absence of new reals. -/
theorem Cichon.ExactIn.of_small {M : CTM.{u}} {Q : ForcingPoset M.carrier}
    {G : Set ZFSet.{u}} {v : Fin 10 → ZFSet.{u}} {θ : ZFSet.{u}}
    (hv : Cichon.ExactIn M.carrier v)
    (hs : ∀ i, v i = aleph1In M.carrier ∨ θ ∈ v i)
    (hθ : θ ∈ M.carrier) (hc : IsCardinalIn M.carrier θ) (ho : omega ∈ θ)
    (hq : HasInjectionIn M.carrier Q.P θ) (hg : IsGeneric Q G)
    (hr : SameReals M.carrier (M.extend Q hg).carrier) :
    Cichon.ExactIn (M.extend Q hg).carrier v :=
  hv.small_extension hs hθ hc ho hq hg hr hr.aleph1

end TopologyByExample.Forcing
