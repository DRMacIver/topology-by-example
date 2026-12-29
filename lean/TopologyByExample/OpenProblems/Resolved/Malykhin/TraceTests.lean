/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.TraceWitnesses

/-!
# Reflection of countable tests with exclusions

A set of natural numbers and a countable list of exclusions form a single
subset of a countable ground set. Put the set in row ω and the exclusions in
the preceding rows. Test witnesses can be restricted to pairs of natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel OCAZFC MillerReflect PartitionForcing Book IndependentSplitting
  TrivialAutomorphisms

open Hechler

variable {I J X F E : ZFSet.{u}}

/-- Tests only use pairs of natural numbers. Shrinking the ideal preserves
their conclusion. -/
public theorem Tests.transfer {F' E' : ZFSet.{u}} (ht : Tests I X F E) (hs : J ⊆ I)
    (hf : ∀ i ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ZFSet.pair i k ∈ F' → ZFSet.pair i k ∈ F)
    (he : ∀ i ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ZFSet.pair i k ∈ E ↔ ZFSet.pair i k ∈ E') :
    Tests J X F' E' := by
  constructor
  · intro i hi
    obtain ⟨ho, hx, hmiss⟩ := ht.1 i hi
    exact ⟨ho.mono fun k hk h ↦ (he i hi k hk).mp h,
      fun k hk h ↦ hx k hk ((he i hi k hk).mpr h), fun j hj h ↦ hmiss j hj
        (h.mono fun k hk h ↦ ⟨(he i hi k hk).mpr h.1, hf j hj k hk h.2⟩)⟩
  · intro Y hy
    obtain ⟨i, hi, hmiss⟩ := ht.2 Y (hs hy)
    exact ⟨i, hi, fun h ↦ hmiss (h.mono fun k hk h ↦ ⟨(he i hi k hk).mpr h.1, h.2⟩)⟩

private theorem tagged_input {V : Set ZFSet.{u}} [TransitiveModel V] (hx : X ∈ V) (hF : F ∈ V) :
    ∃ H ∈ V, H ⊆ ZFSet.prod (insert ZFSet.omega ZFSet.omega) ZFSet.omega ∧
      (∀ k ∈ ZFSet.omega, k ∈ X ↔ ZFSet.pair ZFSet.omega k ∈ H) ∧
      ∀ i ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ZFSet.pair i k ∈ F ↔ ZFSet.pair i k ∈ H := by
  have hw := omega_mem (M := V)
  let P (p : ZFSet.{u}) := (∃ k ∈ X, p = ZFSet.pair ZFSet.omega k) ∨
    (p ∈ F ∧ p ∈ ZFSet.prod ZFSet.omega ZFSet.omega)
  have hw2 := prod_mem hw hw
  have hd : Definable1 V P := by unfold P; zfdef
  refine ⟨_, sep_mem_of_definable hd (prod_mem (insert_mem hw hw) hw), ZFSet.sep_subset, ?_, ?_⟩
  · intro k hk
    constructor
    · exact fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hk⟩,
        .inl ⟨k, h, rfl⟩⟩
    · intro h
      rcases (ZFSet.mem_sep.mp h).2 with ⟨l, hl, he⟩ | ⟨-, hp⟩
      · exact (ZFSet.pair_inj.mp he).2.symm ▸ hl
      · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp hp).1).elim
  · intro i hi k hk
    constructor
    · exact fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hi, hk⟩,
        .inr ⟨h, ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩⟩⟩
    · intro h
      rcases (ZFSet.mem_sep.mp h).2 with ⟨l, -, he⟩ | ⟨h, -⟩
      · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp he).1 ▸ hi)).elim
      · exact h

private def TestRequest (N : Set ZFSet.{u}) [TransitiveModel N] (I H E : ZFSet.{u}) : Prop :=
  ∀ X ∈ powersetIn N ZFSet.omega, (∀ k ∈ ZFSet.omega, k ∈ X ↔ ZFSet.pair ZFSet.omega k ∈ H) →
    X ∉ I → (∀ j ∈ ZFSet.omega, ¬ Positive I fun k ↦ ZFSet.pair j k ∈ H) → Tests I X H E

