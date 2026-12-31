/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Assignment

/-!
# The forcing for the empty ladder system

Each column is a countable initial segment of a function from the first
uncountable ordinal to the natural numbers. There are no restrictions
on its values. We will read a subset of the first uncountable ordinal
from the column indexed by the empty colouring.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoinChains

open TransitiveModel LadderPoset

/-- The system with no ladders. -/
theorem emptySystem (V : Set ZFSet.{u}) [TransitiveModel V] : System V ∅ ∅ :=
  ⟨empty_mem _, empty_mem _, ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- Countable matrices ordered by reverse inclusion. -/
abbrev matrix (V : Set ZFSet.{u}) [TransitiveModel V] : ForcingPoset V :=
  ladderPoset V (param (aleph1In V) ∅ ∅)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {U p δ k : ZFSet.{u}}

/-- The union of a countable chain is a condition. -/
theorem union_mem_matrix (hU : U ∈ V) (hc : IsCountableIn V U) (hs : U ⊆ (matrix V).P)
    (ht : ∀ x ∈ U, ∀ y ∈ U, (matrix V).Le x y ∨ (matrix V).Le y x) :
    ZFSet.sUnion U ∈ (matrix V).P := by
  have hv {p} (hp : p ∈ U) := (emptySystem V).mem_conds.mp (hs hp)
  refine (emptySystem V).mem_conds.mpr ⟨sUnion_mem hU, ⟨?_, ?_, ?_,
    fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
    isCountableIn_sUnion_of_isCountableIn hU hc fun _ h ↦ (hv h).2.2⟩
  · intro t ht
    obtain ⟨_, hp, ht⟩ := ZFSet.mem_sUnion.mp ht
    exact (hv hp).2.1.sub t ht
  · intro f y hy i hi j hj h h'
    obtain ⟨p, hp, hi'⟩ := ZFSet.mem_sUnion.mp h
    obtain ⟨q, hq, hj'⟩ := ZFSet.mem_sUnion.mp h'
    rcases ht p hp q hq with he | he
    · exact (hv hp).2.1.uniq f y hy i hi j hj hi' ((le_iff.mp he).2.2 hj')
    exact (hv hq).2.1.uniq f y hy i hi j hj ((le_iff.mp he).2.2 hi') hj'
  intro f y i h z hz
  obtain ⟨p, hp, hi⟩ := ZFSet.mem_sUnion.mp h
  obtain ⟨j, hj, ht⟩ := (hv hp).2.1.down f y i hi z hz
  exact ⟨j, hj, ZFSet.mem_sUnion.mpr ⟨p, hp, ht⟩⟩

private theorem prescribe (hδ : δ ∈ aleph1In V) (hk : k ∈ ZFSet.omega) :
    Assignment V {cell ∅ δ k} := by
  have he := empty_mem V
  refine ⟨singleton_mem (pair_mem he (pair_mem (trans aleph1In_mem hδ) (trans omega_mem hk))),
    by simp, ⟨{∅}, singleton_mem he, isCountableIn_singleton he, ?_, _, succ_mem_aleph1 hδ,
      ?_⟩, ?_⟩
  · intro f hf
    obtain rfl := ZFSet.mem_singleton.mp hf
    exact ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ _ _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  · intro z hz
    obtain rfl := ZFSet.mem_singleton.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hk⟩⟩
  intro f y i j hi hj
  exact (cell_inj.mp ((ZFSet.mem_singleton.mp hi).trans (ZFSet.mem_singleton.mp hj).symm)).2.2

/-- An unassigned entry of the empty column can be prescribed arbitrarily. -/
theorem assign (hp : p ∈ (matrix V).P) (hδ : δ ∈ aleph1In V)
    (hn : ¬ Def p ∅ δ) (hk : k ∈ ZFSet.omega) :
    ∃ q ∈ (matrix V).P, p ⊆ q ∧ cell ∅ δ k ∈ q := by
  have hr : Respects p {cell ∅ δ k} := by
    intro f y i h hd
    obtain ⟨rfl, rfl, rfl⟩ := cell_inj.mp (ZFSet.mem_singleton.mp h)
    exact (hn hd).elim
  obtain ⟨q, hq, hs, hc⟩ := (prescribe hδ hk).extend (emptySystem V) hp hr
  exact ⟨q, hq, hs, hc (ZFSet.mem_singleton.mpr rfl)⟩

end TopologyByExample.Forcing.CoinChains
