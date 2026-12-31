/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.CountableTraces
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countably many ground approximations to a table of decisions

Given a table of decisions about members of a countable set, thin each column to
a predense set and read the resulting table on countably many compatibility traces.
For a downward closed table the approximation at each condition consists of
exactly the entries attainable below that condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Countably many sets cover every condition's possible decisions. Each entry
of the set chosen for a condition occurs at a compatible condition. -/
theorem HasCountableTraces.exists_tables {N : Set ZFSet.{u}} [TransitiveModel N]
    {Q : ForcingPoset N} (ht : HasCountableTraces N Q) (hc : HasCCC N Q)
    {J D : ZFSet.{u}} (hJ : J ∈ N) (hJc : IsCountableIn N J) (hD : D ∈ N) :
    ∃ C ∈ N, IsCountableIn N C ∧ ∀ p ∈ Q.P, ∃ X ∈ C, ∀ j ∈ J,
      (∀ q ∈ Q.P, Q.Le q p → ZFSet.pair q j ∈ D → j ∈ X) ∧
      (j ∈ X → ∃ q ∈ Q.P, Q.Compat q p ∧ ZFSet.pair q j ∈ D) := by
  obtain ⟨A, hA, hAP, hAc, hread⟩ := hc.exists_predense hJ hJc hD
  obtain ⟨L, hL, -, hLc, hrep⟩ := ht A hA hAP hAc
  have hP := Q.P_mem
  have hl := Q.le_mem
  let R (q j : ZFSet.{u}) := ∃ a ∈ A, ZFSet.pair a j ∈ D ∧
    ∃ r ∈ Q.P, ZFSet.pair r a ∈ Q.le ∧ ZFSet.pair r q ∈ Q.le
  obtain ⟨f, hf, hff, hs⟩ := exists_selector_of_definable hL (powersetIn_mem hJ)
    (P := fun q X ↦ ∀ j ∈ J, j ∈ X ↔ R q j) (by unfold R; zfdef) fun q hq ↦ by
      have hqN := trans hL hq
      exact ⟨ZFSet.sep (R q) J, (mem_powersetIn hJ).mpr
        ⟨sep_mem_of_definable (by unfold R; zfdef) hJ, ZFSet.sep_subset⟩,
        fun _ hj ↦ ZFSet.mem_sep.trans (and_iff_right hj)⟩
  refine ⟨_, ran_mem hf, isCountableIn_ran hL hLc hf hff, fun p hp ↦ ?_⟩
  obtain ⟨q, hq, he⟩ := hrep p hp
  have hqf := pair_apply_mem (isFunction_of_isFunc hff) (dom_eq_of_isFunc hff ▸ hq)
  refine ⟨_, mem_ran.mpr ⟨_, hqf⟩, fun j hj ↦ ⟨fun a ha hap hd ↦ ?_, fun hx ↦ ?_⟩⟩
  · obtain ⟨k, hk, hkD, r, hr, hrk, hra⟩ := hread j hj a ha hd
    exact (hs q hq j hj).mpr ⟨k, hk, hkD, (he _ hk).mp ⟨r, hr, hrk, hra.trans hap⟩⟩
  · obtain ⟨a, ha, hd, hc⟩ := (hs q hq j hj).mp hx
    exact ⟨a, hAP ha, (he _ ha).mpr hc, hd⟩

end TopologyByExample.Forcing
