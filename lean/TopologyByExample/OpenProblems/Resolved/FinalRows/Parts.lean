/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Order

/-!
# Rows in use and lists mentioned by a condition

Both sets are countable within the model. This bounds the set of tests
to be met when a new row is introduced.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FinalRows

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {Y F B L r x p q : ZFSet.{u}} {hy : Y ∈ V}

theorem dom_countable (hm : F ∈ V) (hc : IsCountableIn V F) : IsCountableIn V (dom F) :=
  hasInjectionIn_trans (dom_mem hm) hm omega_mem (hasInjectionIn_domain hm) hc

theorem ran_countable (hm : F ∈ V) (hc : IsCountableIn V F) : IsCountableIn V (ran F) :=
  hasInjectionIn_trans (ran_mem hm) hm omega_mem (hasInjectionIn_range hm) hc

theorem bits_countable : IsCountableIn V (zfNat 2) :=
  hasInjectionIn_of_subset two_mem (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2))

theorem graph_countable {X : ZFSet.{u}} (hm : F ∈ V) (hs : F ⊆ ZFSet.prod X (zfNat 2))
    (hc : IsCountableIn V (dom F)) : IsCountableIn V F := by
  refine isCountableIn_of_subset hm (prod_mem (dom_mem hm) two_mem) ?_
    (isCountableIn_prod (dom_mem hm) two_mem hc bits_countable)
  intro z hz
  obtain ⟨x, -, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
  exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨_, hz⟩, hb⟩

theorem active_of_mem {y i : ZFSet.{u}} (hm : ZFSet.pair (ZFSet.pair r y) i ∈ F) :
    Active F r := ⟨_, hm, by rw [fst_pair, fst_pair]⟩

theorem active_of_dom (h : r ∈ dom (dom F)) : Active F r := by
  obtain ⟨y, hy⟩ := mem_dom.mp h
  obtain ⟨i, hi⟩ := mem_dom.mp hy
  exact active_of_mem hi

namespace Good

variable (h : Good V Y F B)
include h

theorem countable : IsCountableIn V F := graph_countable h.fm h.sub h.fc

theorem active_iff : Active F r ↔ r ∈ dom (dom F) := by
  refine ⟨?_, active_of_dom⟩
  rintro ⟨z, hz, rfl⟩
  obtain ⟨w, hw, b, -, rfl⟩ := ZFSet.mem_prod.mp (h.sub hz)
  obtain ⟨i, -, y, -, rfl⟩ := ZFSet.mem_prod.mp hw
  rw [fst_pair, fst_pair]
  exact mem_dom.mpr ⟨_, mem_dom.mpr ⟨_, hz⟩⟩

theorem rows : dom (dom F) ∈ cntSubsetsIn V (aleph1In V) := by
  refine (mem_cntSubsetsIn aleph1In_mem).mpr
    ⟨dom_mem (dom_mem h.fm), fun i hi ↦ ?_, dom_countable (dom_mem h.fm) h.fc⟩
  obtain ⟨y, hy⟩ := mem_dom.mp hi
  obtain ⟨x, hx⟩ := mem_dom.mp hy
  exact (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (h.sub hx)).1).1

theorem family (hy : Y ∈ V) :
    ZFSet.sUnion (ran B) ∈ cntSubsetsIn V (lists V (patterns V Y)) := by
  have hl := lists_mem (patterns_mem hy)
  have hh (A) (ha : A ∈ ran B) : A ∈ V ∧ A ⊆ lists V (patterns V Y) ∧ IsCountableIn V A := by
    obtain ⟨E, he⟩ := mem_ran.mp ha
    exact (mem_cntSubsetsIn hl).mp (ZFSet.pair_mem_prod.mp (h.bp he)).2
  refine (mem_cntSubsetsIn hl).mpr ⟨sUnion_mem (ran_mem h.bm), fun l hL ↦ ?_,
    isCountableIn_sUnion_of_isCountableIn (ran_mem h.bm) (ran_countable h.bm h.bc)
      fun _ hA ↦ (hh _ hA).2.2⟩
  obtain ⟨A, ha, hx⟩ := ZFSet.mem_sUnion.mp hL
  exact (hh _ ha).2.1 hx

end Good

end TopologyByExample.Forcing.FinalRows