private theorem exists_test_response {N : Set ZFSet.{u}} [TransitiveModel N]
    (ht : TestedIn N I) {H : ZFSet.{u}} (hH : H ∈ N) :
    ∃ E ∈ N, E ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧ TestRequest N I H E := by
  have hw := omega_mem (M := N)
  by_cases h : ∃ X ∈ powersetIn N ZFSet.omega,
      (∀ k ∈ ZFSet.omega, k ∈ X ↔ ZFSet.pair ZFSet.omega k ∈ H) ∧ X ∉ I ∧
      ∀ j ∈ ZFSet.omega, ¬ Positive I fun k ↦ ZFSet.pair j k ∈ H
  · obtain ⟨X, hx, he, hi, hn⟩ := h
    obtain ⟨E, hE, htests⟩ := ht X hx hi H hH hn
    refine ⟨_, inter_mem hE (prod_mem hw hw), fun _ h ↦ (ZFSet.mem_inter.mp h).2,
      fun Y hy he' _ _ ↦ ?_⟩
    have heq : X = Y := by
      ext k
      exact ⟨fun h ↦ (he' k (((mem_powersetIn hw).mp hx).2 h)).mpr
        ((he k (((mem_powersetIn hw).mp hx).2 h)).mp h),
        fun h ↦ (he k (((mem_powersetIn hw).mp hy).2 h)).mpr
          ((he' k (((mem_powersetIn hw).mp hy).2 h)).mp h)⟩
    subst Y
    exact htests.transfer (fun _ h ↦ h) (fun _ _ _ _ h ↦ h) fun i hi k hk ↦
      (ZFSet.mem_inter.trans (and_iff_left (ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩))).symm
  · exact ⟨∅, empty_mem _, ZFSet.empty_subset _, fun X hx he hi hn ↦
      (h ⟨X, hx, he, hi, hn⟩).elim⟩

/-- A test for a positive set and a countable list of exclusions in an earlier
stage can be chosen in the same stage. -/
public theorem onClosed_tests {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G) (hGCH : GCHIn M.carrier)
    (hI : I ∈ St hG B.index_top) (ht : TestedIn (St hG B.index_top) I) :
    OnClosed hG fun V ↦ ∀ X ∈ V, X ⊆ ZFSet.omega → X ∉ I → ∀ F ∈ V,
      (∀ j ∈ ZFSet.omega, ¬ Positive I fun k ↦ ZFSet.pair j k ∈ F) →
      ∃ E ∈ V, Tests I X F E := by
  have hw := omega_mem (M := M.carrier)
  have hwN := omega_mem (M := St hG B.index_top)
  have hpw := powersetIn_mem hwN
  have htag := insert_mem hw hw
  have htc := isCountableIn_insert hw hw isCountableIn_omega
  have hd : Definable2 (St hG B.index_top) (TestRequest (St hG B.index_top) I) := by
    unfold TestRequest Tests Often Positive
    zfdef
  obtain ⟨P, hp, he⟩ := FilterLaver.exists_closureTest hG hGCH (prod_mem htag hw)
    (isCountableIn_prod htag hw htc isCountableIn_omega) (prod_mem hw hw)
    (isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega) hd
    fun _ hH _ ↦ exists_test_response ht hH
  refine ⟨P, hp, fun α hα hb hc X hx hxs hi F hF hn ↦ ?_⟩
  obtain ⟨H, hH, hs, hX, heq⟩ := tagged_input hx hF
  obtain ⟨E, hE, -, htest⟩ := he α hα hb hc H hH hs
  have hxN := st_mono hG B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα)) hx
  have ht' := htest X ((mem_powersetIn hwN).mpr ⟨hxN, hxs⟩) hX hi fun j hj hpos ↦
    hn j hj (hpos.transfer (fun _ h ↦ h) fun k hk ↦ (heq j hj k hk).mpr)
  exact ⟨E, hE, ht'.transfer (fun _ h ↦ h) (fun i hi k hk ↦ (heq i hi k hk).mp)
    fun _ _ _ _ ↦ Iff.rfl⟩

end TopologyByExample.Forcing.Malykhin
