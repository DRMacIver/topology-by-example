/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Redirect
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Random.Supports

/-!
# Common coordinates for countably many clopen names

We can always put a countable family of names and conditions on one sequence of
coordinates. Countability and the construction are internal to the transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller Forcing.FSFrame Set

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ S d e z : ZFSet.{u}}

theorem mem_range_place (hi : IsInjection ZFSet.omega κ e) {ξ : ZFSet.{u}} :
    ξ ∈ range (place e) ↔ ξ ∈ ran e := by
  constructor
  · rintro ⟨i, rfl⟩
    exact mem_ran.mpr ⟨_, pair_place hi i⟩
  · intro h
    obtain ⟨i, hi'⟩ := mem_ran.mp h
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hi.1.1 hi')).1
    exact ⟨n, apply_eq_of_mem (isFunction_of_isFunc hi.1) hi'⟩

theorem inj_of_output (hκ : κ ∈ V) (hz : z ∈ outputs V κ) :
    IsInjection ZFSet.omega κ (pairFst z) := by
  obtain ⟨_, -, hi, _, -, rfl⟩ := (mem_outputs hκ).mp hz
  rwa [pairFst_pair]

theorem inj_of_cond (hκ : κ ∈ V) (hω : ZFSet.omega ⊆ κ)
    (hz : z ∈ (randomPoset V κ hκ hω).P) :
    IsInjection ZFSet.omega κ (pairFst z) := by
  obtain ⟨_, -, _, -, rfl, hi, -⟩ := (mem_randomPoset_P hκ hω).mp hz
  rwa [pairFst_pair]

theorem fst_mem_of_mem (hz : z ∈ V) : pairFst z ∈ V :=
  (defTerm_fst (.const hz)).mem (fun _ ↦ ∅) fun _ ↦ empty_mem V

theorem snd_mem_of_mem (hz : z ∈ V) : pairSnd z ∈ V :=
  (defTerm_snd (.const hz)).mem (fun _ ↦ ∅) fun _ ↦ empty_mem V

/-- Enumerate a common support of a countable collection of pairs whose first members
are sequences of coordinates. -/
theorem common_coordinates (hκ : κ ∈ V) (hω : ZFSet.omega ⊆ κ) (hs : S ∈ V)
    (hc : IsCountableIn V S) (hi : ∀ z ∈ S, IsInjection ZFSet.omega κ (pairFst z)) :
    ∃ d ∈ V, IsInjection ZFSet.omega κ d ∧
      ∀ z ∈ S, range (place (pairFst z)) ⊆ range (place d) := by
  obtain ⟨f, hf, hfi, hv⟩ := exists_selector_of_definable hs (powersetIn_mem hκ)
    (P := fun z r ↦ r = ran (pairFst z))
    (.eq' (.var 1) (defTerm_fst (.var 0)).ran)
    fun z hz ↦ ⟨_, (mem_powersetIn hκ).mpr ⟨ran_mem (fst_mem_of_mem (trans hs hz)),
      ran_subset_of_isFunc (hi _ hz).1⟩, rfl⟩
  have hmem : ZFSet.sUnion (ran f) ∈ V := sUnion_mem (ran_mem hf)
  have hsmall : IsCountableIn V (ZFSet.sUnion (ran f)) := by
    refine isCountableIn_sUnion_of_isCountableIn (ran_mem hf)
      (isCountableIn_ran hs hc hf hfi) fun r hr ↦ ?_
    obtain ⟨z, hz, rfl⟩ := (mem_ran_iff (isFunction_of_isFunc hfi)).mp hr
    rw [dom_eq_of_isFunc hfi] at hz
    rw [hv _ hz]
    exact isCountableIn_ran_of_isFunc_omega (fst_mem_of_mem (trans hs hz)) (hi _ hz).1
  have hsub : ZFSet.sUnion (ran f) ⊆ κ := fun ξ hξ ↦ by
    obtain ⟨r, hr, h⟩ := ZFSet.mem_sUnion.mp hξ
    exact ((mem_powersetIn hκ).mp (ran_subset_of_isFunc hfi hr)).2 h
  obtain ⟨d, hd, hdi, hdr⟩ := rnd_exists_enum_of_isCountableIn hκ (union_mem omega_mem hmem)
    (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
    (fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hω h) fun h ↦ hsub h)
    (isCountableIn_union omega_mem hmem isCountableIn_omega hsmall)
  refine ⟨d, ((mem_funsIn omega_mem hκ).mp hd).1, hdi, fun z hz ξ hξ ↦ ?_⟩
  rw [mem_range_place hdi, hdr]
  refine ZFSet.mem_union.mpr (.inr (ZFSet.mem_sUnion.mpr ⟨apply f z,
    (mem_ran_iff (isFunction_of_isFunc hfi)).mpr ⟨z, (dom_eq_of_isFunc hfi).symm ▸ hz, rfl⟩,
    ?_⟩))
  rw [hv _ hz]
  exact (mem_range_place (hi _ hz)).mp hξ

/-- Evaluate a clopen name using the common coordinates. -/
def readOn (d z : ZFSet.{u}) := events (redirect d (pairFst z)) (pairSnd z)

theorem readOn_eq (hd : range (place (pairFst z)) ⊆ range (place d)) :
    readOn d z = seqOf z := by rw [readOn, redirect_eq hd, seqOf]

theorem evTerm_readOn {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} {n : (ℕ → ZFSet.{u}) → ℕ}
    (hd : d ∈ V) (ht : DefTerm V t) (hn : Term V n) :
    EvTerm V (cyl (place d)) (fun ρ ↦ readOn d (t ρ) (n ρ)) :=
  evTerm_events hd (defTerm_fst ht) (defTerm_snd ht) hn

end TopologyByExample.RandomAutomorphisms
